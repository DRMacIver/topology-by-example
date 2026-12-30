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
Call the elements of $A$ *rows* and those of $J$ *columns*. The *bit*
of row $a$ in column $j$ is the coordinate of $g(a)$ at $j$. Every
choice of a first coordinate and of bits in at most $\lambda$ columns
occurs in some row. If $T\subseteq A$ and $\varnothing\ne B\subseteq A$
have size at most $\kappa$, the bits in some column agree on $T$ with
the characteristic function of $B$.

The points of $X$ are the ultrafilters $q$ on $A$ that are
[good for $\kappa$](../../theorems/good-ultrafilter-countable-avoidance.md)
and contain some set of size at most $\kappa$. Give $X$ the topology
induced by $q\mapsto\lim_q g$, where $\lim_q g$ is the point all of whose
neighbourhoods $W$ satisfy $g^{-1}(W)\in q$. It exists and is unique
since $K\times 2^J$ is compact and Hausdorff. The results hold for
every such choice of $g$.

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
