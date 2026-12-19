---
name: Countable fibres over sets below every measurable cardinal
kind: general
concerns:
  properties: [below-measurable]
status: lean
lean: TopologyByExample.BelowMeasurable.of_countable_fibres
---
## Statement

Let $f:X\to Y$ be a map of sets with countable fibres. If $Y$ has
[cardinality below every measurable cardinal](../properties/below-measurable.md),
then so does $X$.

## Proof

A countably complete ultrafilter on $X$ induces a countably complete
ultrafilter on $Y$ by taking inverse images under $f$. The latter
contains a singleton, so the original ultrafilter contains a fibre of
$f$. If it contained no singleton from that countable fibre, it would
contain all their complements and hence the intersection of those
complements, a contradiction. $\blacksquare$
