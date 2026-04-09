import os
try:
    import pandas as pd
    from openpyxl import Workbook
    import openpyxl
except ImportError:
    print("Please install pandas and openpyxl: pip install pandas openpyxl")
    exit(1)

# Ensure Spreadsheets directory exists
os.makedirs('Spreadsheets', exist_ok=True)

# Data for 'ticket' sheet
ticket_data = {
    'ticket_id': ['isu-sjd-457', 'qer-fal-092'],
    'created_at': ['2021-08-19 16:45:43', '2021-08-21 11:09:22'],
    'closed_at': ['2021-08-22 12:33:32', '2021-08-21 17:13:45'],
    'outlet_id': ['wrqy-juv-978', '8woh-k3u-23b'],
    'cms_id': ['vew-iuvd-12', '']
}

# Data for 'feedbacks' sheet
feedbacks_data = {
    'cms_id': ['vew-iuvd-12'],
    'feedback_at': ['2021-08-21 13:26:48'],
    'feedback_rating': [3],
    'ticket_created_at': ['']
}

df_ticket = pd.DataFrame(ticket_data)
df_feedbacks = pd.DataFrame(feedbacks_data)

excel_path = 'Spreadsheets/Ticket_Analysis.xlsx'

# Create a Pandas Excel writer using openpyxl as the engine.
with pd.ExcelWriter(excel_path, engine='openpyxl') as writer:
    df_ticket.to_excel(writer, sheet_name='ticket', index=False)
    df_feedbacks.to_excel(writer, sheet_name='feedbacks', index=False)

# Reopen the file to add formulas
wb = openpyxl.load_workbook(excel_path)

feedbacks_sheet = wb['feedbacks']
# Add vlookup to D2
feedbacks_sheet['D2'] = "=VLOOKUP(A2, 'ticket'!E:E, 2, FALSE)" # E:E is wrong, it should be ticket!A:E

# Correction for VLOOKUP. CMS_ID is in column E, created_at is in column B. VLOOKUP needs the lookup column to be the first column.
# In excel, VLOOKUP can't look left. We should use INDEX/MATCH or XLOOKUP.
# Formula using INDEX and MATCH:
feedbacks_sheet['D2'] = "=INDEX('ticket'!B:B, MATCH(A2, 'ticket'!E:E, 0))"

ticket_sheet = wb['ticket']
# Add headers for the new columns
ticket_sheet['F1'] = "Same Day?"
ticket_sheet['G1'] = "Same Hour?"

# Add formulas
# Excel formula to check same day: =INT(B2)=INT(C2)
for i in range(2, 4):
    ticket_sheet[f'F{i}'] = f"=INT(B{i})=INT(C{i})"
    ticket_sheet[f'G{i}'] = f"=AND(INT(B{i})=INT(C{i}), HOUR(B{i})=HOUR(C{i}))"

wb.save(excel_path)
print(f"Excel file generated successfully at {excel_path}!")
