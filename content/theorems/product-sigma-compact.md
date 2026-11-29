---
name: A product of two nonempty spaces is σ-compact iff both factors are
kind: transfer
operator: product
rule: iff-all
property: sigma-compact
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.sigmaCompactSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is
[σ-compact](../properties/sigma-compact.md) if and only if $X$ and $Y$ are both
σ-compact.

## Proof

*If $X$ and $Y$ are σ-compact.* If $X = \bigcup_m K_m$ and $Y = \bigcup_n L_n$
with all $K_m$, $L_n$ compact, then $X \times Y = \bigcup_{m,n} K_m \times L_n$,
a countable union, and each $K_m \times L_n$ is compact by
[the theorem for compact factors](product-compact.md) (applied to the
subspaces $K_m$ and $L_n$, or trivially if one of them is empty).

*If $X \times Y$ is σ-compact.* Let $X \times Y = \bigcup_n M_n$ with each $M_n$
compact. The projection $p$ onto $X$ is continuous and, since $Y$ is nonempty,
surjective, so $X = \bigcup_n p(M_n)$ and each $p(M_n)$ is compact, by the
theorem that [continuous images of compact spaces are compact](continuous-image-compact.md).
Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
