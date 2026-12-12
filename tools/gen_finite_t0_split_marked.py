"""Mark the split sphere or Klein bottle with an additional leaf to distinguish wedge summands."""

import argparse

import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_small_klein as klein
import gen_finite_t0_split_sphere as split
from finite_poset_constructions import add_maximal_points

OUTPUT = split.OUTPUT.parent.parent / "FiniteT0SplitMarked.lean"
KLEIN_OUTPUT = OUTPUT.with_name("FiniteT0KleinMarked.lean")


def generate(use_klein=False):
    base, name = ("SmallKlein", "KleinMarked") if use_klein else ("SplitRows", "SplitMarked")
    core, word, rows = ((klein.CORE, 2224563392, klein.rows()) if use_klein
                        else (split.split()[0], split.WORD | 1024, split.rows()))
    header = finite.graphs.header(
        [base], "An asymmetric pair of rigid fixed-point orders",
        f"One extra beat point distinguishes this order from the {len(rows[word])}-point summand.")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_split_marked.py")
    namespace = f"TopologyByExample.FinitePoset.{name}"
    body = [header, f"""namespace {namespace}

open MapSearch {base}
"""]
    marked = add_maximal_points(rows[word], [0])
    text = finite.row_body(body, namespace, [("core00", core)], {word: marked}, [word],
                           compact_maps=True, fixed=(finite.projected.CoreClass(0, core),))
    text = text.replace("def row", "noncomputable def row")
    return compact.reuse_upper_sets(compact.column_checks(text), packed=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    check = parser.parse_args().check
    for use_klein, path in [(False, OUTPUT), (True, KLEIN_OUTPUT)]:
        if check:
            if path.read_text() != generate(use_klein):
                raise SystemExit(f"Stale file {path}")
        else:
            path.write_text(generate(use_klein))
