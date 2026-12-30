---
name: Sequentiality of quasi-sober $T_D$-spaces with fan tightness
kind: implication
hypotheses: [pseudoradial, hereditarily-lindelof, t-d, quasi-sober, countable-fan-tightness]
conclusion: sequential
status: lean
lean: TopologyByExample.FanTightness.sequential_td
---
## Statement

Let $X$ be [pseudoradial](../properties/pseudoradial.md) and
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
If $X$ is [quasi-sober](../properties/quasi-sober.md) and has
[locally closed singletons](../properties/t-d.md),
then $X$ is [sequential](../properties/sequential.md).

## Proof

Suppose $A$ is sequentially closed and $x\in\overline A\setminus A$.
Choose an [irreducible subset](irreducible-fan-subsets.md)
$B\subseteq A$ with $x\in\overline B$. Take a generic point $y$
of $\overline B$. Its singleton is open in
$\overline{\{y\}}=\overline B$, so $y\in B$. The constant sequence
at $y$ converges to $x$, a contradiction. $\blacksquare$
