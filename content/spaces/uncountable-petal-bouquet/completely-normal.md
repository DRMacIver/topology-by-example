---
value: true
status: lean
lean: TopologyByExample.UncountablePetalBouquet.completelyNormalSpace
---
## Proof

Each petal $\{\alpha\} \times (0, 1]$ is metrizable and hence completely normal. If $A, B \subseteq Y$ are separated in $Y$, then for every $\alpha < \omega_1$ the traces $A_\alpha = \{r \in (0, 1] : (\alpha, r) \in A\}$ and $B_\alpha = \{r \in (0, 1] : (\alpha, r) \in B\}$ are separated in $(0, 1]$, so there exist disjoint open sets $U_\alpha, V_\alpha \subseteq (0, 1]$ with $A_\alpha \subseteq U_\alpha$ and $B_\alpha \subseteq V_\alpha$. Their disjoint unions $\bigsqcup_\alpha (\{\alpha\} \times U_\alpha)$ and $\bigsqcup_\alpha (\{\alpha\} \times V_\alpha)$ are disjoint open neighbourhoods of $A$ and $B$ in $Y$, so $Y$ is completely normal.

As shown on the [Hausdorff](t2.md) page, $Y$ is also Hausdorff and weakly locally compact. By [the one-point compactification of a completely normal, Hausdorff, weakly locally compact space is completely normal](../../theorems/one-point-compactification-completely-normal.md), $X$ is completely normal. $\blacksquare$
