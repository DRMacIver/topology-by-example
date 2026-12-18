---
name: Compactness for submetacompact spaces with a countable homeomorphism group and no closed point
kind: implication
hypotheses: [submetacompact, countable-homeomorphism-group, ~has-closed-point]
conclusion: compact
status: lean
lean: TopologyByExample.ExceptionalClosedPoints.compact_of_submetacompact_no_closed_point
---
## Statement

Suppose a [submetacompact](../properties/submetacompact.md) space
with [a countable homeomorphism group](../properties/countable-homeomorphism-group.md)
has no [closed point](../properties/has-closed-point.md).
Then it is [compact](../properties/compact.md).

## Proof

Let $E$ consist of the points with a topologically indistinguishable partner.
This set is finite. Otherwise there would be infinitely many disjoint
pairs of indistinguishable points, whether in one infinite class or in
infinitely many classes. Swapping any collection of the pairs preserves
every open set and would give uncountably many homeomorphisms.

The closure of each singleton $\{x\}$ is compact. Indeed, take a refinement of an open cover that is finite at $x$.
Every member meeting the closure contains $x$, so finitely many members
cover the closure.
If this closure misses $E$, it is T₀ and contains a point closed there,
hence closed in the whole space. An open set containing any point of the
closure contains $x$. Thus it suffices to cover $E$ and the closed points.

There are no closed points. Thus covering the finite set $E$ suffices,
and an arbitrary open cover has a finite subcover. $\blacksquare$
