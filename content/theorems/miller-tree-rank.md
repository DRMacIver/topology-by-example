---
name: "The exact alternating rank for leaf tests with meagre errors"
kind: general
concerns:
  properties: [baire]
status: lean
lean: TopologyByExample.Miller.alternating_exact
---
## Statement

For the [field $R_h$ of leaf tests modified on meagre sets](miller-tree-upper.md)
on $T=\{0,1\}\times\omega^\omega$, let $h\ge1$.
The [alternating level](ordinal-sum-alternating-levels.md) $A_k(R_h)$
is the family of all sets with the Baire property if and only if
$k\ge h+1$.

## Proof

*At or above $h+1$.* The [upper bound](miller-tree-upper.md) gives
$L_{h+1}(R_h)$ equal to the family of sets with the Baire property.
Further additive levels coincide with it by monotonicity and closure
under countable unions and complements. Thus the
[parity formula](alternating-additive-levels.md) gives the same
family for all these alternating levels.

*Below $h+1$.* The [lower bound](miller-tree-lower.md) excludes
the unmarked root set $U$ from $L_h(R_h)$, and hence from every
earlier additive level. At odd $k\le h$ the alternating level
therefore misses $U$. At even $k\le h$ it misses $U^c$ by the parity
formula. Both sets are clopen and have the Baire property. $\blacksquare$
