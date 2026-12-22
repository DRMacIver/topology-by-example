---
name: The Fortissimo space with a shared interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SharedInterval.Fort
  module: TopologyByExample.Spaces.SharedFort
forms:
  subject: the Fortissimo space with a shared interval
---
## Definition

Let $F$ be the [Fortissimo space of cardinality $\aleph_1$](../fortissimo-aleph-one/index.md).
Adjoin disjoint copies of the unit interval, one common interval and
one private interval for each point of $F$. An open set has open
trace on $F$ and on every interval. Whenever it contains a point
$x\in F$, it contains the common interval and the private interval
at $x$.

## Description

The space is [semiregular](semiregular.md), [well-based](well-based.md),
[locally connected](locally-connected.md) and [contractible](contractible.md).
The closed copy of $F$ prevents [compact generation](k2-space.md).
