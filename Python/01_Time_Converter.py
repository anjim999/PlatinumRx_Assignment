def convert_minutes(minutes):
    """
    Given number of minutes, convert it into human readable form.
    Example:
    130 becomes "2 hrs 10 minutes"
    110 becomes "1 hr 50 minutes"
    """
    if minutes < 0:
        return "Invalid input (negative minutes)"
    
    hours = minutes // 60
    remaining_minutes = minutes % 60
    
    hour_str = "hr" if hours == 1 else "hrs"
    
    # Matching the exact formatting from the prompt
    if hours == 0:
        return f"{remaining_minutes} minutes"
    elif remaining_minutes == 0:
        return f"{hours} {hour_str}"
    else:
        # Note: the example had "1hr 50minutes" and "2 hrs 10 minutes"
        # I'll use standard spacing as requested, matching the logical output.
        return f"{hours} {hour_str} {remaining_minutes} minutes"

# Test cases
if __name__ == "__main__":
    print('130 becomes:', convert_minutes(130))
    print('110 becomes:', convert_minutes(110))
    print('60 becomes:', convert_minutes(60))
    print('30 becomes:', convert_minutes(30))
