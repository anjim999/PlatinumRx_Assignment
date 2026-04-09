# PlatinumRx Data Analyst Assignment

This repository contains the completed assignment tasks covering SQL, Spreadsheets, and Python for the Data Analyst role at PlatinumRx.

## Directory Structure
- `SQL/`
  - Contains database schema setup and query scripts for both Hotel and Clinic scenarios. Valid ANSI/MySQL syntax was used for maximum compatibility.
- `Spreadsheets/`
  - Contains `Ticket_Analysis.xlsx`. The data has been populated and analysis formulas (like INDEX/MATCH, INT, HOUR comparisons) have been applied for ticket resolution times.
- `Python/`
  - Contains two well-documented Python scripts: one for human-readable time conversion and one for string duplicate removal (utilizing standard native string loops).

## Implementation Notes

### Phase 1: SQL
- **Assumptions**: 
  - Standardized on `DATETIME` formats to make filtering by Year/Month straightforward using native SQL DATE functions (e.g. `DATE_FORMAT()`, `YEAR()`).
  - Used Window Functions (`RANK()`, `DENSE_RANK()`) to accurately solve for top, lowest, and Nth criteria per group.

### Phase 2: Spreadsheets
- **VLOOKUP vs INDEX/MATCH**: Since the common link (`cms_id`) is positioned to the right of the target column (`created_at`) in the `ticket` source sheet, standard `VLOOKUP` cannot scan "left". To achieve reliable dynamic lookups, an `=INDEX(..., MATCH(...))` combination was populated. This is a common and robust standard approach when data rearranging isn't possible.
- **Time Analysis**: Emulated pivoting by building direct evaluators directly into the ticket sheet. Used combination logic of `INT()` and `HOUR()` to pinpoint identical days and hours without overly complex array formulas.

### Phase 3: Python
- Used floor division (`//`) and modulo (`%`) to strictly convert limits into the required formatting. 
- In string deduplication, we intentionally opted for a `for` loop approach as requested, verifying characters linearly against a result string, ensuring O(N) complexity for our character set without using advanced `set()` transformations which scramble string order.

---
Thank you!
