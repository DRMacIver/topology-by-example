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

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) $Q$ of $X$ is
$T_0$, and it is [compact](kolmogorov-quotient-compact.md),
[normal](kolmogorov-quotient-normal.md),
[connected](kolmogorov-quotient-connected.md),
[locally connected](kolmogorov-quotient-locally-connected.md) and
[second countable](kolmogorov-quotient-second-countable.md) because $X$ is.
Normal spaces are [pseudonormal](normal-implies-pseudonormal.md), so $Q$ is
[path connected](t0-compact-pseudonormal-connected-locally-connected-second-countable-implies-path-connected.md).
Hence [$X$ is path connected](kolmogorov-quotient-path-connected.md). $\blacksquare$
