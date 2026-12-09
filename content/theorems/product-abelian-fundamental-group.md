---
name: A product of nonempty spaces has abelian fundamental group iff both factors do
kind: transfer
operator: product
rule: iff-all
property: abelian-fundamental-group
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CWComplexes.prod_abelianFundamentalGroup_iff
---
## Statement

If $X$ and $Y$ are nonempty, then the [product](../operators/product.md) $X \times Y$ has [abelian fundamental group](../properties/abelian-fundamental-group.md) if and only if both $X$ and $Y$ have abelian fundamental group.

## Proof

For every $(x, y) \in X \times Y$, the coordinate projections induce a group isomorphism $\pi_1(X \times Y, (x, y)) \cong \pi_1(X, x) \times \pi_1(Y, y)$. A direct product of two groups is abelian if and only if both factors are abelian. $\blacksquare$
