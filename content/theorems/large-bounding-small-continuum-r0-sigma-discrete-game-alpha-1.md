---
name: 'From $\alpha_4$ to $\alpha_1$ on completely normal $\sigma$-discrete $R_0$ spaces by the $k$-Menger game under $\aleph_1<\mathfrak b\le\mathfrak c\le\aleph_2$'
kind: implication
hypotheses: [r0, sigma-discrete, completely-normal, alpha-4, strategically-k-menger]
conclusion: alpha-1
axioms: [~continuum-above-aleph-two, ~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.Alpha.one_of_bounding_game_r0
lean_proof: "@TopologyByExample.Alpha.one_of_bounding_game_r0 X t h1 h2 h3 h4 (TopologyByExample.Alpha.bounding_of_low_continuum a1 a2) h5"
---
## Statement

Assume [$\mathfrak c\le\aleph_2$](../axioms/continuum-above-aleph-two.md)
and [$\mathfrak b\ne\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [completely normal](../properties/completely-normal.md),
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$R_0$](../properties/r0.md) space that is
[strategically $k$-Menger](../properties/strategically-k-menger.md)
and has [$\alpha_4$](../properties/alpha-4.md) has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

The [bounds](bounding-number-bounds.md)
$\aleph_1\le\mathfrak b\le\mathfrak c$ force
$\mathfrak b=\mathfrak c=\aleph_2$. The
[argument under $\mathfrak t=\mathfrak c$](tower-number-continuum-r0-sigma-discrete-game-alpha-1.md)
uses only $\mathfrak b=\mathfrak c$ to bound discrete subspaces
of separable closures. Apply it to the Kolmogorov quotient as there.
$\blacksquare$
