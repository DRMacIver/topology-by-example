"""Replay the two small orders and their marked circles in Lean.

The downsets use the original point labels of the reduced Seifert and bundle
experiments. No assumption about the history of cell subdivisions is needed
for the certificates. Use --homology DIR to emit the two homotopy proofs.
"""

import argparse
from pathlib import Path
from textwrap import fill

OUTPUT = (Path(__file__).resolve().parents[1] / "lean" / "TopologyByExample" / "Wip"
          / "FiniteT0SmallOrders.lean")

SEIFERT = (
    1, 2, 4, 8, 16, 1180591620717411303460, 295147905179352825924, 4722366482869645213828,
    295147905179352826128, 4722366482869645214209, 1180591620717411304449,
    18889465931478580856833, 18889465931478580858888, 4722366482869645221896,
    73786976294838222856, 73786976294838239234, 18889465931478580920322, 295147905179352956930,
    73786976294838468624, 1180591620717411827728, 5017514388048999088128,
    20070057552195994255360, 4796153459164487614464, 19184613836657942069248,
    1254378597012266287104, 20955501267734092644454, 7378697629483887755732,
    8337928321316868589073, 29514790517935551024165, 33351713285267407253580,
    4833046947312976290313, 20180738016640399148035, 19332187789251905261578,
    5238875316942107058456, 1844674407388135850002, 35363612328205489056159,
    28153292255742499310079, 37121934681214587129407, 35247417487710842679903,
    27735281121850630575263, 377015131840328442068093, 714811368887244399175311,
    214830853544426428905755, 406049874674496042811518, 793136496441184439633879,
    442744410951538311182, 1770897634544023240723, 7083570131240279343260,
    28334204808192382208007, 110692286391279173657, 1125899906842627, 2251799813685272,
    4503599627370502, 9007199254741009, 18014398509481996, 33499323266653573095564,
    20771105884591009892355, 7600202673556412448792, 30400522463849495003206,
    8375398270216444576785, 19185775765361803659537, 1256702454419989479468,
    5022127199967333450243, 20079283176032663244824, 4814604706837824569478,
    110680464442257309697, 73786976294838206464, 442721857769029238792, 295147905179352825856,
    1770887431076116955138, 1180591620717411303424, 7083549724304467820560,
    4722366482869645213696, 28334198897217871282180, 18889465931478580854784,
    61501444741747649296393, 94963838491456780222474, 153255549764378971996434,
    310790744153858527199348, 638700066808119517251205,
)

DECK = (
    3, 4, 0, 1, 2, 9, 10, 11, 5, 12, 13, 14, 15, 16, 17, 8, 18, 19, 6, 7, 21, 22, 23, 24, 20,
    27, 28, 29, 30, 31, 32, 33, 34, 25, 26, 36, 37, 38, 39, 35, 41, 42, 43, 44, 40, 46, 47, 48,
    49, 45, 51, 52, 53, 54, 50, 56, 57, 58, 59, 55, 61, 62, 63, 64, 60, 67, 68, 69, 70, 71, 72,
    73, 74, 65, 66, 76, 77, 78, 79, 75,
)

LOOP = (
    2, 70, 5, 58,
)

BUNDLE = (
    1, 2, 4, 13, 21, 422212465066016, 8796093022276, 175921860444288, 36893496944586162445,
    76605251439837698, 36970058137177588821, 457465623742626, 76569990832074773,
    4503599627378689, 4503599627386882, 36893488147419136001, 18451529148314238978,
    36897991747046604800, 36893496943512387584, 281474977234946, 4538784000507904,
    140737490452482, 36898035736107155456, 202919031458070003712, 6931321321422978,
    184728724439236, 281475043819522, 175921994661888, 140742590726159, 140738025226244,
    8797166764036, 140739635838980, 4294967299, 43989055045632, 184474477628760391682,
    258254707337363456077, 35253091565570, 184467722353806704643, 202585554288836,
    4680071381008386, 185700786381097438455, 186928922099716, 92238509841198358529,
    8796093022208, 61572651155456, 35184372088832, 207530929276235661583, 140737488355328,
    281474976710656, 405914967236971515639, 184468988850004328501, 6755399441055746,
    4503599627370496, 73796405708705497141, 73805412908029444111, 258315681882235601103,
    76569989758320640, 144572653767229474, 294985779887742979, 93040337572512494135,
    1231796139456462850, 193050659724271857719, 4611888330311729156, 286220007415620051151,
    18451529148313632768, 36893488147419103232, 73787257769814917121, 184467722212072226816,
    405833154696281505795, 996147166932182155535,
)

MARK = (
    0, 2, 3, 4,
)

