"""Rank potential exclusions on the joint PR scenario. See the adjacent README."""
import argparse
import csv
import json
import subprocess
import sys
import tarfile
from itertools import combinations
from pathlib import Path
from tempfile import TemporaryDirectory

from pysat.solvers import Solver

HERE = Path(__file__).resolve().parent
DATA = Path("work/triples")
TMP = Path("work/families")


def read(path):
    return json.loads(path.read_bytes())


def rows(path):
    with path.open() as f:
        return list(csv.DictReader(f))


def backbone(solver, q):
    """Intersect models until every remaining sign has been proved forced."""
    if not solver.solve(assumptions=q):
        return []
    answer = set(solver.get_model())
    need = answer.difference(q)
    while need:
        if solver.solve(assumptions=[*q, -need.pop()]):
            m = solver.get_model()
            need.intersection_update(m)
            answer.intersection_update(m)
    return sorted(answer, key=abs)


def prepare():
    from topology_by_example.content import load_content
    from topology_by_example.profile_dag import extract_theory_cnf

    TMP.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=TMP) as temp:
        path = Path(temp) / "snapshot.tar"
        subprocess.run(["git", "archive", "-o", path, "d0357f1ee", "content"], check=True)
        with tarfile.open(path) as archive:
            archive.extractall(temp, filter="data")
        theory = extract_theory_cnf(load_content(Path(temp) / "content", study_manifests=False))
        assert list(theory.all_props) == read(DATA / "props")
        (TMP / "base").write_text(json.dumps(theory.zfc_clauses))
        (TMP / "conditional").write_text(json.dumps(
            [c for group in theory.conditional_clauses.values() for c in group]
        ))


def load():
    names = read(DATA / "props")
    encode = {s: i for i, s in enumerate(names, 1)}
    encode.update({"~" + s: -i for s, i in list(encode.items())})
    lit = encode.__getitem__
    terms = {i: s for s, i in encode.items()}
    base = read(TMP / "base")
    extra = [
        [-lit(x) for x in r["hypotheses"].split()] + [lit(r["conclusion"])]
        for r in rows(HERE / "preview.csv")
    ]
    ranks = rows(HERE.parent / "triple-priorities/status.csv")
    queries = {int(r["rank"]): [lit(r[c]) for c in "abc"] for r in ranks}
    return lit, terms, base, extra, ranks, queries


