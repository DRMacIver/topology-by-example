---
name: A product of two nonempty spaces is anticompact iff both factors are
kind: transfer
operator: product
rule: iff-all
property: anticompact
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CoreProductTransfers.anticompactSpace_prod
axioms: []
status: lean
lean: TopologyByExample.CoreProductTransfers.anticompactSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [anticompact](../properties/anticompact.md) if and only if $X$ and $Y$ are both anticompact.

## Proof

*If $X$ and $Y$ are anticompact.* Let $K \subseteq X \times Y$ be compact. Its coordinate projections $\pi_1(K) \subseteq X$ and $\pi_2(K) \subseteq Y$ are continuous images of a compact set, hence compact, and therefore finite. Since $K \subseteq \pi_1(K) \times \pi_2(K)$, the set $K$ is finite.

*If $X \times Y$ is anticompact.* Since $Y$ is nonempty, choose $y_0 \in Y$. For any compact subset $K \subseteq X$, the image $K \times \{y_0\}$ under the continuous injection $x \mapsto (x, y_0)$ is compact in $X \times Y$, hence finite, and so $K$ is finite. Exchanging the roles of $X$ and $Y$ gives the same for $Y$, using the nonemptiness of $X$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty and therefore anticompact, whatever $X$ is.
