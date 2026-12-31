---
name: '$\alpha_1$ in hereditarily paracompact $R_1$ spaces of pointwise countable type'
kind: implication
hypotheses: [r1, hereditarily-paracompact, pointwise-countable-type]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.selection_of_paracompact_type
lean_proof: >-
  (@TopologyByExample.Alpha.selection_of_paracompact_type X t h1 h2 h3).1
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$R_1$](../properties/r1.md)
space of [pointwise countable type](../properties/pointwise-countable-type.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Let $C$ be a closed separable subspace. It remains hereditarily
paracompact and $R_1$, so it is
[hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).
Intersecting a compact witness and its outer base with $C$ gives
pointwise countable type there, since an open set in $C$ lifts to
an open set in the ambient space containing the complement of $C$.
Thus $C$ is [first countable](pointwise-countable-type-r1-hereditarily-lindelof-first-countable.md).
Apply the [closed separable subspace test](alpha-countable-closure-selection.md). $\blacksquare$
