---
name: Compact open initial pieces
order: 3
status: lean
lean: TopologyByExample.TwoSidedGap.Data.isCompact_patch
---
## Statement

For each $s$ and $\alpha$ the set $K_s(\alpha)$ is compact.

## Proof

Induct on $\alpha$, the case $\alpha=0$ being immediate. From an open cover
of $K_s(\alpha)$ choose a set $U$ containing $e_s(\alpha)$, and take
$N_s(\beta,\alpha,F)\subseteq U$. Then
$$
K_s(\alpha)\setminus U\ \subseteq\ K_s(\beta)\cup F.
$$
Indeed, a natural point left over outside $F$ must belong to $C_s(\beta)$
and already lies outside $C_s(0)$. The right side is compact by induction.
The left side is closed in $X$ since [blocks are clopen](../values/zero-dimensional.md).
Finitely many members of the cover suffice there. Adding $U$ covers the
whole set. $\blacksquare$
