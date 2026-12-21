---
name: Hedgehog with sheets, two open copies and paired poles
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubleRay.Bristles
  module: TopologyByExample.Spaces.DoubleRay.Bristles
forms:
  subject: the hedgehog with sheets, two open copies and paired poles
---
## Definition

Let $X$ be the [countable metric hedgehog with open sheets](../sheet-hedgehog/index.md).

Use a closed copy $b(X)$, two open wings $w_0(X),w_1(X)$ and a pair
$P_i$ of indistinguishable poles on each side $i=0,1$. Write
$C_i=w_i(X)\cup P_i$ and $D(U)=b(U)\cup w_0(U)\cup w_1(U)$.
A set is open if it has open trace on each copy, contains both
$w_i(x)$ whenever it contains $b(x)$, and contains $C_i$ whenever
it meets $P_i$. These conditions are preserved under arbitrary
unions and finite intersections. At base points the bands $D(U)$
for open $U$ form a neighbourhood base.

## Description

The space is [contractible](contractible.md) and
[semiregular](semiregular.md). Although [some point has no compact
neighbourhood](weakly-locally-compact.md), the homeomorphism group
has [continuous compact-open operations](compact-open-homeo-group.md).
