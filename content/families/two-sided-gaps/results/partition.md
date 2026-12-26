---
name: Partitioning the shifted tower complements
order: 9
status: lean
lean: TopologyByExample.TwoSidedGap.exists_tower_partition
---
## Statement

There is a gap as in the [definition](../index.md) with $A_0$ infinite
and $A_\alpha\cup B_\alpha=H_\alpha$ for every $\alpha<\omega_1$.

## Proof

Apply the [prescribed partition theorem](prescribed.md) to the shifted
complements $H_\alpha$. Their complements are infinite since they belong
to the tower. At each stage take $O=H_\alpha\setminus T_\alpha$. Then
$H_\alpha\setminus O=T_\alpha\setminus T_{\alpha+1}$ is infinite.
For $\beta<\alpha$ both $T_\alpha$ and $T_{\alpha+1}$ are almost
contained in $T_{\beta+1}$, so $H_\beta\subseteq^* O$. $\blacksquare$
