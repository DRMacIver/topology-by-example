---
name: Lindelöfness for submetacompact spaces with a countable homeomorphism group and countable extent
kind: implication
hypotheses: [submetacompact, countable-homeomorphism-group, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.ExceptionalClosedPoints.lindelof_of_countable_homeo
---
## Statement

Suppose a [submetacompact](../properties/submetacompact.md) space
with [a countable homeomorphism group](../properties/countable-homeomorphism-group.md)
has [countable extent](../properties/countable-extent.md).
Then it is [Lindelöf](../properties/lindelof.md).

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

Cover $E$ with countably many members. For the closed points use the
[closed point selection argument](t0-submetacompact-countable-extent-implies-lindelof.md).
In each refining cover select a maximal set of closed points of finite
multiplicity, no two in one member. Each selector has no accumulation
point and hence is countable. The members meeting it cover all the
closed points of finite multiplicity in that cover. Thus the countably
many refining covers together supply a countable subcover. $\blacksquare$
