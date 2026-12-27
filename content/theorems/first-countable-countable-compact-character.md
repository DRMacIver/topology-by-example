---
name: 'Countable compact sets in first-countable spaces'
kind: general
concerns:
  properties: [first-countable, countable-type]
status: lean
lean: TopologyByExample.CountableTypeSpace.countable_of_firstCountable
---
## Statement

Every countable compact subset of a [first-countable](../properties/first-countable.md) space
has a countable neighbourhood base. In particular, a first-countable space in which all
compact sets are countable is of [countable type](../properties/countable-type.md).

## Proof

Let $K$ be countable and compact. At each $x\in K$ choose a countable local
base of open sets. Together these give a countable family. Its finite unions
that contain $K$ form a neighbourhood base at $K$. Indeed, given an open set $U$
containing $K$, choose at each $x\in K$ a basic neighbourhood contained in $U$
and take a finite subcover. For the last assertion use $K$ itself as a compact
superset of countable character. $\blacksquare$
