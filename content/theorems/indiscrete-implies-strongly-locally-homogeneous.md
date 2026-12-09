---
name: Every indiscrete space is strongly locally homogeneous
kind: implication
hypotheses: [indiscrete]
conclusion: strongly-locally-homogeneous
status: lean
lean: TopologyByExample.indiscrete_stronglyLocallyHomogeneous
---
## Statement

Every [indiscrete](../properties/indiscrete.md) space is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

The only nonempty open set in an indiscrete space is the whole space $X$, and every bijection of $X$ is an autohomeomorphism. For any $a, b \in X$, the transposition swapping $a$ and $b$ sends $a$ to $b$ and fixes the empty complement $X \setminus X$. $\blacksquare$
