---
name: A product of two nonempty spaces is compact iff both factors are
kind: transfer
operator: product
rule: iff-all
property: compact
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.compactSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is compact if and only if $X$
and $Y$ are both compact.

## Proof

*If $X$ and $Y$ are compact.* Let $\mathcal{W}$ be an open cover of
$X \times Y$; we may assume it consists of open boxes, since a finite
subfamily of boxes contained in members of $\mathcal{W}$ gives a finite
subfamily of $\mathcal{W}$. Fix $x \in X$. The subspace $\{x\} \times Y$ is
homeomorphic to $Y$, so finitely many boxes $U_i \times V_i$ cover it; let
$U_x = \bigcap_i U_i$, an open set containing $x$, so that these finitely many
boxes cover $U_x \times Y$. Finitely many $U_{x_1}, \dots, U_{x_k}$ cover $X$,
and the corresponding finitely many boxes cover $X \times Y$.

*If $X \times Y$ is compact.* The projection $X \times Y \to X$ is continuous,
and it is surjective because $Y$ is nonempty, so $X$ is compact by the theorem
that [continuous images of compact spaces are compact](continuous-image-compact.md).
Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second
direction only: if $Y$ is empty, then $X \times Y$ is empty, and so compact,
whatever $X$ is.
