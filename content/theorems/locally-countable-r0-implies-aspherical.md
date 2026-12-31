---
name: Locally countable $R_0$ spaces are aspherical
kind: implication
hypotheses: [locally-countable, r0]
conclusion: aspherical
status: lean
lean: TopologyByExample.asphericalSpace_of_locallyCountable_of_r0
---
## Statement

Every [locally countable](../properties/locally-countable.md) [$R_0$](../properties/r0.md) space is [aspherical](../properties/aspherical.md).

## Proof

The Kolmogorov quotient $X_0$ is [$T_1$](kolmogorov-quotient-r0.md)
and [locally countable](kolmogorov-quotient-locally-countable.md). The compact
image of a path $p:[0,1]\to X_0$ is covered by finitely many countable open
neighbourhoods, so it is countable. The nonempty fibres of $p$ therefore form
a countable partition of $[0,1]$ into closed sets. By
[Sierpiński's theorem](sierpinski-theorem.md), there is only one such fibre.
Thus $X_0$ is totally path-disconnected, hence
[aspherical](totally-path-disconnected-implies-aspherical.md). Asphericity
[passes back from $X_0$ to $X$](kolmogorov-quotient-aspherical.md). $\blacksquare$
