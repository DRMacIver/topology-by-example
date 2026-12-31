---
name: Locally countable $R_0$ spaces have abelian fundamental groups
kind: implication
hypotheses: [locally-countable, r0]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.abelianFundamentalGroupSpace_of_locallyCountable_of_r0
---
## Statement

Every [locally countable](../properties/locally-countable.md) [$R_0$](../properties/r0.md) space has [abelian fundamental groups](../properties/abelian-fundamental-group.md).

## Proof

The Kolmogorov quotient $X_0$ is $T_1$ and locally countable, hence totally path-disconnected (by the argument in [locally countable $R_0$ spaces are aspherical](locally-countable-r0-implies-aspherical.md)). Every totally path-disconnected space has [abelian fundamental groups](totally-path-disconnected-implies-abelian-fundamental-group.md), and the property [passes back from $X_0$ to $X$](kolmogorov-quotient-abelian-fundamental-group.md). $\blacksquare$
