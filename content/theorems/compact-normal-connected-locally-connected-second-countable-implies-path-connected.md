---
name: Compact normal connected locally connected second countable spaces are path connected
kind: implication
hypotheses: [compact, normal, connected, locally-connected, second-countable]
conclusion: path-connected
status: lean
lean: TopologyByExample.compact_normal_connected_locallyConnected_secondCountable_pathPreconnected
---
## Statement

Every [compact](../properties/compact.md) [normal](../properties/normal.md) [connected](../properties/connected.md) [locally connected](../properties/locally-connected.md) [second countable](../properties/second-countable.md) space is [path connected](../properties/path-connected.md).

## Proof

Passing to the Kolmogorov quotient preserves compactness, normality, connectedness, local connectedness, and second countability, and produces a [$T_0$](../properties/t0.md) space. By the [$T_0$ compact pseudonormal theorem](t0-compact-pseudonormal-connected-locally-connected-second-countable-implies-path-connected.md), that quotient is path connected. Since the Kolmogorov quotient reflects path connectedness, $X$ is path connected. $\blacksquare$
