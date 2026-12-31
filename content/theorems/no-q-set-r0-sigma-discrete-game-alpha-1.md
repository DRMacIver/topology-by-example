---
name: 'From $\alpha_4$ to $\alpha_1$ on completely normal $\sigma$-discrete $R_0$ spaces by the $k$-Menger game without uncountable $Q$-sets'
kind: implication
hypotheses: [r0, sigma-discrete, completely-normal, alpha-4, strategically-k-menger]
conclusion: alpha-1
axioms: [~uncountable-q-set]
status: lean
lean: TopologyByExample.Alpha.one_of_no_largeQ_game_r0
lean_proof: "@TopologyByExample.Alpha.one_of_no_largeQ_game_r0 X t h1 h2 h3 h4 a1 h5"
---
## Statement

Assume [there is no uncountable $Q$-set](../axioms/uncountable-q-set.md).
Every [completely normal](../properties/completely-normal.md),
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$R_0$](../properties/r0.md) space that is
[strategically $k$-Menger](../properties/strategically-k-menger.md)
and has [$\alpha_4$](../properties/alpha-4.md) has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Pass to the $T_1$ quotient as in the
[proof for $\alpha_3$](completely-normal-r0-sigma-discrete-game-alpha-3.md).
For each countable relatively compact $C$ in this quotient,
[sequences from $C$ reach all its closure points](sigma-discrete-relative-closure.md).
Each discrete subspace of $\overline C$ therefore
[admits a coding by a $Q$-set](discrete-limits-q-set.md). It is countable
and hence smaller than [the bounding number](bounding-number-bounds.md).

Together with [absorption](alpha-4-strategic-k-menger-absorption.md)
this gives [$\alpha_1$ in the quotient](sigma-discrete-small-layers-alpha-1.md).
The property [lifts back](kolmogorov-quotient-alpha-1.md). $\blacksquare$
