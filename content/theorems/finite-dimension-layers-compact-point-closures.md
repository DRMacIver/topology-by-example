---
name: 'Compact point closures in finite dimension with countable dimension'
kind: general
concerns:
  properties: [finite-dimensional, countably-metacompact, countable-dimensional, compact]
status: lean
lean: TopologyByExample.TailDimension.compact_singleton_layers
---
## Statement

Let $X$ be [countably metacompact](../properties/countably-metacompact.md)
and [finite-dimensional](../properties/finite-dimensional.md).
If $X$ has [countable dimension](../properties/countable-dimensional.md),
then every singleton has compact closure.

## Proof

The Kolmogorov quotient is [countably metacompact](kolmogorov-quotient-countably-metacompact.md)
and [finite-dimensional](kolmogorov-quotient-finite-dimensional.md).
It inherits [countable dimension](kolmogorov-quotient-countable-dimensional.md).
Hence each point in the quotient
[specialises to a closed point](t0-countably-metacompact-countable-dimensional-closed-point.md).
It follows that its
[point closures are compact](finite-dimensional-compact-point-closures.md).

A singleton closure in $X$ is the preimage under the quotient map
of the corresponding point closure. It is compact, since all open sets
are saturated and an open cover descends to an open cover of that
compact point closure. $\blacksquare$
