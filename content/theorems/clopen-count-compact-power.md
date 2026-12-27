---
name: 'Exact clopen count for powers of disconnected compact spaces'
kind: general
concerns:
  properties: [compact, connected, countably-many-clopen-sets]
status: lean
lean: TopologyByExample.Cardinals.clopenCount_power
---
## Statement

Let $X$ be [compact](../properties/compact.md) and disconnected, and
let $I$ be nonempty. With $\operatorname{clop}$ counting clopen sets
with a minimum of $\aleph_0$,
$$\operatorname{clop}(X^I)=\max(|I|,\operatorname{clop}(X)).$$

## Proof

The [upper bound](clopen-count-compact-power-bound.md) holds for any
compact factor. Each projection is onto, so pulling back clopen sets
along it gives the lower bound $\operatorname{clop}(X)$. Fix a
nonempty proper clopen set $U$ in $X$. Its inverse images along
different projections are distinct, since one can put a point of
$U$ at one coordinate and a point of the complement at another. $\blacksquare$
