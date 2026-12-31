---
name: Locally countable $R_0$ spaces have trivial first homology
kind: implication
hypotheses: [locally-countable, r0]
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.trivialFirstHomologySpace_of_locallyCountable_of_r0
---
## Statement

Every [locally countable](../properties/locally-countable.md) [$R_0$](../properties/r0.md) space has [trivial first homology](../properties/trivial-first-homology.md).

## Proof

The Kolmogorov quotient $X_0$ is $T_1$ and locally countable, hence totally path-disconnected (by the argument in [locally countable $R_0$ spaces are aspherical](locally-countable-r0-implies-aspherical.md)). Every totally path-disconnected space has [trivial first homology](totally-path-disconnected-implies-trivial-first-homology.md), and triviality of $H_1$ [passes back from $X_0$ to $X$](kolmogorov-quotient-trivial-first-homology.md). $\blacksquare$
