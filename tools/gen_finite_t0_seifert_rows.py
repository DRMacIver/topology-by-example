"""Certify full profiles of the Seifert order and its beat extensions."""

import argparse

import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_small_cores as small
from finite_poset_constructions import add_maximal_points

OUTPUT = small.OUTPUT.with_name("FiniteT0SeifertRows.lean")
CORE, _, PERM = small.relabel(small.SEIFERT, small.LOOP)
TURN = tuple(PERM.index(small.DECK[i]) for i in PERM)


def rows():
    # Add an upper leaf at each rank-two point to separate the lower
    # points by maximal neighbourhoods. Repeat an orbit of leaves to
    # retain the free action while introducing noncommuting symmetries.
    tips = list(range(40, 70))
    return {
        3833602176: CORE,
        3833602048: add_maximal_points(CORE, list(range(5)) * 2),
        3834650816: add_maximal_points(CORE, [0]),
        3834650752: add_maximal_points(CORE, [0, 0]),
        3833603200: add_maximal_points(CORE, tips),
        3833603072: add_maximal_points(CORE, tips + list(range(40, 45))),
        3834651840: add_maximal_points(CORE, tips + [0]),
    }


def generate():
    header = finite.graphs.header(
        ["SmallOrders.Free80", "FastPerm", "FastPairs", "FastPieces"],
        "Profiles of the Seifert order and its extensions",
        "Deleting maximal beat points reduces each order to the same 80-point core.")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_seifert_rows.py")
    header = header.replace("module\n", "module\n\npublic import "
                            "TopologyByExample.Slices.FiniteT0.MapSearchCode\n", 1)
    namespace = "TopologyByExample.FinitePoset.SeifertRows"
    body = [header, f"""namespace {namespace}

open MapSearch

/-- Shared core of the beat extensions. -/
abbrev sphereCode := SmallOrders.sphere

/-- The nine homotopy coordinates of the common core. -/
def sphereData : ComponentHomotopyData sphereCode :=
  ⟨⟨false, true, false, false, true, false, false, true, true⟩, HomologyCert.Free80.homotopy⟩
"""]
    orders = rows()
    text = finite.row_body(body, namespace, [("sphere", CORE)], orders, sorted(orders),
                           reuse_free_aut=True, core_maps={CORE: TURN})
    text = text.replace("orderAutomorphismsCommute_of_involutions",
                        "orderAutomorphismsCommute_of_run")
    return compact.reuse_upper_sets(compact.column_checks(text), packed=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    if parser.parse_args().check:
        if OUTPUT.read_text() != generate():
            raise SystemExit(f"Stale file {OUTPUT}")
    else:
        OUTPUT.write_text(generate())