def evidence():
    lit, _, base, extra, ranks, queries = load()
    with Solver(name="m22", bootstrap_with=base) as solver:
        assert not any(solver.solve(assumptions=[-l for l in c]) for c in read(DATA / "base"))
        solver.append_formula(extra)
        known = {}
        for name in ("zall", "possible"):
            for k, q in read(DATA / name).items():
                closed = backbone(solver, q)
                if not closed:
                    raise ValueError((name, k))
                known[name + ":" + k] = closed
            print(name, len(known), flush=True)
        bb = {n: backbone(solver, q) for n, q in queries.items()}
        print("new exclusions", [n for n in bb if not bb[n] and ranks[n-1]["outcome"] != "impossible"])
        (TMP / "backbones").write_text(json.dumps(bb))
        for n, q in bb.items():
            if q and "witness" in ranks[n-1]["outcome"]:
                known["rank:" + str(n)] = q
        (TMP / "closed").write_text(json.dumps(known))
    # Store the large conditional screen compactly, keeping contexts separate.
    data = read(DATA / "conditional")
    width = (len(data) + 7) // 8
    columns = {i: bytearray(width) for i in range(-305, 306) if i}
    for j, q in enumerate(data.values()):
        b = 1 << (j % 8)
        for i in q:
            columns[i][j // 8] |= b
    with (TMP / "columns").open("wb") as f:
        for col in columns.values():
            f.write(col)
    print("conditional", len(data), flush=True)


def intersect(m, q, mask=-1):
    for i in q:
        mask &= m[i]
        if not mask:
            return 0
    return mask


def sample(base, extra, train):
    data = (DATA / "zsamples").read_bytes()
    stop = 32768 * 305
    data = data[:stop] if train else data[stop:]
    full = (1 << (len(data) // 305)) - 1
    table = bytes.maketrans(b"\0\1", b"01")
    m = {i+1: int(data[i::305].translate(table), 2) for i in range(305)}
    m.update({-i: full ^ col for i, col in m.items()})

    def keep(mask, clauses):
        for c in clauses:
            mask ^= intersect(m, (-i for i in c), mask)
        return mask

    first = keep(full, base)
    joint = keep(first, extra)
    print("original, branch, preview", full.bit_count(), first.bit_count(), joint.bit_count())
    return m, first, joint


def lines(filename):
    for line in (HERE / filename).read_text().splitlines():
        if line.strip() and not line.startswith("#"):
            yield line


def build_columns(known, terms):
    cols = dict.fromkeys(terms, 0)
    for j, q in enumerate(known):
        bit = 1 << j
        for x in q:
            cols[x] |= bit
    return cols


def generate(lit):
    for row in lines("pools.txt"):
        name, targets, extra = map(str.strip, row.split("|"))
        goals = list(map(lit, targets.split()))
        pool = goals + list(map(lit, extra.split()))
        assert len(set(map(abs, pool))) == len(pool)
        yield name, goals, pool


def mine():
    lit, terms, base, extra, ranks, queries = load()
    known = read(TMP / "closed")
    profile = build_columns(known.values(), terms)
    raw = (TMP / "columns").read_bytes()
    width = len(raw) // 610
    cond = {i: int.from_bytes(raw[j*width:(j+1)*width], "little")
            for j, i in enumerate(sorted(terms))}
    m, first, joint = sample(base, extra, True)
    with Solver(name="m22", bootstrap_with=base + extra) as solver:
        new = {}
        for line in lines("candidates.txt"):
            name, *q = line.split()
            facts = known.get("zall:" + name, [])
            if name in {"cross-fan", "branch-pair", "golomb-fan",
                        "thick-sequential-fan", "thick-ultrafilter-fan"}:
                assert facts, name
            new[name] = backbone(solver, facts + list(map(lit, q)))
            assert new[name], name
        (TMP / "new").write_text(json.dumps(new))
        delta = build_columns(new.values(), terms)
        out = []
        for name, goals, pool in generate(lit):
            for g in goals:
                for k in range(2, 5):
                    for h in combinations([x for x in pool if x != g], k):
                        q = (*h, -g)
                        if intersect(profile, q) or intersect(cond, q):
                            continue
                        hits = intersect(m, q, joint)
                        if not hits:
                            continue
                        # Each literal is necessary for the evidence gap, and
                        # has a separate witness after removing just that sign.
                        support = min(intersect(profile, q[:i]+q[i+1:]).bit_count()
                                      for i in range(len(q)))
                        if not support:
                            continue
                        assert solver.solve(assumptions=list(q))
                        match = intersect(delta, q)
                        out.append([name, list(q), support,
                                    [n for j,n in enumerate(new) if match & (1 << j)]])
            print(name, len(out), flush=True)
        (TMP / "gaps").write_text(json.dumps(out))


def union(m, queries, population):
    mask = 0
    for q in queries:
        mask |= intersect(m, q, population)
    return mask


def update(lit):
    return [[-lit(x) for x in r["hypotheses"].split()] + [lit(r["conclusion"])]
            for r in rows(HERE / "update.csv")]


def results(lit):
    return [list(map(lit, x.split())) for x in (
        "sequential well-filtered t1 ~k3-space", "cech-complete k-menger ~weakly-locally-compact"
    )]


def scenarios(lit, extra):
    return [
        [c for r, c in zip(rows(HERE / "preview.csv"), extra) if r["pr"] == "1160"],
        extra, extra + update(lit),
    ]


def exact():
    """Count the two disjoint regions. Reuse the original CNF simplifier."""
    import pyganak

    sys.path.insert(0, str(HERE.parent / "triple-priorities"))
    from prepare import reduce, simplify

    lit, _, base, extra, _, _ = load()
    cases = [[], *scenarios(lit, extra), read(TMP / "conditional")]
    q, r = results(lit)
    with Solver(name="m22", bootstrap_with=base) as s:
        assert not s.solve(assumptions=q + r)
    for label, added in zip(("batch", "integrated", "first", "last", "conditional"), cases):
        formula = list(reduce(base + added))
        for key, target in (("seq", q), ("cech", r)):
            path = TMP / f"{label}-{key}.cnf"
            simplify(formula + [[i] for i in target], path)
            cnf = [tuple(map(int, line.split()[:-1]))
                   for line in path.read_text().splitlines()[1:]]
            counter = pyganak.Counter(verbose=0)
            counter.new_vars(305)
            counter.add_clauses(cnf)
            print(label, key, counter.count(), flush=True)


def report():
    lit, terms, base, extra, _, queries = load()
    new = read(TMP / "new")
    gaps = read(TMP / "gaps")
    proved = results(lit)
    stages = scenarios(lit, extra)
    for name, f in new.items():
        print(name, [i for i, q in queries.items() if set(q) <= set(f)])
    for train in (True, False):
        m, first, _ = sample(base, [], train)
        for clauses in stages:
            pop = first ^ union(m, ([-i for i in c] for c in clauses), first)
            removed = union(m, proved, pop)
            print(len(clauses), pop.bit_count(), removed.bit_count(),
                  round(100 * removed.bit_count() / pop.bit_count(), 4))
        if train:
            tr, pick = m, pop ^ removed
    test = pop ^ removed
    print("candidate counts", len(gaps), len({tuple(sorted(q)) for _,q,_,_ in gaps}))
    print("matched", sum(bool(hits) for _,_,_,hits in gaps))
    print("widths", {n: sum(len(q) == n for _,q,_,_ in gaps) for n in (3,4,5)})
    print("verified in pool", [g for g in gaps if set(g[1]) == set(proved[0])])
    # Equal budget per family. Each additional target must cover a new part of
    # the sample. Ties favour more support for the weakest proper subquery.
    choices = {}
    for name, _, _ in generate(lit):
        options = [(intersect(tr,q,pick), s, tuple(q)) for k,q,s,h in gaps
                   if k == name and not h]
        group = []
        rest = pick
        for _ in range(3):
            best = max(((v & rest).bit_count(),s,q,v) for v,s,q in options) if options else None
            if not best or not best[0]:
                break
            _, support, q, mask = best
            group.append((q, support))
            rest &= ~mask
        choices[name] = (group, pick ^ rest)
    with (HERE / "families.csv").open("w", newline="") as f:
        writer = csv.writer(f, lineterminator="\n")
        writer.writerow(["order", "family", "test_union", "test_marginal", "test_total",
                         "union_pct", "marginal_pct", "least_support", "excluded_conjunctions"])
        rest, remaining = pick, test
        for j in range(len(choices)):
            k = max(choices, key=lambda name: ((choices[name][1] & rest).bit_count(),
                                                choices[name][1].bit_count()))
            group, mask = choices.pop(k)
            rest &= ~mask
            hits = union(m, (q for q,_ in group), test)
            total, marginal, count = hits.bit_count(), (hits & remaining).bit_count(), test.bit_count()
            remaining &= ~hits
            writer.writerow([j+1,k,total,marginal,count,round(100*total/count,4),
                             round(100*marginal/count,4)," ".join(str(s) for _,s in group),
                             " | ".join(" ".join(terms[i] for i in q) for q,_ in group)])


if __name__ == "__main__":
    ap = argparse.ArgumentParser(description=__doc__)
    steps = (prepare, evidence, mine, report, exact)
    actions = {f.__name__: f for f in steps}
    ap.add_argument("step", choices=actions)
    actions[ap.parse_args().step]()
