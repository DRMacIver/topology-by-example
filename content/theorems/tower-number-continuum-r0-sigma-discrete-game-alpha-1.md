---
name: 'From $\alpha_4$ to $\alpha_1$ on completely normal $\sigma$-discrete $R_0$ spaces by the $k$-Menger game when $\mathfrak t=\mathfrak c$'
kind: implication
hypotheses: [r0, sigma-discrete, completely-normal, alpha-4, strategically-k-menger]
conclusion: alpha-1
axioms: [tower-number-continuum]
status: lean
lean: TopologyByExample.Alpha.one_of_bounding_game_r0
lean_proof: "@TopologyByExample.Alpha.one_of_bounding_game_r0 X t h1 h2 h3 h4 (TopologyByExample.Alpha.bounding_of_tower a1) h5"
---
## Statement

Assume [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md).
Every [completely normal](../properties/completely-normal.md),
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$R_0$](../properties/r0.md) space that is
[strategically $k$-Menger](../properties/strategically-k-menger.md)
and has [$\alpha_4$](../properties/alpha-4.md) has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

By [$\mathfrak t\le\mathfrak b$](tower-number-le-bounding-number.md)
and [$\mathfrak b\le\mathfrak c$](bounding-number-bounds.md),
we have $\mathfrak b=\mathfrak c$.

Pass to the $T_1$ quotient as in the
[proof for $\alpha_3$](completely-normal-r0-sigma-discrete-game-alpha-3.md).
In the closure of each countable set in the quotient,
[Jones's inequality](jones-lemma-completely-normal-separable.md)
bounds the size of every discrete subspace $D$ by
$|D|<2^{|D|}\le\mathfrak c=\mathfrak b$.
Together with [absorption](alpha-4-strategic-k-menger-absorption.md)
this gives [$\alpha_1$ in the quotient](sigma-discrete-small-layers-alpha-1.md).
The property [lifts back](kolmogorov-quotient-alpha-1.md). $\blacksquare$
