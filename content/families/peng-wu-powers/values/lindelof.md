---
property: lindelof
value: false
status: lean
lean: TopologyByExample.PengWuPowers.not_lindelof_power
when: [upper]
---
In $G_n^{n+1}$ let $U_\xi$ require every entry at row $a_\xi$
to be less than $1$. The sets $U_\xi$ are open and cover the
power since every tuple [vanishes above some row](../results/support.md).
For $\xi\leq\eta$ the [block](../results/blocks.md) with index $\eta$
gives a tuple outside $U_\xi$. A countable set of indices has an
upper bound $\eta<\omega_1$, so the corresponding sets miss that tuple.

For $k>n$ projection onto the first $n+1$ coordinates is a continuous
surjection. A Lindelöf domain would give a Lindelöf image. $\blacksquare$
