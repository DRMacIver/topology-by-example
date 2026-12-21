---
name: The ultrafilter space with a shared interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SharedInterval.Ultra
  module: TopologyByExample.Spaces.SharedSize
forms:
  subject: the ultrafilter space with a shared interval
---
## Definition

Start with the [Stone–Čech compactification of the discrete continuum](../stone-cech-uncountable/index.md)
$K$. Adjoin disjoint copies of the unit interval, one common interval
and one private interval for each principal ultrafilter. An open set
has open trace on $K$ and on each interval. If it meets $K$, it must
contain the common interval. If it contains a principal ultrafilter,
it must also contain its private interval.

## Description

The common interval gives [countable π-character](countable-pi-character.md)
at all original points. The private intervals ensure
[semiregularity](semiregular.md). The union of the intervals is a
[dense subset of cardinality at most $\mathfrak c$](density-at-most-c.md)
although the space has [more than $2^{\mathfrak c}$ points](cardinality-at-most-2-to-c.md).
It is [contractible](contractible.md) and [locally connected](locally-connected.md).
