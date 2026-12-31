---
name: Locally countable $R_0$ spaces have torsion-free homology
kind: implication
hypotheses: [locally-countable, r0]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.torsionFreeHomologySpace_of_locallyCountable_of_r0
---
## Statement

Every [locally countable](../properties/locally-countable.md) [$R_0$](../properties/r0.md) space has [torsion-free homology](../properties/torsion-free-homology.md).

## Proof

The Kolmogorov quotient $X_0$ is $T_1$ and locally countable, hence totally path-disconnected (by the argument in [locally countable $R_0$ spaces are aspherical](locally-countable-r0-implies-aspherical.md)). Every totally path-disconnected space has [torsion-free homology](totally-path-disconnected-implies-torsion-free-homology.md), and torsion-freeness of homology [passes back from $X_0$ to $X$](kolmogorov-quotient-torsion-free-homology.md). $\blacksquare$
