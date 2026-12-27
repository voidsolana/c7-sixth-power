"""Checks that the points in a file are an independent set in the strong power C_7^6.

  python verify.py set1131.txt

Two points clash when all six digits are equal or neighbours on the 7-cycle (0 and 6 are neighbours).
The script compares every pair. Python 3, no packages. Exit code 0 = valid."""
import sys


def main():
    if len(sys.argv) != 2:
        print(__doc__)
        return 2
    with open(sys.argv[1]) as f:
        lines = [line.split("#")[0].strip() for line in f]
    points = [tuple(int(c) for c in line) for line in lines if line]
    if not points or any(len(p) != 6 or max(p) > 6 for p in points):
        print("INVALID: every point needs six digits from 0 to 6")
        return 1
    if len(set(points)) != len(points):
        print("INVALID: a point is listed twice")
        return 1
    for i, p in enumerate(points):
        for q in points[:i]:
            if all((a - b) % 7 in (0, 1, 6) for a, b in zip(p, q)):
                print("INVALID: clash between", p, "and", q)
                return 1
    print(f"VALID: {len(points)} points in C_7^6, no two clash")
    return 0


if __name__ == "__main__":
    sys.exit(main())
