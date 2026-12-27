---
name: A nonempty product is quasi-H-closed iff both factors are
kind: transfer
operator: product
rule: iff-all
property: quasi-h-closed
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.QuasiHClosedSpace.prod
status: lean
lean: TopologyByExample.QuasiHClosedSpace.prod_iff
---
## Statement

If $X$ and $Y$ are [quasi-H-closed](../properties/quasi-h-closed.md), then $X\times Y$ is quasi-H-closed.
If both factors are nonempty, the converse holds as well.

## Proof

*From the factors to the product.* Let $\mathcal U$ be an open cover of $X\times Y$.
For each $x\in X$ the [closed tube lemma](quasi-h-closed-tubes.md) supplies an open
neighbourhood $W_x$ of $x$ and a finite family $\mathcal F_x\subseteq\mathcal U$
whose closures cover $\overline{W_x}\times Y$. Choose finitely many $W_x$ whose closures
cover $X$. The corresponding families $\mathcal F_x$ together give the required selection.

*From the product to the factors.* Nonemptiness of both factors makes both projections
surjective, so both factors are [continuous images](quasi-h-closed-continuous-images.md)
of the product. $\blacksquare$
