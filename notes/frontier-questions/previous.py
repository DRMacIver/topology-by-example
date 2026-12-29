"""Check for repeated questions in older public datasets and project studies.

Only the question columns are used. The search itself needs neither the
retired archive nor the experimental branch.
"""

import argparse
import csv
import hashlib
import io
import json
from pathlib import Path
import subprocess
import tarfile
import tempfile

from prepare import HERE, RELEASE_KB

TRIPLES = "4f17ca5d937de1449197a5dd5a6dad9aa4232c36"
EXPERIMENTS = "f8a7dcb55c876c6f7c6d2cbb8c6190740240f14a"
PREVIOUS_SHA256 = "55a13b854f4101a938991ff23b5e6b4448e001e20f872421ceebb245afea9763"


def git(*args):
    return subprocess.check_output(["git", *args])


def previous_questions():
    root = "tbe-eval-frontier-triples-v1.0.0"
    data = git("show", f"{TRIPLES}:evaluations/frontier-triples/releases/{root}.tar.gz")
    with tarfile.open(fileobj=io.BytesIO(data), mode="r:gz") as bundle:
        for line in bundle.extractfile(f"{root}/questions.jsonl"):
            yield json.loads(line)["literals"]

    paths = git("ls-tree", "-r", "--name-only", EXPERIMENTS, "--", "notes/frontier-experiments")
    for path in paths.decode().splitlines():
        if not path.endswith(".csv"):
            continue
        rows = csv.DictReader(io.StringIO(git("show", f"{EXPERIMENTS}:{path}").decode()))
        columns = {"query", "question"}.intersection(rows.fieldnames)
        if not columns:
            continue
        for row in rows:
            for column in columns:
                q = row[column]
                if q.startswith("exists(x, ") and q.endswith(")"):
                    body = q.removeprefix("exists(x, ").removesuffix(")")
                    yield [p.removesuffix("(x)") for p in body.split(" & ")]
                else:
                    yield q.split()


def study_questions():
    """Read signed combinations from the studies in this checkout, ignoring outcomes."""
    notes = Path(__file__).resolve().parents[1]
    sample = notes / "sat-sampling/main-68"

    def rows(path):
        with path.open(encoding="utf-8", newline="") as stream:
            yield from csv.DictReader(stream)

    for name in ("forbidden-triples/triples", "triple-priorities/triples", "triple-priorities/status"):
        for r in rows(notes / f"{name}.csv"):
            yield [r["a"], r["b"], r["c"]]
    tables = (
        "coverage/coverage", "narrow/triples", "pairs-and-triples",
        "quadruples/resolutions/top-100", "quadruples/resolutions/witnesses",
        "quadruples/top-100", "quadruples/triples",
    )
    for path in [notes / "cube-shattering/attached-ray-witnesses.csv", *(sample / f"{t}.csv" for t in tables)]:
        for r in rows(path):
            yield r["combination"].split()
    for folder in ("", "narrow", "quadruples", "quadruples/resolutions"):
        for r in rows(sample / folder / "sample.csv"):
            yield r["example_of_smallest_gap"].split()

    # The complete list uses DIMACS numbers. The top-100 tables alone
    # would miss most of the four-condition questions in this study.
    directory = sample / "quadruples"
    names = {}
    for line in (directory / "search.cnf").read_text().splitlines():
        if line.startswith("c "):
            _, number, prop = line.split()
            names[int(number)] = prop
    for r in rows(directory / "gaps.csv"):
        signs = [int(r[f"sign{i}"]) for i in range(1, 5)]
        yield [("" if s > 0 else "~") + names[abs(s)] for s in signs]

    for line in (notes / "sat-sampling/ledger.jsonl").read_text().splitlines():
        yield [("" if yes else "~") + p for p, yes in json.loads(line)["literals"].items()]


