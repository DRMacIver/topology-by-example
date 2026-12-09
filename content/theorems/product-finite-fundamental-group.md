---
name: A product of nonempty spaces has finite fundamental group iff both factors do
kind: transfer
operator: product
rule: iff-all
property: finite-fundamental-group
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CWComplexes.prod_finiteFundamentalGroup_iff
---
## Statement

If $X$ and $Y$ are nonempty, then the [product](../operators/product.md) $X \times Y$ has [finite fundamental group](../properties/finite-fundamental-group.md) if and only if both $X$ and $Y$ have finite fundamental group.

## Proof

For every $(x, y) \in X \times Y$, $\pi_1(X \times Y, (x, y)) \cong \pi_1(X, x) \times \pi_1(Y, y)$. A direct product of two groups is finite if and only if both factors are finite. $\blacksquare$
