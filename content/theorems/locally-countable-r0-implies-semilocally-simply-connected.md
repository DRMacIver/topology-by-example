---
name: Locally countable $R_0$ spaces are semilocally simply connected
kind: implication
hypotheses: [locally-countable, r0]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.semiSimple_of_locallyCountable_of_r0
---
## Statement

Every [locally countable](../properties/locally-countable.md) [$R_0$](../properties/r0.md) space is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

The Kolmogorov quotient $X_0$ is $T_1$ and locally countable, hence totally path-disconnected (by the argument in [locally countable $R_0$ spaces are aspherical](locally-countable-r0-implies-aspherical.md)). Every totally path-disconnected space is [semilocally simply connected](totally-path-disconnected-implies-semilocally-simply-connected.md), and the property [passes back from $X_0$ to $X$](kolmogorov-quotient-semilocally-simply-connected.md). $\blacksquare$
