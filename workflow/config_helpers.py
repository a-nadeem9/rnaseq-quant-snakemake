def parse_bool(value, name="value"):
    if isinstance(value, bool):
        return value

    if isinstance(value, str):
        normalized = value.strip().lower()
        if normalized in {"true", "1", "yes", "y"}:
            return True
        if normalized in {"false", "0", "no", "n"}:
            return False

    raise ValueError(
        f"{name} must be a boolean or one of: true, false, 1, 0, yes, no"
    )
