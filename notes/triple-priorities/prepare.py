"""Prepare the frozen 305-property experiment. Run from the repository root.

The archive reader takes only content from two explicit revisions. All evidence
for the final screen comes from the working tree. Outputs stay under work/.
The on-disk candidate format is triples of unsigned shorts, 2*i for a positive
literal and 2*i+1 for a negative literal, in sorted property order. Clauses and
profile JSON instead use signed, one-based DIMACS literals.
"""

import json
import subprocess
import tarfile
import time
from array import array
from contextlib import closing
from itertools import batched, chain, combinations
from pathlib import Path
from tempfile import TemporaryDirectory

from pysat.solvers import Solver

from topology_by_example import pair_coverage as pc
from topology_by_example.content import (
    axiom_closure,
    consistency_covered,
    load_content,
    space_requirements,
    space_row,
)
from topology_by_example.neighborhood import _row_bool_map
from topology_by_example.profile_dag import (
    SIDE_CONDITION_LITERAL,
    extract_theory_cnf,
    family_witness,
)

root = Path("work/triples")
old, middle = "85a400e97", "6e90a6575"


def read(file):
    return json.loads((root / file).read_text())


def write_rows(file, rows):
    data = array("H")
    for q in rows:
        data.extend(q)
    (root / file).write_bytes(data.tobytes())
    print(file, len(data) // 3, flush=True)


def load_rows(file):
    return batched(array("H", (root / file).read_bytes()), 3)


def simplify(clauses, path):
    """Strengthen each clause only when entailed, then delete redundant clauses."""
    out = set()
    with Solver(name="m22", bootstrap_with=clauses) as s:
        for c in clauses:
            sub = list(c)
            for l in c:
                if not s.solve(assumptions=[-m for m in sub if l != m]):
                    sub.remove(l)
            out.add(tuple(sub))
    keys = sorted(out, key=lambda c: (len(c), c))
    with Solver(name="g4", bootstrap_with=[[*c, -i] for i, c in enumerate(keys, 306)]) as s:
        use = list(range(306, 306 + len(keys)))
        for i in reversed(range(len(keys))):
            use[i] *= -1
            if s.solve(assumptions=[*[-m for m in keys[i]], *use]):
                use[i] *= -1
        done = [c for i, c in zip(use, keys) if i > 0]
    with Solver(name="g4", bootstrap_with=done) as s:
        assert all(not s.solve(assumptions=[-m for m in c]) for c in clauses)
    path.write_text(
        f"p cnf 305 {len(done)}\n" + "".join(" ".join(map(str, c)) + " 0\n" for c in done)
    )


def sample(clauses, directory, key, draws, seed):
    path = directory / (key + ".cnf")
    simplify(clauses, path)
    with (directory / key).open("wb") as f:
        subprocess.run([root / "sample", path, str(draws), str(seed)], stdout=f, check=True)
    check_sample((directory / key).read_bytes(), draws, clauses)


def check_sample(data, draws, clauses):
    """Check every accepted row against the input before clause shortening."""
    assert len(data) == draws * 305
    table = bytes.maketrans(b"\x00\x01", b"01")
    full = (1 << draws) - 1
    columns = {i + 1: int(data[i::305].translate(table), 2) for i in range(305)}
    columns.update({-i: full ^ col for i, col in columns.items()})
    for clause in clauses:
        hits = 0
        for literal in clause:
            hits |= columns[literal]
        assert hits == full


def masks(rows, n=610):
    out = [0] * n
    for j, row in enumerate(rows):
        bit = 1 << j
        for l in row:
            out[2 * (abs(l) - 1) + (l < 0)] |= bit
    return out


def groups(m):
    others = [
        sum(1 << j for j, y in enumerate(m) if j // 2 > i // 2 and x & y) for i, x in enumerate(m)
    ]
    for a, x in enumerate(m):
        for b in range((a // 2 + 1) * 2, len(m)):
            ab = x & m[b]
            if not ab:
                continue
            cs = others[a] & others[b]
            while cs:
                bit = cs & -cs
                c = bit.bit_length() - 1
                cs ^= bit
                if not (ab & m[c]):
                    yield a, b, c


def lit(i):
    return (-1 if i % 2 else 1) * (1 + i // 2)


def status(rev, nextrev):
    r = root / rev
    end = root / nextrev
    start = time.time()
    m = masks(json.loads((end / "named").read_text()).values())
    prior = json.loads((r / "base").read_text())
    later = json.loads((end / "base").read_text())
    ids = load_rows(Path(rev) / "gaps")
    out = array("h")
    literals = [lit(i) for i in range(610)]
    with (
        Solver(name="m22", bootstrap_with=prior) as s,
        Solver(name="m22", bootstrap_with=later) as t,
    ):
        for a, b, c in ids:
            if m[a] & m[b] & m[c]:
                out.append(0)
            else:
                q = [literals[a], literals[b], literals[c]]
                if t.solve(assumptions=q):
                    out.append(-1)
                elif s.solve(assumptions=q):
                    out.append(1)
                else:
                    out.append(-2)
    print(rev, len(out), {i: out.count(i) for i in (-2, -1, 0, 1)}, time.time() - start, flush=True)
    (r / "outcomes").write_bytes(out.tobytes())


def reduce(clauses):
    with Solver(name="g4") as s:
        for c in sorted(
            {tuple(sorted(set(c), key=abs)) for c in clauses}, key=lambda x: (len(x), x)
        ):
            if s.solve(assumptions=[-l for l in c]):
                yield c
                s.add_clause(c)


def snapshot(c, dir):
    t = extract_theory_cnf(c)
    assert t.nvars == 305
    dir.mkdir(exist_ok=True)
    (dir / "props").write_text(json.dumps(t.all_props))
    zfc = list(reduce(t.zfc_clauses))
    (dir / "base").write_text(json.dumps(zfc))
    named = {k: set(_row_bool_map(space_row(c, k)).items()) for k in sorted(c.spaces)}
    encoded = {k: sorted(t.lit(p, x) for p, x in row) for k, row in named.items()}
    (dir / "named").write_text(json.dumps(encoded))
    write_rows(dir.relative_to(root) / "gaps", groups(masks(encoded.values())))
    if dir != root:
        sample(zfc, dir, "train", 32768, 42965)
        if dir == root / middle:
            sample(zfc, dir, "eval", 100000, 812345)
        return
    cond = list(reduce(chain(t.zfc_clauses, *t.conditional_clauses.values())))
    (dir / "cons").write_text(json.dumps(cond))
    sample(zfc, dir, "zsamples", 200000, 20261219)
    sample(cond, dir, "csamples", 200000, 154304)
    profiles_for_screen(c, t, named)


def profiles_for_screen(c, t, named):
    """Use the pair audit's additional evidence, with a common variable order."""

    def write(file, obj):
        (root / file).write_text(json.dumps(obj))

    def export(key, rows):
        print(key, len(rows), flush=True)
        write(
            key,
            {k: sorted(t.lit(p, v) for p, v in facts if p in t.var) for k, facts in rows.items()},
        )

    v, rules = pc.canonical_rules(c)
    order = dict(t.var)
    order.update({p: i for i, p in enumerate(sorted(v.keys() - t.var.keys()), 306)})
    ids = {i: order[p] for p, i in v.items()}

    def remap(cl):
        return [ids[abs(l)] if l > 0 else -ids[-l] for l in cl]

    v = {p: ids[i] for p, i in v.items()}
    rules = [(k, remap(cl)) for k, cl in rules]
    profiles = dict(pc.named_profiles(c))
    for k, f in named.items():
        if not space_requirements(c, k):
            profiles.setdefault(k, f)
    guards = pc.supplemental_rules(v, profiles, Path("notes/forbidden-triples"))
    rules.extend(guards[""])
    possible, excluded = pc.catalogue_evidence(c, v, profiles, rules)
    _, ch = pc.canonical_rules(c, ("ch",))
    plain = {tuple(sorted(cl)) for _, cl in rules}
    for _, a in guards["ch"] + [
        (k, remap(cl)) for k, cl in ch if tuple(sorted(remap(cl))) not in plain
    ]:
        for _, b in guards["~ch"]:
            rules.append(("cases", a + b))
    rules = list(enumerate(reduce(chain(t.zfc_clauses, (x for _, x in rules)))))
    write("rules", [cl for _, cl in rules])
    expr = pc.recipes(c)
    expr[()].update(Path("notes/pair-completion/recipes.txt").read_text().splitlines())
    print(len(profiles), len(rules), len(expr[()]))
    with closing(pc.Theory(v, rules)) as th:
        closed = {k: th.consequences(f, k) for k, f in profiles.items()}
        export("zknown", closed)
        closed.update(pc.constructions(c, th, closed, expr.pop(())))
        export("zall", closed)
        extra = {
            k: th.consequences(set(closed.get(w, ())) | f, k) for k, (w, f) in possible.items()
        }
        export("possible", extra)
        write("excluded", list(excluded.values()))
    guarded = pc.conditional_profiles(c)
    contexts = set(guarded) | set(expr) | {("ch",), ("~ch",)}
    contexts.update(tuple(sorted(t.axioms)) for t in c.theorems.values() if t.axioms)
    contexts.update(tuple(sorted(rec.axioms)) for rec in c.consistency)
    by_ctx = set()
    for context in sorted(contexts, key=lambda x: (len(x), x)):
        if not context or not consistency_covered(c, context):
            continue
        ax = axiom_closure(c, context)
        changed = {}
        for req, rows in guarded.items():
            if set(req) <= ax:
                for key, facts in rows.items():
                    changed.setdefault(key, set(closed.get(key, ()))).update(facts)
        add = [cl for a, cls in t.conditional_clauses.items() if set(a) <= ax for cl in cls]
        add.extend(cl for a in sorted(ax) for _, cl in guards.get(a, ()))
        if not (changed or add or context in expr):
            continue
        name = ",".join(context)
        with closing(pc.Theory(v, rules + list(enumerate(add)))) as sub:
            available = closed | changed
            built = pc.constructions(c, sub, available, expr.get(context, ()), sorted(ax))
            test = changed.copy()
            # An unconditional profile gains facts only if some extra clause is not already satisfied.
            for k, f in closed.items():
                if add and k not in changed:
                    fixed = set(sub.encode(f))
                    if any(fixed.isdisjoint(cl) for cl in add):
                        test[k] = f
            for k, f in test.items():
                more = sub.consequences(f, k)
                if more != closed.get(k):
                    by_ctx.add(more)
            for k, f in built.items():
                by_ctx.add(f)
            print(name, len(test), len(by_ctx))
    export("conditional", dict(enumerate(by_ctx)))


def idx(l):
    return 2 * (abs(l) - 1) + (l < 0)


def transfers(c, v, op):
    for t in c.transfers(op):
        if t.status != "lean":
            continue
        for cl in t.clauses:
            item = list(cl)
            for arg, cond in t.clause_conditions(cl):
                p, x = SIDE_CONDITION_LITERAL[cond]
                item.append((arg, p, not x))
            for i, (arg, p, x) in enumerate(item):
                if arg == "result":
                    yield (
                        2 * v[p] + (not x),
                        [(role, 2 * v[q] + val) for role, q, val in item[:i] + item[i + 1 :]],
                    )


def evaluate(args, rules, base, n):
    out = [0] * 610
    env = {**args, "result": out}
    full = (1 << n) - 1
    while True:
        change = False
        for i, cl in rules:
            mask = full
            for role, j in cl:
                mask &= env[role][j]
                if not mask:
                    break
            if mask and mask & ~out[i]:
                out[i] |= mask
                change = True
        if not change:
            break
        while True:
            changed = False
            for i, cl in base:
                mask = full
                for j in cl:
                    mask &= out[j]
                    if not mask:
                        break
                if mask and mask & ~out[i]:
                    out[i] |= mask
                    changed = True
            if not changed:
                break
    assert not any(a & b for a, b in batched(out, 2))
    return out


def screen(rows, m):
    return [(a, b, c) for a, b, c in rows if not (m[a] & m[b] & m[c])]


def operator_screen(c, rows):
    """Each column is a bitset over many inputs. Only infer result signs, never guess unknowns."""
    v = {p: i for i, p in enumerate(read("props"))}
    base = []
    for cl in read("rules"):
        if any(abs(l) > 305 for l in cl):
            continue
        for l in cl:
            base.append((idx(l), [idx(-x) for x in cl if x != l]))
    base.sort(key=lambda item: len(item[1]))
    known = read("zknown")

    data = [row for k, row in known.items() if k in c.spaces]
    m = masks(known.values())
    ext = [0] * 610
    for op, o in c.operators.items():
        if o.arity != 1 or o.stub:
            continue
        out = evaluate({"arg1": m}, list(transfers(c, v, op)), base, len(known))
        ext = [(x << len(known)) | y for x, y in zip(ext, out)]
    for lo in range(0, max(x.bit_length() for x in ext), 16384):
        rows = screen(rows, [x >> lo & ((1 << 16384) - 1) for x in ext])
    print("unary", len(rows))
    import random

    random.Random(451).shuffle(data)
    # All pairs, both orders. The outer operand varies slowly within a batch.
    m = masks(data)
    n = len(data)
    print(n)
    for op in ["sum", "product", "wedge", "pointwise-function-space"]:
        start = time.time()
        rules = list(transfers(c, v, op))
        for i in range(0, n, 192):
            left = data[i : i + 192]
            u = masks(left)
            stretch = (1 << n) - 1
            repeat = ((1 << (n * len(left))) - 1) // stretch
            cols = {
                val: sum(stretch << (n * j) for j in range(len(left)) if val >> j & 1)
                for val in set(u)
            }
            o = evaluate(
                {"arg1": [cols[x] for x in u], "arg2": [x * repeat for x in m]},
                rules,
                base,
                n * len(left),
            )
            rows = screen(rows, o)
            print(op, i, len(rows), round(time.time() - start, 1))
    return rows


def screen_candidates(c):
    # 32,768 rows per bound for selection. The rest are held back for evaluation.
    def columns(file):
        with (root / file).open("rb") as f:
            data = f.read(32768 * 305)
        return [
            int(bytes(48 + int(x == sign) for x in data[i::305]), 2)
            for i in range(305)
            for sign in (1, 0)
        ]

    z, cond = columns("zsamples"), columns("csamples")

    def count(m, a, b, c):
        return (m[a] & m[b] & m[c]).bit_count()

    rows = [q for q in load_rows("gaps") if count(z, *q) + count(cond, *q) >= 50]
    print("mass", len(rows))
    for key in ("zall", "possible"):
        rows = screen(rows, masks(read(key).values()))
        print(key, len(rows))
    rows = operator_screen(c, rows)
    p = read("props")
    v = {s: i + 1 for i, s in enumerate(p)}

    def encode(pairs):
        return [v[s] * (1 if yes else -1) for s, yes in pairs]

    rules = read("rules")
    ledger = [
        json.loads(line)
        for line in Path("notes/sat-sampling/ledger.jsonl").read_text().splitlines()
    ]
    old = []
    for e in ledger:
        row = encode(e["literals"].items())
        if e["kind"] == "theorem":
            rules.append([-x for x in row])
        if e["kind"] == "space":
            old.append(row)
    print("operator screen", len(rows))
    solved = read("zall")
    with Solver(name="m22", bootstrap_with=rules) as s:
        more = []
        for row in old:
            if s.solve(assumptions=row):
                _, cl = s.propagate(assumptions=row)
                more.append([x for x in row + cl if abs(x) <= 305])
    rows = screen(rows, masks(more))
    print("ledger", len(rows))
    unconditional = masks(solved.values())
    rows = [
        q for q in rows if all(unconditional[i] & unconditional[j] for i, j in combinations(q, 2))
    ]
    print("three ZFC pairs", len(rows))

    # Allow optional generators too, as a conservative screen.
    def family_possible(q):
        values = {p[i // 2]: i % 2 == 0 for i in q}
        return any(
            family_witness(f, values, assume=guard) is not None
            for f in c.profile_families.values()
            if values.keys() <= dict(f.initial).keys()
            for guard in {None, *(g.axiom for g in f.generators)}
        )

    rows = [q for q in rows if not family_possible(q)]
    print("families", len(rows))

    # Exclude cases already vulnerable to signed consistency awards, or to joint clauses in the global bound.
    rules.extend(read("cons"))
    rules.extend(read("excluded"))
    with Solver(name="m22", bootstrap_with=rules) as s:
        assert s.solve()
        rows = [q for q in rows if s.solve(assumptions=list(map(lit, q)))]
    print("common models", len(rows))

    contexts = {tuple(row) for row in read("conditional").values()}
    write_rows("finalpool", screen(rows, masks(contexts)))


def main():
    root.mkdir(parents=True, exist_ok=True)
    subprocess.run(
        ["g++", "-O3", "-std=c++17", Path(__file__).with_name("sample.cpp"), "-o", root / "sample"],
        check=True,
    )
    for rev in (old, middle):
        with TemporaryDirectory(dir=root) as temp:
            path = Path(temp) / "snapshot.tar"
            subprocess.run(["git", "archive", "-o", path, rev, "content"], check=True)
            with tarfile.open(path) as archive:
                archive.extractall(temp, filter="data")
            snapshot(load_content(Path(temp) / "content", study_manifests=False), root / rev)
    c = load_content()
    snapshot(c, root)
    assert read(old + "/props") == read(middle + "/props") == read("props")
    status(old, middle)
    status(middle, ".")
    screen_candidates(c)


if __name__ == "__main__":
    main()
