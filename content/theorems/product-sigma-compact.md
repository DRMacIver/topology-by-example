---
name: A product of two nonempty spaces is σ-compact iff both factors are
kind: transfer
operator: product
rule: iff-all
property: sigma-compact
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.sigmaCompactSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is
[σ-compact](../properties/sigma-compact.md) if and only if $X$ and $Y$ are both
σ-compact.

## Proof

*If $X$ and $Y$ are σ-compact.* Write $X = \bigcup_m K_m$ and $Y = \bigcup_n L_n$
with all $K_m$ and $L_n$ compact. Then $X \times Y = \bigcup_{m,n} K_m \times L_n$
is a countable union. Each $K_m \times L_n$ is compact, by the theorem that
[a product of two nonempty spaces is compact if and only if both factors are](product-compact.md)
applied to the subspaces $K_m$ and $L_n$ (it is empty, and so compact, if one of
them is empty).

*If $X \times Y$ is σ-compact.* Let $X \times Y = \bigcup_n M_n$ with each $M_n$
compact. The projection $p$ onto $X$ is continuous and, since $Y$ is nonempty,
surjective. So $X = \bigcup_n p(M_n)$, and each $p(M_n)$ is compact, by the
theorem that
[continuous images of compact spaces are compact](continuous-image-compact.md).
Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction
only: if $Y$ is empty, then $X \times Y$ is empty, and so σ-compact, whatever $X$
is.