PROJECTION = (
    0, 0, 1, 2, 3, 3, 1, 1, 2, 3, 3, 3, 3, 0, 0, 0, 0, 0, 2, 0, 2, 2, 2, 2, 2, 1, 0, 1, 2, 1,
    1, 1, 0, 1, 0, 2, 3, 0, 1, 2, 3, 1, 0, 1, 1, 1, 2, 1, 0, 3, 3, 0, 0, 3, 2, 2, 3, 3, 0, 3,
    3, 3, 1, 2, 0, 0, 0, 0, 0, 2,
)


def relabel(rows, mark):
    """Transport both the order and its marked points along one linear extension."""
    perm = sorted(range(len(rows)), key=lambda i: (rows[i].bit_count(), i))
    index = {i: j for j, i in enumerate(perm)}
    down = tuple(sum(1 << index[j] for j in perm if rows[i] >> j & 1) for i in perm)
    return down, [index[i] for i in mark], perm


def literal(values):
    return fill(str(list(values)), width=96, initial_indent="  ", subsequent_indent="    ")


HEADER = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullPi1CertBridge

/-!
# Two small finite orders with marked circles

Generated by `uv run tools/gen_finite_t0_small_cores.py`. Do not edit by hand.
The names refer to the intended models. Identifying their homotopy types is a separate problem.

The generator was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.SmallOrders

"""


def connected(name, down):
    from finite_t0_pi1_certificates import bfs_tree

    tree = bfs_tree(down)
    return f"""instance {name}_connected : PathConnectedSpace {name}.Space :=
  Pi1Cert.pathConnectedSpace ⟨0,
{literal(tree.parent)},
{literal(tree.depth)}⟩ (by decide +kernel)"""


def render():
    s, loop, perm = relabel(SEIFERT, LOOP)
    b, mark, order = relabel(BUNDLE, MARK)
    deck = [perm.index(DECK[i]) for i in perm]
    proj = [PROJECTION[i] for i in order]
    return HEADER + f"""/-- Candidate Seifert model. -/
def sphere : Code := ⟨
{literal(s)}, by decide +kernel⟩

/-- Permutation of the Seifert model. -/
def turn : List ℕ :=
{literal(deck)}

/-- Candidate bundle model. -/
def bundle : Code := ⟨
{literal(b)}, by decide +kernel⟩

/-- Points on the Seifert side in circle order. -/
def loop : List ℕ := {loop}

/-- Points on the bundle side in circle order. -/
def mark : List ℕ := {mark}

/-- Projection onto the marked circle. -/
def projection : List ℕ :=
{literal(proj)}

{connected("sphere", s)}

{connected("bundle", b)}

end TopologyByExample.FinitePoset.SmallOrders
"""


def homology(directory):
    import finite_t0_homology_certificates as h

    directory.mkdir(parents=True, exist_ok=True)
    for name, rows, mark, model in [
        ("Free80", SEIFERT, LOOP, "sphere"),
        ("Bundle70", BUNDLE, MARK, "bundle"),
    ]:
        down, _, _ = relabel(rows, mark)
        cert, _ = h.lean_fast_certificate(name, down, name)
        header = HEADER.split("public import", 1)[0] + f"""public import TopologyByExample.Wip.FiniteT0SmallOrders
public import TopologyByExample.Wip.FiniteT0FullHomologyCertValues
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Standalone homology check for {name}

Generated by `uv run tools/gen_finite_t0_small_cores.py --homology DIR`. Do not edit by hand.

The generator was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.HomologyCert

open Code

set_option linter.longDeclaration false
"""
        link = f"theorem same_order : code = SmallOrders.{model} := rfl"
        cert = cert.removesuffix(f"end {name}\n")
        if f"end {name}" in cert:
            raise ValueError("Unexpected certificate footer")
        cert += f"{link}\n\nassert_standard_axioms agrees\n\n"
        if model == "sphere":
            header = header.replace("FiniteT0SmallOrders", "FiniteT0SmallAspherical")
            cert += """theorem homotopy :
    (⟨false, true, false, false, true, false, false, true, true⟩ :
      HomotopyValues).Agrees SmallOrders.sphere.Space :=
  SmallOrders.Seifert.homotopy (same_order ▸ agrees)

assert_standard_axioms homotopy

"""
        else:
            header = header.replace("FiniteT0SmallOrders", "FiniteT0SmallBundle")
            cert += """theorem homotopy :
    (⟨false, true, false, false, true, false, false, false, false⟩ :
      HomotopyValues).Agrees SmallOrders.bundle.Space :=
  SmallOrders.Bundle.homotopy (same_order ▸ agrees)

assert_standard_axioms homotopy

"""
        cert += f"end {name}\n"
        (directory / f"{name}.lean").write_text(
            header + "set_option maxRecDepth 8192\n\n" + cert
            + "\nend TopologyByExample.FinitePoset.HomologyCert\n"
        )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--homology", type=Path)
    args = parser.parse_args()
    if args.check:
        if OUTPUT.read_text() != render():
            raise SystemExit(f"Stale file {OUTPUT}")
    else:
        OUTPUT.write_text(render())
    if args.homology:
        homology(args.homology)
