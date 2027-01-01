---
value: true
status: lean
lean: TopologyByExample.CountableSupportTop.convergentlyStronglyChoquet
---
This [$B$-space](b-space.md) is a
[$C$-space](../../theorems/b-space-implies-c-space.md), so apply the
[chain criterion](../../theorems/convergent-choquet-chains.md).
An increasing sequence $(A_n)$ for [inclusion](results/order.md) has
union $A$ in $X$. Either some $A_n=J$ or the union is countable.
Each finite $F\subseteq A$ lies in some $A_n$ by monotonicity,
so each basic neighbourhood $U_F$ of $A$ meets the sequence. Thus $A$
is an upper bound in the closure of the range. $\blacksquare$
