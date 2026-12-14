import re
import sqlite3
from pathlib import Path

ROOT = Path(__file__).resolve().parent
DB_FILE = ROOT / "stationery_sales.db"
SCHEMA_FILE = ROOT / "schema.sql"
QUERIES_FILE = ROOT / "queries.sql"
REPORT_FILE = ROOT / "report.md"

def format_rupees(value):
    return f"Rs. {int(value or 0):,}"

def load_reports(sql_text):
    parts = re.split(r"(?=-- REPORT:)", sql_text)
    reports = []
    for part in parts:
        part = part.strip()
        if not part:
            continue
        first_line, _, query = part.partition("\n")
        title = first_line.replace("-- REPORT:", "").strip()
        query = query.strip()
        if query:
            reports.append((title, query))
    return reports

def main():
    if not SCHEMA_FILE.exists() or not QUERIES_FILE.exists():
        raise FileNotFoundError("Keep schema.sql and queries.sql in the same folder as run_queries.py")

    # Rebuild the local database each time so the project is reproducible.
    with sqlite3.connect(DB_FILE) as connection:
        connection.executescript(SCHEMA_FILE.read_text(encoding="utf-8"))
        report_sections = []
        for title, query in load_reports(QUERIES_FILE.read_text(encoding="utf-8")):
            cursor = connection.execute(query)
            columns = [item[0] for item in cursor.description]
            rows = cursor.fetchall()

            report_sections.append(f"## {title}\n")
            if not rows:
                report_sections.append("_No data found._\n")
                continue

            # Markdown table output, with readable rupee values.
            report_sections.append("| " + " | ".join(columns) + " |")
            report_sections.append("| " + " | ".join(["---"] * len(columns)) + " |")
            for row in rows:
                values = []
                for column, value in zip(columns, row):
                    if column.endswith("_rupees") or column in ("total_revenue_rupees", "revenue_from_category_report"):
                        value = format_rupees(value)
                    values.append(str(value) if value is not None else "")
                report_sections.append("| " + " | ".join(values) + " |")
            report_sections.append("")

    heading = [
        "# Campus Stationery Sales – Manager Report",
        "",
        "Generated from the synthetic SQLite sales database by `python run_queries.py`.",
        "",
        "All prices and revenue values are whole Indian rupees (INR).",
        ""
    ]
    REPORT_FILE.write_text("\n".join(heading + report_sections), encoding="utf-8")
    print("Database created:", DB_FILE.name)
    print("Reports generated:", REPORT_FILE.name)
    print("\n" + "\n".join(report_sections))

if __name__ == "__main__":
    main()
