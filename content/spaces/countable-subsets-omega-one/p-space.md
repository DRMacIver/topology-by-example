---
value: true
status: lean
lean: TopologyByExample.CountableSubsetsOmegaOne.pSpace
---
## Proof

Suppose $x\in\bigcap_{n\in\mathbb N}U_n$ with each $U_n$ open.
For each $n$ choose a [basic neighbourhood](index.md)
$N(x,\alpha_n)\subseteq U_n$. Then $\beta=\sup_n\alpha_n$
is still a countable ordinal. Agreement through $\beta$ implies
agreement through every $\alpha_n$, so
$N(x,\beta)\subseteq\bigcap_n U_n$. $\blacksquare$

The space is [T₁](t1.md) and [uncountable](countable.md), so it
[cannot be countably compact](../../theorems/p-space-countably-compact-finite.md).
