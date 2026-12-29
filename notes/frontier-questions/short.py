"""Search every set of three or four signed predicates in the release pool."""

import argparse
from collections import Counter
import json
from pathlib import Path
import subprocess


def groups(pool, size=32):
    """Partition four-condition questions by the first group they meet."""
    names = [sign + pid for pid in pool["prop_ids"] for sign in ("", "~")]
    freq = Counter()
    for profile in pool["profiles"]:
        for j, word in enumerate(profile["bits"]["words"]):
            while word:
                bit = word & -word
                freq[64 * j + bit.bit_length() - 1] += 1
                word ^= bit
    # The three other deletions require distinct profiles recording a sign.
    # Its own deletion requires a profile recording its opposite.
    skip = {i for i in range(len(names)) if freq[i] < 3 or not freq[i ^ 1]}
    order = sorted((freq[i], i) for i in range(len(names)) if i not in skip)
    for j in range(0, len(order), size):
        indices = [i for _, i in order[j:j + size]]
        yield [names[i] for i in indices], [names[i] for i in sorted(skip)]
        skip.update(indices)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("base", type=Path)
    parser.add_argument("out", type=Path)
    parser.add_argument("--binary", type=Path, default=Path("rust/target/release/tbe-frontier"))
    args = parser.parse_args()
    out = args.out
    out.mkdir(exist_ok=True, parents=True)
    cmd = [args.binary, "mine", "--pool", args.base / "pool.bin", "--no-any-1miss",
           "--zero-compat-cov", "340"]
    inputs = [out / "triples.bin"]
    subprocess.run([*cmd, "--min-arity", "3", "--max-arity", "3", "--out", inputs[0]], check=True)
    batches = list(groups(json.loads((args.base / "pool.json").read_bytes())))
    print(len(batches), "groups with", sum(len(a) for a, _ in batches), "eligible signs", flush=True)
    for i, (anchors, excluded) in enumerate(batches):
        path = out / f"four-{i}.bin"
        print("Group", i + 1, "of", len(batches), flush=True)
        flags = ["--exclude-lits", ",".join(excluded)] if excluded else []
        subprocess.run([*cmd, "--min-arity", "4", "--max-arity", "4",
                        "--anchors", ",".join(anchors), *flags, "--out", path], check=True)
        inputs.append(path)
    subprocess.run([args.binary, "sample-mined", "--mined", ",".join(map(str, inputs)),
                    "--per-file", "10000000", "--seed", "1773", "--out", out / "all.bin"], check=True)


if __name__ == "__main__":
    main()

# Written by Codex (OpenAI's AI model) under the direction of David R. MacIver.
