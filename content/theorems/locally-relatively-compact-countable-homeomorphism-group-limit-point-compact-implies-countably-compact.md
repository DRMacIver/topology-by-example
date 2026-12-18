---
name: Countable compactness for locally relatively compact spaces with a countable homeomorphism group and limit point compactness
kind: implication
hypotheses: [locally-relatively-compact, countable-homeomorphism-group, limit-point-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.ExceptionalClosedPoints.countablyCompact_of_local
---
## Statement

Suppose a [locally relatively compact](../properties/locally-relatively-compact.md) space
with [a countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [limit point compact](../properties/limit-point-compact.md).
Then it is [countably compact](../properties/countably-compact.md).

## Proof

Let $E$ consist of the points with a topologically indistinguishable partner.
This set is finite. Otherwise there would be infinitely many disjoint
pairs of indistinguishable points, whether in one infinite class or in
infinitely many classes. Swapping any collection of the pairs preserves
every open set and would give uncountably many homeomorphisms.

The closure of each singleton $\{x\}$ is compact. Indeed, it is a closed subset of a compact closed neighbourhood of $x$.
If this closure misses $E$, it is T₀ and contains a point closed there,
hence closed in the whole space. An open set containing any point of the
closure contains $x$. Thus it suffices to cover $E$ and the closed points.

Consider a countable open cover with no finite subcover. Select a finite
subfamily covering $E$. For each $n$ there must be a closed point outside
that subfamily and the first $n$ members of the cover. The selected points
form an infinite set meeting each cover member in only finitely many points.
At any point, take a cover member containing it and remove all the other
selected points it contains. This gives a neighbourhood witnessing failure
of accumulation, a contradiction. Thus the space is countably compact. $\blacksquare$
