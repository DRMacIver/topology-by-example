---
name: A star-compact space of good ultrafilters
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: TopologyByExample.StarUltrafilters.nonempty}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.StarUltrafilters.nontrivial}
lean:
  type: TopologyByExample.StarUltrafilters.Example
  module: TopologyByExample.Spaces.StarUltrafilters.ExampleInvariants
forms:
  subject: the star-compact space of good ultrafilters
---
## Definition

Let $K$ be the [Fort space of size $\aleph_1$](../fort-aleph-one/index.md),
the one-point compactification of a discrete space of that size.
Take $\kappa=\aleph_1$, $\lambda=2^{2^\kappa}$, $|A|=2^\lambda$
and $J=A^\kappa\times A$. Fix a map
$$
g:A\longrightarrow K\times 2^J
$$
as in the [column construction](../../theorems/independent-columns-membership.md).
It realizes every simultaneous choice of a first coordinate and at most
$\lambda$ bits. It also records arbitrary membership tests on sets of
at most $\kappa$ rows.

The points of $X$ are the ultrafilters $q$ on $A$ that are
[good for $\kappa$](../../theorems/good-ultrafilter-countable-avoidance.md)
and contain some set of size at most $\kappa$. Give $X$ the topology
induced by $q\mapsto\lim_q g$. The limit exists and is unique by
compactness and the Hausdorff property. The results hold for every
such choice of $g$.

## Description

The space is [star-compact](star-compact.md), but the inverse images
of the isolated points of $K$ give [uncountably many disjoint nonempty
open sets](countable-chain-condition.md). A single clopen neighbourhood
can separate any point from [any countable set missing it](countable-sets-closed.md).
Together with the [clopen base](zero-dimensional.md) this makes $X$ Tychonoff.

There are two reasons for using ultrafilters. Principal ultrafilters
already give all the small projections needed to find finite stars on
small parts of $X$. Sums on disjoint supports supply the limits that
make these selections work for the whole space. The same method
[gives an open surjection onto any nonempty compact Hausdorff space](../../theorems/compact-open-image-star-compact-weak-p.md)
by varying $\kappa$ and $K$.
