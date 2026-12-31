---
name: 'From $\alpha_4$ to $\alpha_1$ by the $k$-Menger game under $\aleph_1<\mathfrak b\le\mathfrak c\le\aleph_2$'
kind: implication
hypotheses: [completely-normal, t1, sigma-discrete, alpha-4, strategically-k-menger]
conclusion: alpha-1
axioms: [~continuum-above-aleph-two, ~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.Alpha.one_of_bounding_game
lean_proof: "@TopologyByExample.Alpha.one_of_bounding_game X t h1 h2 h3 h4 (TopologyByExample.Alpha.bounding_of_low_continuum a1 a2) h5"
---
## Statement

Assume [$\mathfrak c\le\aleph_2$](../axioms/continuum-above-aleph-two.md)
and [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [completely normal](../properties/completely-normal.md)
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$T_1$](../properties/t1.md) space that is
[strategically $k$-Menger](../properties/strategically-k-menger.md)
and has [$\alpha_4$](../properties/alpha-4.md) also has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

The [bounds for $\mathfrak b$](bounding-number-bounds.md) give
$\aleph_2\le\mathfrak b\le\mathfrak c\le\aleph_2$.
Thus $\mathfrak b=\mathfrak c$. The
[proof under $\mathfrak t=\mathfrak c$](tower-number-continuum-sigma-discrete-game-implies-alpha-1.md)
uses only this equality to bound the sizes of discrete subspaces of
separable closures. Its argument gives $\alpha_1$ here as well.
$\blacksquare$
