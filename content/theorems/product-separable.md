---
name: A product of two separable spaces is separable
kind: transfer
operator: product
rule: all-implies
property: separable
axioms: []
status: lean
lean: instance
---
## Statement

If $X$ and $Y$ are separable, then so is $X \times Y$.

## Proof

Let $D_X \subseteq X$ and $D_Y \subseteq Y$ be countable dense sets. Then
$D_X \times D_Y$ is countable. We show that it is dense. A nonempty open set of
$X \times Y$ contains a nonempty open box $U \times V$. Since $U$ meets $D_X$
and $V$ meets $D_Y$, the box $U \times V$ meets $D_X \times D_Y$. $\blacksquare$
