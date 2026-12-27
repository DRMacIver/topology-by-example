---
name: 'Bounding the clopen count of a compact power'
kind: general
concerns:
  properties: [compact, countably-many-clopen-sets]
status: lean
lean: TopologyByExample.Cardinals.clopenCount_power_le
---
## Statement

For a [compact](../properties/compact.md) space $X$ and any index set $I$,
$$\operatorname{clop}(X^I)\leq\max(|I|,\operatorname{clop}(X)),$$
where $\operatorname{clop}$ counts clopen sets with a minimum of $\aleph_0$.

## Proof

Each finite power has clopen count at most $\operatorname{clop}(X)$.
For a nonempty $X$ this follows by induction using the
[compact product formula](clopen-count-compact-product.md).
The zeroth power is a singleton, and a positive power of the empty
space is empty.

By [compactness of the power](tychonoff.md) each clopen set in it is
compact and so [comes from a finite subproduct](compact-clopen-cylinders.md).
The number of finite subsets of $I$ is at most the displayed maximum,
as is the number of choices on each finite subset. Their product is
still bounded by that infinite cardinal. $\blacksquare$
