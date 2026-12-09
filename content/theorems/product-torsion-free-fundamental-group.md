---
name: A product of nonempty spaces has torsion-free fundamental group iff both factors do
kind: transfer
operator: product
rule: iff-all
property: torsion-free-fundamental-group
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CWComplexes.prod_torsionFreeFundamentalGroup_iff
---
## Statement

If $X$ and $Y$ are nonempty, then the [product](../operators/product.md) $X \times Y$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md) if and only if both $X$ and $Y$ have torsion-free fundamental group.

## Proof

For every $(x, y) \in X \times Y$, $\pi_1(X \times Y, (x, y)) \cong \pi_1(X, x) \times \pi_1(Y, y)$. A direct product of two groups is torsion-free if and only if both factors are torsion-free. $\blacksquare$
