---
name: Countable extent and a countable dispersion set with local injective paths
kind: implication
hypotheses: [locally-injectively-path-connected, has-countable-dispersion-set, countable-extent]
conclusion: separable
status: lean
lean: TopologyByExample.LocallyInjectivelyPathConnectedSpace.separable_of_countableExtent
---
## Statement

Let $X$ be [locally injectively path connected](../properties/locally-injectively-path-connected.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ has [countable extent](../properties/countable-extent.md),
then it is [separable](../properties/separable.md).

## Proof

Every isolated point is [closed](locally-injectively-path-connected-isolated-implies-closed-point.md)
and hence forms a component by itself. Components are open by local
connectedness. Thus the set $I$ of isolated points has no accumulation
point, since the component of each point meets $I$ only possibly
at that point. Countable extent makes $I$ countable.

Let $D$ be a countable dispersion set. Any nonempty open set
missing $D$ contains a nonempty open injectively path connected
set. Since $X\setminus D$ is totally disconnected, this smaller
set must be a singleton. Thus $D\cup I$ is countable and dense. $\blacksquare$
