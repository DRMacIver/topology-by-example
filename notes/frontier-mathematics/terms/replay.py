"""Check the proof terms in these notes with the compiled catalogue verifier."""

import argparse
import re
from pathlib import Path

from topology_by_example.catalogue import claim, run_checks

HERE = Path(__file__).resolve().parent


def read_proofs():
    proofs = {}
    for path in sorted(HERE.glob("o[0-9][0-9][0-9].md")):
        text = path.read_text(encoding="utf-8")
        for section in re.split(r"(?m)^## ", text)[1:]:
            label = section.splitlines()[0]
            if not re.fullmatch(r"O\d{3}", label) or label in proofs:
                raise ValueError(f"Unexpected or duplicate label in {path}: {label}")
            statement, term = re.findall(r"(?ms)^```lean\n(.+?)\n```$", section)
            proofs[label] = claim(label, [], statement, term)
    if len(proofs) != 79:
        raise ValueError(f"Expected 79 proofs, found {len(proofs)}")
    return proofs


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("label", nargs="?", help="check just one proof, e.g. O042")
    args = parser.parse_args()
    proofs = read_proofs()
    if args.label and args.label not in proofs:
        parser.error(f"No proof recorded for {args.label}")
    checks = [proofs[args.label]] if args.label else list(proofs.values())
    text = (HERE / "imports.md").read_text(encoding="utf-8")
    (imports,) = re.findall(r"(?ms)^```text\n(.+?)\n```$", text)
    run_checks(checks, imports.splitlines())


if __name__ == "__main__":
    main()
