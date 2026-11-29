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

If $X$ and $Y$ are separable, so is $X \times Y$.

## Proof

Let $D \subseteq X$ and $E \subseteq Y$ be countable and dense. Then $D \times E$
is countable, and it meets every nonempty open set: such a set contains a
nonempty open box $U \times V$, and $U$ meets $D$, $V$ meets $E$.
$\blacksquare$
