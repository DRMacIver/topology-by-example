---
name: Countable dispersion sets in locally connected Lindelöf T₁ spaces
kind: implication
hypotheses: [locally-connected, has-countable-dispersion-set, lindelof, t1]
conclusion: separable
status: lean
lean: TopologyByExample.separable_of_locallyConnected_dispersion_lindelof
---
## Statement

Every [locally connected](../properties/locally-connected.md),
[Lindelöf](../properties/lindelof.md) [T₁](../properties/t1.md) space
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [separable](../properties/separable.md).

## Proof

The connected components are open by local connectedness. Since they form
a disjoint cover, the Lindelöf property makes this cover countable. Add
one point of each component to a countable dispersion set $D$.

Every nonempty open set contains a nonempty connected open set $V$.
If $V$ misses $D$, then $V$ is a singleton because the complement of $D$
is totally disconnected. This singleton is open and closed by the T₁
property, so it is a whole component. Thus the enlarged countable set
meets every nonempty open set. $\blacksquare$
