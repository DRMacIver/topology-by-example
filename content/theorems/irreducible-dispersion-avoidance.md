---
name: Irreducible witnesses avoiding a countable set
kind: general
concerns: {properties: [pseudoradial, hereditarily-lindelof, countable-fan-tightness, sequential]}
status: lean
lean: TopologyByExample.FanTightness.irreducible_off_countable
---
## Statement

Suppose $X$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
and [pseudoradial](../properties/pseudoradial.md), with
[countable fan tightness](../properties/countable-fan-tightness.md).
Let $A$ be [sequentially closed](../properties/sequential.md) and $x\in\overline A\setminus A$.
For every countable $E\subseteq X$, some [irreducible](../glossary/irreducible-closed-set.md)
$B\subseteq A\setminus E$ has $x\in\overline B$.

## Proof

As in the [irreducible subset argument](irreducible-fan-subsets.md),
take a minimal closed $M$ for which $x\in\overline{A\cap M}$.
Then $A\cap M$ is irreducible and sequentially closed.
By [countable deletion](irreducible-dispersion-deletion.md),
$B=(A\cap M)\setminus E$ still has $x\in\overline B$.

Now $\overline B\subseteq M$ and $B\subseteq A\cap\overline B$,
so minimality gives $\overline B=M$. Thus $B$ has the same
closure as $A\cap M$ and is irreducible. $\blacksquare$
