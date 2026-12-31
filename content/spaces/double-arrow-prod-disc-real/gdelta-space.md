---
value: true
status: lean
lean: TopologyByExample.DoubleArrowProdDiscReal.gDeltaSpace
---
Let $F \subseteq X$ be closed. For each $r \in \mathbb{R}$, the slice $F_r = \{p \in D : (p, r) \in F\}$ is closed in $D$. Since $D$ is [hereditarily Lindelöf](../double-arrow/hereditarily-lindelof.md) and regular by compactness and Hausdorffness, it is [perfectly normal](../../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md). Thus each $F_r$ is a $G_\delta$-set in $D$. Write $F_r = \bigcap_{n \in \mathbb{N}} U_{r, n}$ with each $U_{r, n} \subseteq D$ open. For each $n \in \mathbb{N}$, the set $W_n = \bigcup_{r \in \mathbb{R}} (U_{r, n} \times \{r\})$ is open in $X$ because every $\{r\}$ is open in $\mathbb{R}_{\mathrm{disc}}$, and $\bigcap_{n \in \mathbb{N}} W_n = F$. $\blacksquare$
