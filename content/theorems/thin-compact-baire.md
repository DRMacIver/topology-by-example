---
name: 'Large nowhere dense compact sets inside sets of second category'
kind: general
concerns:
  properties: [completely-metrizable, second-countable, has-isolated-point, baire, cardinality-c]
status: lean
lean: TopologyByExample.RigidTraces.thin_compact
---
## Statement

Let $X$ be a [Polish](../properties/polish.md) space without
[isolated points](../properties/has-isolated-point.md). Every
nonmeagre subset of $X$ with the property of Baire contains a
nowhere dense compact set of cardinality $\mathfrak c$.

## Proof

Take a countable dense set $D$. Given such a set $A$, choose an
open $U$ and a dense $G_\delta$ set $G$ on which $A$ and $U$ agree.
Then $B=(U\cap G)\setminus D$ is contained in $A$ and is $G_\delta$.
It is uncountable since the discarded set is meagre and countable
subsets of $X$ are meagre.

As a $G_\delta$ subspace of a Polish space, $B$ is Polish. By the
perfect set theorem it contains a copy of Cantor space. This copy
is compact, has cardinality $\mathfrak c$ and misses the dense set
$D$, so it is nowhere dense in $X$. $\blacksquare$
