"""Certify the full profile of the double cylinder on the marked circles."""

import argparse

import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_seifert_rows as seifert
import gen_finite_t0_small_cores as small
from gen_finite_t0_small_joined import cylinder
from finite_poset_constructions import add_maximal_points

OUTPUT = small.OUTPUT.with_name("FiniteT0JoinedRow.lean")
WORD = 3297779904


def rows():
    core = cylinder()
    # Separate maximal neighbourhoods by upper leaves. The seam already
    # separates point 63, and its two lower points need leaves of their own.
    tips = [i for i in range(40, 70) if i != 63] + list(range(116, 142)) + [150, 151]
    return {WORD: core, WORD | 1024: add_maximal_points(core, tips)}


def free_map():
    # Retract onto the Seifert side and follow by the free deck map.
    _, loop, _ = small.relabel(small.SEIFERT, small.LOOP)
    _, _, perm = small.relabel(small.BUNDLE, small.MARK)
    retract = list(range(80)) + [loop[small.PROJECTION[i]] for i in perm] + loop
    return tuple(seifert.TURN[i] for i in retract)


def generate():
    header = finite.graphs.header(
        ["SmallJoined", "FastPerm", "FastPairs", "FastPieces"],
        "Profile of the double mapping cylinder",
        "The gluing is rigid and carries a fixed-point-free self-map.")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_joined_row.py")
    header = header.replace("module\n", "module\n\npublic import "
                            "TopologyByExample.Slices.FiniteT0.MapSearchCode\n", 1)
    namespace = "TopologyByExample.FinitePoset.JoinedRow"
    body = [header, f"""namespace {namespace}

open MapSearch

/-- The labelled double cylinder. -/
noncomputable abbrev joinedCode := HomologyCert.Joined154.code

/-- Homotopy profile of the double cylinder. -/
noncomputable def joinedData : ComponentHomotopyData joinedCode :=
  ⟨⟨false, true, false, false, true, false, false, false, true⟩, SmallOrders.joined_homotopy⟩
"""]
    order = cylinder()
    orders = rows()
    text = finite.row_body(body, namespace, [("joined", order)], orders, sorted(orders),
                           compact_maps=True, core_maps={order: free_map()})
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
