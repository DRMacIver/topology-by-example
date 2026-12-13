"""Fixed-point models with fundamental group Z × Z/2, from the reduced witnesses."""

import argparse

import gen_finite_t0_fixed as fixed
import gen_finite_t0_finite_pi as finite

pi = fixed.higher.pi
gc = pi.gc
OUTPUT = finite.DIRECTORY / "FiniteT0FastFixedAbelianCodes.lean"

# Beat cores of ee6acdc0 and 12e2d4d3 in the finite-space search.
CORES = (
    (1, 2, 4, 8, 16, 35, 73, 137, 262, 524, 1036, 2068, 4116, 8210, 16402, 32792,
     65560, 131079, 274710, 559644, 1117212, 2248727, 4235387, 8437947, 16859934,
     33759327, 67322015, 134390815),
    (1, 2, 4, 8, 16, 32, 67, 137, 265, 518, 1036, 2060, 4132, 8228, 16418, 32802,
     65576, 131112, 262151, 524336, 1048624, 2097200, 4219430, 8459308, 16914476,
     33857575, 67191019, 134316395, 268600878, 537280687, 1074168111, 2147829807,
     4296540208, 8592556080, 17183014960, 34362884144, 120262230064, 167507394608,
     322126217264),
)


def certificate(name, order):
    """Replace a by c = bab. The relators [a,b] and ab³ab then give [b,c] and c²."""
    target = pi.targets()["zTimesZ2"]
    model = pi.Model(name, "", "fixed-point model", order, target.lean)
    tree = pi.bfs_tree(order)
    pres = pi.edge_pres(order, tree)
    sim = pi.simplify(pres)
    b, a = (2 * i for i in sim.kept)
    square = (a, b, b, b, a, b)
    comm = (a, b, a + 1, b + 1)
    assert set(sim.final) == {(), square, comm}
    images = {a // 2: (1, 2, 1), b // 2: (0,)}
    fwd = [pi.substitute(sim.full[i], images) for i in range(pres.gens)]
    bwd = [(b,), (b, a, b)]
    # The image of ab³ab is the image of [a,b] followed by c².
    factor = pi.match_word(pi.substitute(comm, images), target.pres.rels)
    assert factor is not None
    forward = {(): [], comm: [factor], square: [factor, ((), 1, False)]}
    # [b,c] = b [a,b]⁻¹ b⁻¹ and c² = [a,b]⁻¹ ab³ab.
    inv = gc.inverse_factors(pi.full_factors(sim, sim.final.index(comm)))
    backward = [pi.conj_factors((b,), inv), inv + pi.full_factors(sim, sim.final.index(square))]
    back = [[((), sim.full_lemma[i], True)] if i in sim.full_lemma else []
            for i in range(pres.gens)]
    deriv, flat = sim.deriv.pruned(backward + back)
    tz = pi.Tietze(fwd, bwd, [forward[r] for r in sim.final], flat[:2], flat[2:], [[], []])
    assert gc.check_derivation(deriv)
    assert pi.check_tietze(deriv, target.pres, tz)
    return pi.Certificate(model, order, tree, pres, deriv, target, tz)


def generate():
    em = gc.Emitter()
    em.add(finite.graphs.header(
        ["FullPi1CertBridge", "FullGroupCertExamples", "FastFixedRows"],
        "Two fixed-point models with infinite abelian fundamental group and torsion",
        """In both edge presentations the remaining generators a and b commute
and satisfy ab³ab = 1. Replacing a by bab exhibits the group as ℤ × ℤ/2.
The search certificates rule out fixed-point-free monotone endomorphisms.""")
        .replace("module\n", "module\n\npublic import TopologyByExample.Slices.FiniteT0.MapSearchCode\n", 1)
        .replace("gen_finite_t0_graphs.py", "gen_finite_t0_fixed_abelian.py"))
    em.add("""namespace TopologyByExample.FinitePoset.Pi1Cert.Examples

open TopologyByExample.GroupCert TopologyByExample.GroupCert.Examples MapSearch

set_option linter.longDeclaration false
""")
    for i, order in enumerate(CORES):
        name = f"fixedAbelian{i}"
        pi.emit_body(em, certificate(name, order))
        em.add(fixed.search_proof(name + "Code", order))
    em.add(pi.FOOTER)
    return em.render()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    if parser.parse_args().check:
        if OUTPUT.read_text() != generate():
            raise SystemExit(f"stale generated file {OUTPUT}")
    else:
        OUTPUT.write_text(generate())
