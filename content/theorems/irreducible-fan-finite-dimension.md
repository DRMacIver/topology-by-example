---
name: Compact irreducible closures in finite dimension
kind: general
concerns: {properties: [compact, finite-dimensional]}
status: lean
lean: TopologyByExample.FanTightness.compact_irreducible
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md)
with [compact](../properties/compact.md) point closures.
Then every irreducible subset of $X$ has compact closure.

## Proof

Let $B$ be irreducible. The nonempty sets $B\cap U$ for $U$ open in
$X$ form a filter base by irreducibility. This filter converges to
every point of $\overline B$, since each neighbourhood of such a
point contains a nonempty relatively open subset of $B$. Conversely,
every limit belongs to $\overline B$ because the filter contains $B$.
The [set of limits is compact](finite-dimensional-compact-filter-limits.md).
$\blacksquare$
