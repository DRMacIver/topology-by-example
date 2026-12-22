---
name: Infinite Toronto spaces with an isolated point are scattered
kind: implication
hypotheses: [~finite, toronto, has-isolated-point]
conclusion: scattered
status: lean
lean: TopologyByExample.TorontoBeta.scattered
lean_proof: "by have : Infinite X := not_finite_iff_infinite.mp h1; exact TopologyByExample.TorontoBeta.scattered"
---
## Statement

Every infinite [Toronto space](../properties/toronto.md) with
an [isolated point](../properties/has-isolated-point.md) is
[scattered](../properties/scattered.md).

## Proof

Let $B$ be the union of all subspaces without isolated points.
Then $B$ itself has no isolated point, since each of its points
belongs to such a subspace. Hence $|B|<|X|$ by the Toronto
property. Its complement has the full cardinality of $X$ and
is scattered by the definition of $B$. Transfer this property
along a homeomorphism $X\cong X\setminus B$. $\blacksquare$
