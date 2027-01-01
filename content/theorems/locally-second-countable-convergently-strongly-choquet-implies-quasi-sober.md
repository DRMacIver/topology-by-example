---
name: Every locally second countable convergently strongly Choquet space is quasi-sober
kind: implication
hypotheses: [locally-second-countable, convergently-strongly-choquet]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.quasiSober
---
## Statement

Every [locally second countable](../properties/locally-second-countable.md) [convergently strongly Choquet](../properties/convergently-strongly-choquet.md) space is [quasi-sober](../properties/quasi-sober.md).

## Proof

Cover the space by second countable open sets. Each inherits [convergent play](convergent-choquet-subspaces.md), so its [Kolmogorov quotient is quasi-Polish](kolmogorov-quotient-quasi-polish.md) and hence [sober](completely-quasi-metrizable-implies-sober.md). Thus each open piece is [quasi-sober](kolmogorov-quotient-quasi-sober.md).

For any nonempty irreducible closed set $F$, choose a piece $U$ meeting it. Then $F\cap U$ is irreducible and dense in $F$, since any two nonempty relatively open subsets of $F$ intersect. A generic point of $F\cap U$ in $U$ therefore has closure $F$ in the whole space. $\blacksquare$
