---
name: 'Borel sets in the refinement'
order: 30
status: lean
lean: TopologyByExample.RigidTraces.borel_iff
---
## Statement

A subset of $X$ is Borel exactly when its ordinary projection has
the
[property of Baire](../../../glossary/meagre-and-nowhere-dense.md).

## Proof

First, the Borel sets of $X$ are exactly its sets with the property
of Baire. One implication holds in every space. For the other, each
meagre set is $F_\sigma$ because $X$ is nodec. Thus a set differing
from an open set by a meagre set is Borel.

The [same meagre sets](meagre-sets.md) occur in both topologies and
every ordinary open set is open in $X$. It remains to show that
every refined open $U$ projects to a set with the property of Baire.
Put $F=\overline{\pi[U]}$ in the ordinary topology. Every branch in
$\operatorname{int} F$ lies in the refined closure of $U$, since
each ordinary test accepted at that branch meets
$\operatorname{int} F$ and hence $\pi[U]$. Thus
$F\setminus\pi[U]$ lies in the union of the ordinary boundary of $F$
and the projection of the refined boundary of $U$. Both sets are
nowhere dense. $\blacksquare$
