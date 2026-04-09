def remove_duplicates(input_string):
    """
    Given a string, remove all the duplicates and print the unique string.
    Use loop in the python.
    """
    result = ""
    for char in input_string:
        if char not in result:
            result += char
    return result

# Test case
if __name__ == "__main__":
    sample_text = "programming"
    print(f"Original: {sample_text}")
    print(f"Unique: {remove_duplicates(sample_text)}")
