---
name: 'From $\alpha_4$ to $\alpha_3$ by the $k$-Menger game on completely normal $\sigma$-discrete $R_0$ spaces'
kind: implication
hypotheses: [r0, sigma-discrete, completely-normal, alpha-4, strategically-k-menger]
conclusion: alpha-3
status: lean
lean: TopologyByExample.Alpha.three_of_discrete_game_r0
lean_proof: "@TopologyByExample.Alpha.three_of_discrete_game_r0 X t h1 h2 h3 h4 h5"
---
## Statement

Let $X$ be a [completely normal](../properties/completely-normal.md),
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$R_0$](../properties/r0.md) space.
If $X$ is [strategically $k$-Menger](../properties/strategically-k-menger.md)
and has [$\alpha_4$](../properties/alpha-4.md), it has
[$\alpha_3$](../properties/alpha-3.md).

## Proof

The Kolmogorov quotient is [$T_1$](kolmogorov-quotient-r0.md),
[completely normal](kolmogorov-quotient-completely-normal.md) and
[$\sigma$-discrete](kolmogorov-quotient-sigma-discrete.md).
It inherits [$\alpha_4$](kolmogorov-quotient-alpha-4.md) and
[the winning strategy](kolmogorov-quotient-strategically-k-menger.md).
At each point in the quotient a
[relatively compact set](alpha-4-strategic-k-menger-absorption.md)
therefore contains all but finitely many points of every set
converging to that point. This [gives $\alpha_3$](sigma-discrete-relative-alpha-3.md),
which [lifts back](kolmogorov-quotient-alpha-3.md). $\blacksquare$
