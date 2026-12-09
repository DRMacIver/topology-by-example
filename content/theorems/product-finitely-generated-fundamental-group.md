---
name: A product of nonempty spaces has finitely generated fundamental group iff both factors do
kind: transfer
operator: product
rule: iff-all
property: finitely-generated-fundamental-group
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CWComplexes.prod_finitelyGeneratedFundamentalGroup_iff
---
## Statement

If $X$ and $Y$ are nonempty, then the [product](../operators/product.md) $X \times Y$ has [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md) if and only if both $X$ and $Y$ have finitely generated fundamental group.

## Proof

For every $(x, y) \in X \times Y$, $\pi_1(X \times Y, (x, y)) \cong \pi_1(X, x) \times \pi_1(Y, y)$. A direct product of two groups is finitely generated if and only if both factors are finitely generated. $\blacksquare$
