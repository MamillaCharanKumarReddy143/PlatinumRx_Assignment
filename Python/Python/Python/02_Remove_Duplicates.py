def remove_duplicates(s: str) -> str:
    """Remove duplicate characters from string using loop"""
    result = ""
    for ch in s:
        if ch not in result:
            result += ch
    return result


if __name__ == "__main__":
    print(remove_duplicates("geeksforgeeks"))  # geksfor
    print(remove_duplicates("hello"))          # helo
    print(remove_duplicates("aabbcc"))         # abc
