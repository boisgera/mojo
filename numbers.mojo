import sys

from python import Python

def factorial(n: Int) -> Int:
    if n <= 1:
        return 1
    else:
        return n * factorial(n - 1)

def convert(num_str: String) -> Int:
    return Int(num_str)

def main1():
    args = sys.argv()
    num_str = args[1] if len(args) > 1 else "42"
    num = Int(num_str)
    result = factorial(num)
    print("Factorial of " + num_str + " is " + String(result))

def overflow_test():
    # Int overflow without error
    print("2**63 - 1 =", 2**63 - 1)
    print("2**63 =", 2**63)
    print("2**63 + 1 =", 2**63 + 1)

    # We can select another integer type
    print("UInt64(2**63)=", UInt64(2**63))
    print("UInt64(2**64 - 1)=", UInt64(2**64 - 1))
    print("UInt64(2**64) =", UInt64(2**64))
    
    # We use Python integers if we need unbounded integers
    print("UInt64(3**100) =", UInt64(3**100))
    big_num = Python.int(3) ** 100  # 3^100 
    print("3^100 =", big_num)


def main():
    # main1()
    overflow_test()