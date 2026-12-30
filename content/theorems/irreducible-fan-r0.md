---
name: Sequentiality of quasi-sober $R_0$-spaces with fan tightness
kind: implication
hypotheses: [pseudoradial, hereditarily-lindelof, r0, quasi-sober, countable-fan-tightness]
conclusion: sequential
status: lean
lean: TopologyByExample.FanTightness.sequential_r0
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) and
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
If $X$ is [quasi-sober](../properties/quasi-sober.md) and
[$R_0$](../properties/r0.md),
then $X$ is [sequential](../properties/sequential.md).

## Proof

Suppose $A$ is sequentially closed and $x\in\overline A\setminus A$.
Choose an [irreducible subset](irreducible-fan-subsets.md)
$B\subseteq A$ with $x\in\overline B$. The closure $\overline B$
is a point closure by quasi-sobriety, so all its points are
indistinguishable by $R_0$. A constant sequence at any point of $B$
therefore converges to $x$, a contradiction. $\blacksquare$
