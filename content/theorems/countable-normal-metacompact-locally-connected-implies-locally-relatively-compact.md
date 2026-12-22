---
name: Compact components in countable normal metacompact spaces
kind: implication
hypotheses: [countable, normal, metacompact, locally-connected]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.locallyRelativelyCompact_of_countable_normal_metacompact
---
## Statement

Every countable normal metacompact locally connected space is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Let $C$ be a connected component. It is closed, so it inherits normality
and metacompactness. Since $C$ is countable and connected,
[every continuous real function on it is constant](connected-countable-implies-strongly-connected.md).
By normality this makes $C$
[ultraconnected](normal-strongly-connected-implies-ultraconnected.md).
Thus $C$ is [compact](ultraconnected-metacompact-implies-compact.md).

Local connectedness makes each component open. Each point therefore
has an open neighbourhood equal to its own compact closure. $\blacksquare$
