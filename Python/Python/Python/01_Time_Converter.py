def minutes_to_human(total_minutes: int) -> str:
    """Convert minutes to human readable format"""
    hours = total_minutes // 60
    minutes = total_minutes % 60

    if hours == 1:
        hour_part = "1 hr"
    else:
        hour_part = f"{hours} hrs"

    if minutes == 1:
        minute_part = "1 minute"
    else:
        minute_part = f"{minutes} minutes"

    return f"{hour_part} {minute_part}"


if __name__ == "__main__":
    print(minutes_to_human(130))  # 2 hrs 10 minutes
    print(minutes_to_human(110))  # 1 hr 50 minutes
    print(minutes_to_human(60))   # 1 hr 0 minutes
