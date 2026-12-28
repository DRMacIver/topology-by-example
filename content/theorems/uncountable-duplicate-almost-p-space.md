---
name: Duplicates with uncountable fibres are almost P-spaces
kind: transfer
operator: uncountable-duplicate
clauses:
  - [result.almost-p-space]
status: lean
lean: TopologyByExample.UncountableDuplicate.almostP
---
## Statement

Every [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
is an [almost P-space](../properties/almost-p-space.md).

## Proof

A nonempty $G_\delta$ contains a leaf or an original point $i(x)$.
In the latter case each open set in its defining intersection misses
only finitely many leaves over $x$. All but countably many leaves over
$x$ therefore lie in the intersection. In either case the set contains
an isolated point and so has nonempty interior. $\blacksquare$
