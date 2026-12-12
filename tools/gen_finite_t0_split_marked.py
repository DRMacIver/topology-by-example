"""Mark the split sphere with an additional leaf to distinguish wedge summands."""

import argparse

import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_split_sphere as split
from finite_poset_constructions import add_maximal_points

OUTPUT = split.OUTPUT.parent.parent / "FiniteT0SplitMarked.lean"


def generate():
    header = finite.graphs.header(
        ["SplitRows"], "An asymmetric pair of rigid fixed-point orders",
        "One extra beat point distinguishes this order from the 113-point summand.")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_split_marked.py")
    namespace = "TopologyByExample.FinitePoset.SplitMarked"
    body = [header, f"""namespace {namespace}

open MapSearch SplitRows
"""]
    core = split.split()[0]
    word = split.WORD | 1024
    marked = add_maximal_points(split.rows()[word], [0])
    text = finite.row_body(body, namespace, [("core00", core)], {word: marked}, [word],
                           compact_maps=True, fixed=(finite.projected.CoreClass(0, core),))
    text = text.replace("def row", "noncomputable def row")
    return compact.reuse_upper_sets(compact.column_checks(text), packed=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    if parser.parse_args().check:
        if OUTPUT.read_text() != generate():
            raise SystemExit(f"Stale file {OUTPUT}")
    else:
        OUTPUT.write_text(generate())