def encoder(kb):
    ids = {p["id"]: 2 * i for i, p in enumerate(kb["properties"])}

    def codes(query):
        row = tuple(sorted(ids[s.removeprefix("~")] + s.startswith("~") for s in query))
        if not row or len({lit // 2 for lit in row}) != len(row):
            raise ValueError("invalid signed question")
        return row

    return codes


def historical(codes):
    earlier = {codes(q) for q in previous_questions()}
    # A longer question may still have exactly the same consequences.
    studies = {codes(q) for q in study_questions() if q}
    rows = sorted(earlier | studies)
    digest = hashlib.sha256((json.dumps(rows) + "\n").encode()).hexdigest()
    if digest != PREVIOUS_SHA256:
        raise ValueError("unexpected historical questions")
    print(f"Read {len(earlier)} earlier questions and {len(studies)} study questions, "
          f"{len(rows)} distinct.", flush=True)
    return rows


def closures(work, binary, rows, *, fingerprint=RELEASE_KB):
    """Keep only a bit mask per satisfiable closure. Bound the size of the JSON batches."""
    with tempfile.TemporaryDirectory() as tmp:
        source, dest = Path(tmp) / "questions.json", Path(tmp) / "closures.json"
        for start in range(0, len(rows), 4000):
            batch = rows[start:start + 4000]
            source.write_text(json.dumps(batch))
            subprocess.run([
                binary, "dump-closures", "--pool", work / "pool.bin",
                "--queries", source, "--fingerprint", fingerprint, "--out", dest,
            ], check=True)
            for row, result in zip(batch, json.loads(dest.read_bytes()), strict=True):
                if result is not None:
                    yield row, sum(1 << lit for lit in result)


def shortlist(work, binary):
    files = []
    for prefix, name in [("", "shortlist.bin"), ("wide-", "wide-short.bin"),
                         ("plus-", "plus-short.bin"), ("balance-", "balance-short.bin"),
                         ("prospect-", "prospect-short.bin")]:
        sums = (HERE / f"{prefix}shortlist.sha256").read_text().splitlines()
        expected = {path: digest for digest, path in (line.split() for line in sums)}
        with (work / name).open("rb") as stream:
            if hashlib.file_digest(stream, "sha256").hexdigest() != expected[name]:
                raise ValueError(f"unexpected shortlist {name}")
        files.append(str(work / name))
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / "queries.json"
        # At most 60,000 per file, so this is the whole sorted union.
        subprocess.run([
            binary, "sample-mined", "--mined", ",".join(files), "--per-file", "60000",
            "--seed", "1773", "--out", Path(tmp) / "merged.bin", "--queries-out", path,
        ], check=True)
        rows = json.loads(path.read_bytes())
    if len(rows) != 149_058:
        raise ValueError("unexpected size of shortlist union")
    return rows


def overlaps(prior, candidates):
    """Return one earlier representative per shared closure and the number of matches."""
    index = {}
    for row, mask in prior:
        index.setdefault(mask, row)
    shared = [index[mask] for _, mask in candidates if mask in index]
    return sorted(set(shared)), len(shared)


def additional_rows(binary, files):
    """Read every distinct question in additional shortlists, without sampling."""
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / "questions.json"
        subprocess.run([
            binary, "sample-mined", "--mined", ",".join(map(str, files)),
            "--per-file", "10000000", "--seed", "1773",
            "--out", Path(tmp) / "merged.bin", "--queries-out", path,
        ], check=True)
        return json.loads(path.read_bytes())


def check_archive(pool, rows, earlier):
    """Recompute the overlap without the shortlist index or the Rust solver."""
    from crosscheck import closure, dimacs, implication_masks
    from pysat.solvers import Cadical195

    width = len(pool["prop_ids"])
    clauses = [[dimacs(lit) for lit in clause] for clause in pool["zfc_clauses"]]
    clauses.append([width, -width])
    with Cadical195(bootstrap_with=clauses) as solver:
        release = [closure(solver, q) for q in rows]
        if None in release:
            raise ValueError("inconsistent release question")
        # Every release question implying q has a closure containing q's
        # closure. If one is equal, it is therefore the smallest. A single
        # reverse implication test suffices, even outside an antichain.
        representatives = dict(zip(release, rows, strict=True))
        ordered = sorted(representatives, key=len)
        sources = implication_masks(earlier, ordered, width)
        matches = set()
        for q, mask in zip(earlier, sources, strict=True):
            if not mask:
                continue
            smallest = ordered[(mask & -mask).bit_length() - 1]
            if smallest in matches:
                continue
            assumptions = [dimacs(lit) for lit in q]
            if all(not solver.solve(assumptions=[*assumptions, -dimacs(lit)])
                   for lit in representatives[smallest] if lit not in q):
                matches.add(smallest)
    return len(matches), sum(c in matches for c in release)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("work", type=Path)
    parser.add_argument("--binary", type=Path, default=Path("rust/target/release/tbe-frontier"))
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--archive", type=Path,
                      help="report overlap for this tarball instead of rebuilding the shortlist index")
    mode.add_argument("--additional", type=Path, nargs="+", metavar="SHORTLIST",
                      help="extend the original repeat index with matches from these shortlists")
    args = parser.parse_args()
    work = args.work
    kb = json.loads((work / "kb.json").read_bytes())
    if kb["fingerprint"] != RELEASE_KB:
        raise ValueError("unexpected release library")
    codes = encoder(kb)
    if args.archive:
        from topology_by_example.evaluations import read_bundle

        manifest, files = read_bundle(args.archive)
        if manifest["kb_fingerprint"] != RELEASE_KB:
            raise ValueError("unexpected archive library")
        rows = [codes(json.loads(line)["literals"]) for line in files["questions.jsonl"].splitlines()]
        pool = json.loads((work / "pool.json").read_bytes())
        if pool["kb_fingerprint"] != RELEASE_KB or pool["prop_ids"] != [p["id"] for p in kb["properties"]]:
            raise ValueError("unexpected release pool")
    elif args.additional:
        rows = additional_rows(args.binary, args.additional)
    else:
        rows = shortlist(work, args.binary)
    earlier = historical(codes)
    seen = set(earlier)
    exact = sum(tuple(row) in seen for row in rows)
    if args.archive:
        distinct, count = check_archive(pool, rows, earlier)
    else:
        matches, count = overlaps(closures(work, args.binary, earlier), closures(work, args.binary, rows))
        distinct = len(matches)
        name = "previous.json"
        if args.additional:
            original = json.loads((HERE / name).read_bytes())
            matches = sorted(set(matches) | set(map(tuple, original)))
            name = "revision-previous.json"
            print(f"Combined index has {len(matches)} earlier questions.")
        lines = ",\n".join("  " + json.dumps(row) for row in matches)
        (work / name).write_text("[\n" + lines + "\n]\n")
    print(f"Of {len(rows)} questions, {exact} repeat an earlier list of signed conditions. "
          f"Including equivalent formulations, {count} share a satisfiable closure with an earlier question. "
          f"These account for {distinct} distinct closures.")


if __name__ == "__main__":
    main()

# Written by Codex (OpenAI's AI model) under the direction of David R. MacIver.
