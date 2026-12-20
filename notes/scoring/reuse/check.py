"""Check the counter against exhaustive selection of small nonempty families of summands."""

import random
import subprocess
import sys


def brute(n, rows, marker):
    masks = [(int(s.replace("?", "0"), 2), int(s.replace("?", "1"), 2)) for s in rows]
    outputs = set()
    for selection in range(1, 1 << len(rows)):
        lower = upper = 0
        for i, (lo, hi) in enumerate(masks):
            if selection >> i & 1:
                lower |= lo
                upper |= hi
        if lower == upper and (not marker or lower & 1):
            outputs.add(lower)
    return len(outputs)


def encode(n, rows, marker):
    return f"{n} {len(rows)} {int(marker)}\n" + "".join(s + "\n" for s in rows)


def main(counter):
    rng = random.Random(90210)
    cases = [(1, [], False), (1, ["0"], True), (1, ["0"], False),
             (2, ["?1", "1?"], True), (2, ["?0", "0?"], False)]
    for _ in range(1500):
        n = rng.choice([1, 2, 3, 4, 5, 6, 7, 8, 12, 65, 130, 256])
        rows = ["".join(rng.choices("01?", weights=(5, 3, 2), k=n))
                for _ in range(rng.randrange(11))]
        cases.append((n, rows, rng.choice([False, True])))
    expected = [brute(*case) for case in cases]
    # Exercise independent components, the word boundary and the large-table path.
    for n, marker in [(63, False), (64, True), (256, True)]:
        rows = [format(1 << i, f"0{n}b") for i in range(min(n, 64))]
        cases.append((n, rows, marker))
        expected.append((1 << 63) - int(not marker))
    cases.append((9, [format(i, "09b") for i in range(512)], False))
    expected.append(512)
    result = subprocess.run([counter], input="".join(encode(*case) for case in cases),
                            capture_output=True, check=True, text=True)
    actual = list(map(int, result.stdout.split()))
    for case, got, wanted in zip(cases, actual, expected, strict=True):
        assert got == wanted, (case, got, wanted)
    print(len(cases), "checks passed")


if __name__ == "__main__":
    main(sys.argv[1])
