---
name: 'The number of clopen sets in a compact product'
kind: general
concerns:
  properties: [compact, nonempty, countably-many-clopen-sets]
status: lean
lean: TopologyByExample.Cardinals.clopenCount_prod
---
## Statement

For nonempty [compact](../properties/compact.md) spaces $X$ and $Y$,
$$\operatorname{clop}(X\times Y)=\max(\operatorname{clop}(X),\operatorname{clop}(Y)),$$
where $\operatorname{clop}$ counts clopen sets with a minimum of $\aleph_0$.

## Proof

Every locally constant map on $X$ has finite range, since its open
fibres form a partition of a compact space. Thus the clopen sets of
the product are [finite unions of clopen rectangles](compact-factor-finite-clopen-rectangles.md).
The number of finite lists of such rectangles is bounded by the
displayed maximum. Conversely, both projections are surjective, so
the inverse images of distinct clopen sets are distinct. $\blacksquare$
