---
value: true
status: lean
lean: TopologyByExample.UniformConeLargePsi.tychonoffSpace
---
Every singleton $\{d\}$ ($d \in D$) and every basic neighbourhood $\{p_A\} \cup (A \setminus F)$ ($A \in \mathcal{A}$, $F \subseteq A$ finite) is clopen in $Y$: for any $B \in \mathcal{A}$ with $B \ne A$, $B \cap A$ is finite so the complement of $\{p_A\} \cup (A \setminus F)$ is open. Thus $Y$ is Hausdorff and zero-dimensional, hence completely regular (the indicator function of a clopen neighbourhood separates any point from any disjoint closed set). Since the uniform-height cone preserves [complete regularity](../../theorems/uniform-cone-completely-regular.md) and the [Hausdorff property](../../theorems/uniform-cone-t2.md), $X = C_u(Y)$ is Tychonoff. $\blacksquare$
