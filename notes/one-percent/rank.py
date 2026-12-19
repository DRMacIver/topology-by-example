"""Reproduce the ranking from the prepared theorem-family screen of 3d25284a6."""
import csv
import sys
from pathlib import Path


def ranking(screen):
    lit, terms, base, extra, _, _ = screen.load()
    masks, _, joint = screen.sample(base, screen.scenarios(lit, extra)[-1], False)
    remaining = joint ^ screen.union(masks, screen.results(lit), joint)
    n = remaining.bit_count()
    assert n == 53_232
    candidates = {}
    for family, query, _, witnesses in screen.read(screen.TMP / "gaps"):
        if witnesses:
            continue
        # A retained sample hit also certifies SAT feasibility in the joint theory.
        hits = screen.intersect(masks, query, remaining).bit_count()
        if 100 * hits >= n:
            label = " ".join(terms[i] for i in query)
            candidates[tuple(sorted(query))] = hits, label, family

    order = sorted(candidates.values(), key=lambda r: (-r[0], r[1]))
    for rank, (hits, label, family) in enumerate(order, 1):
        yield rank, hits, n, round(100 * hits / n, 4), family, label


if __name__ == "__main__":
    sys.path.insert(0, str(Path(sys.argv[1]) / "notes/theorem-families"))
    import screen

    with Path(__file__).with_name("targets.csv").open("w", newline="") as f:
        writer = csv.writer(f, lineterminator="\n")
        writer.writerow(["rank", "hits", "profiles", "percentage", "family", "excluded_conjunction"])
        writer.writerows(ranking(screen))
