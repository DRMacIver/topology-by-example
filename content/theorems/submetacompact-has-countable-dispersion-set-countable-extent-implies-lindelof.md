---
name: Lindelöfness for submetacompact spaces with a countable dispersion set and countable extent
kind: implication
hypotheses: [submetacompact, has-countable-dispersion-set, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.ExceptionalClosedPoints.lindelof_of_dispersion
---
## Statement

Suppose a [submetacompact](../properties/submetacompact.md) space
with [a countable dispersion set](../properties/has-countable-dispersion-set.md)
has [countable extent](../properties/countable-extent.md).
Then it is [Lindelöf](../properties/lindelof.md).

## Proof

Let $E$ be a countable dispersion set. Its complement is totally
disconnected and hence T₀.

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
