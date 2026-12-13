"""Certify the beat cores of the bundle attachment and the Higman double."""

import argparse
import re
import textwrap

import finite_t0_higman_blocks as blocks
from finite_poset_search import upper_sets
import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_small_cores as small

WORD = 1419256000
NS = "TopologyByExample.FinitePoset.BundleAttachment"


def cylinder(double=False):
    data = blocks.aspherical_data()
    hop = data["codes"]["hop"].rows
    # The two minima and the last two maxima in the six-point circle.
    xa = data["embs"]["circleXA"].fwd
    seam = [data["embs"]["xaHopA"].fwd[xa[i]] for i in (0, 1, 4, 5)]
    if double:
        bundle = tuple(hop)
        mark = seam
        seam = [mark[i ^ 1] for i in range(4)]
    else:
        bundle, mark, _ = small.relabel(small.BUNDLE, small.MARK)
    n = len(bundle)
    return bundle + tuple(x << n for x in hop) + tuple(
        bundle[x] | (hop[y] << n) | (m << (n + len(hop)))
        for x, y, m in zip(mark, seam, (1, 2, 7, 11), strict=True)
    )


def header(imports, title, text):
    return finite.graphs.header(imports, title, text).replace(
        "gen_finite_t0_graphs.py", "gen_finite_t0_bundle_attachment.py"
    )


def certificates(raw, core, trace, kept, checks, namespace, title, action):
    nl = finite.projected.nat_list
    mask = sum(1 << i for i in kept)
    checks = "\n\n".join(finite.pi.gc.no_long_decl(block) for block in checks.split("\n\n"))
    maps = header(["FastPerm", "FullCode"], f"Order checks for the {title}",
                  f"Delete beat points from the cylinder and check {action} on the resulting core.")
    maps = maps.replace(
        "module\n", "module\n\npublic import TopologyByExample.Slices.FiniteT0.MapSearchCode\n", 1
    )
    maps += f"""
namespace {namespace}

open MapSearch

set_option maxRecDepth 20000

{compact.column_checks(checks)}

end {namespace}
"""
    transfer = header(["FastEmbed", "FastPerm", "FullCode"], f"Reducing the {title}",
                      "The cylinder has two targets and four points on its seam.")
    transfer += finite.projected.wrap(f"""
namespace {namespace}

set_option maxRecDepth 20000

/-- The complete cylinder order. -/
def raw : Code := ⟨{nl(raw)}, by decide +kernel⟩

/-- Its beat core. -/
def core : Code := ⟨{nl(core)}, by decide +kernel⟩

private def ups : List ℕ :=
  {nl(upper_sets(raw))}

theorem hom : Nonempty (ContinuousMap.HomotopyEquiv core.Space raw.Space) := by
  have hu : raw.upsOK ups = true := Code.upsOK_of_transposeOK (by decide +kernel)
  have hd : raw.checkDismantle ups (2 ^ raw.n - 1) {trace}
      {mask} = true :=
    by decide +kernel
  have he : raw.embedCheck core {nl(kept)}
      {mask} = true :=
    Code.embedCheck_of_packed (by decide +kernel)
  obtain ⟨e, h⟩ := Code.exists_equiv_of_embedCheck he
  exact ⟨(homeomorphOfOrderEquiv e h).toHomotopyEquiv.trans
    (homotopyEquivOfDismantles (Code.dismantles_univ hu hd)).symm⟩

end {namespace}
""")
    return maps, transfer


def generate():
    raw = cylinder()
    (_, trace, kept, core), = finite.reduced.components(raw)
    assert len(raw) == 235 and len(core) == 167
    gen = finite.projected.Generator([])
    gen.cores.append(finite.projected.CoreClass(0, core))
    item = gen.emit(0, finite.projected.Witness(WORD % (1 << 22), "bundle attachment", core),
                    direct_maps=True, compact_maps=True)
    assert len(gen.cores) == 1
    # Rational acyclicity will supply the fixed-point property.
    start = item.text.index("theorem w000_fpp")
    end = item.text.index("theorem w000_rigid", start)
    checks = item.text[:start] + item.text[end:]
    checks = checks.replace(
        "theorem w000_hfpp",
        "variable (w000_fpp : FixedPointProperty w000.Space)\n\n"
        "include w000_fpp\n\ntheorem w000_hfpp",
    )
    checks = checks.replace("of_true w000_hfpp", "of_true (w000_hfpp w000_fpp)")
    maps, transfer = certificates(raw, core, trace, kept, checks, NS, "bundle attachment", "rigidity")
    bundle, mark, _ = small.relabel(small.BUNDLE, small.MARK)
    cone = bundle + (1 << 70,) + tuple(
        bundle[x] | (1 << 70) | (m << 71)
        for x, m in zip(mark, (1, 2, 7, 11), strict=True)
    )
    cert, _ = finite.hom.lean_fast_certificate("BundleCone", cone, "The 75-point mapping cone.")
    homology = header(["FullHomologyCertValues"], "Homology of the bundle attachment",
                      "The mapping cone has torsion in positive degree and trivial first homology.")
    homology = homology.replace("public section", "public noncomputable section") + """
namespace TopologyByExample.FinitePoset.HomologyCert

open Code

set_option maxRecDepth 8192
set_option linter.longDeclaration false

""" + cert + """
end TopologyByExample.FinitePoset.HomologyCert
"""
    return {"Maps": maps, "Transfer": transfer, "Homology": homology}


def generate_double():
    namespace = "TopologyByExample.FinitePoset.DoubleCylinder.HigmanDouble"
    raw = cylinder(double=True)
    (_, trace, kept, core), = finite.reduced.components(raw)
    assert len(raw) == 326 and len(core) == 190
    gen = finite.projected.Generator([])
    witness = finite.projected.Witness(8320, "Higman double", core)
    item = gen.emit(0, witness, direct_maps=True, compact_maps=True)
    maps, transfer = certificates(
        raw, core, trace, kept, item.text, namespace, "Higman double", "automorphisms"
    )
    maps = maps.replace(
        "module\n", "module\n\npublic import TopologyByExample.Wip.FiniteT0CompactCommon\n", 1
    )
    # Keep 326-bit masks on a single line and allow the full cylinder literals.
    transfer = re.sub(r"\b[0-9]{85,}\b", lambda m: hex(int(m[0])), transfer)
    transfer = "\n".join(
        textwrap.fill(line, width=98, subsequent_indent="    ", break_long_words=False)
        if len(line) > 100 else line for line in transfer.split("\n")
    )
    transfer = transfer.replace(
        "/-- The complete", "set_option linter.longDeclaration false\n\n/-- The complete"
    )
    return {"Maps": maps, "Transfer": transfer}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    outputs = {f"Bundle{k}": v for k, v in generate().items()}
    outputs.update({f"Double{k}": v for k, v in generate_double().items()})
    for suffix, text in outputs.items():
        path = finite.DIRECTORY / f"FiniteT0Fast{suffix}.lean"
        if args.check:
            if path.read_text() != text:
                raise SystemExit(f"Stale file {path}")
        else:
            path.write_text(text)
