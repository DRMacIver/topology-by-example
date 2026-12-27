---
name: 'The clopen count of a countable power of a compact space'
kind: general
concerns:
  properties: [compact, countably-many-clopen-sets]
status: lean
lean: TopologyByExample.Cardinals.clopenCount_countablePower
---
## Statement

For [compact](../properties/compact.md) $X$,
$$\operatorname{clop}(X^{\mathbb N})=\operatorname{clop}(X),$$
where $\operatorname{clop}$ counts clopen sets with a minimum of $\aleph_0$.

## Proof

The [upper bound for powers](clopen-count-compact-power-bound.md)
reduces to $\operatorname{clop}(X)$, since the index set is countable.
Pullback by projection to the first coordinate gives the reverse
inequality. $\blacksquare$
