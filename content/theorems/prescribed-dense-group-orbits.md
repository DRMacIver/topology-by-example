---
name: 'Every countably infinite group carries $2^{\mathfrak c}$ nonhomeomorphic extremally disconnected topologies with mixing translations and prescribed dense sets'
kind: general
concerns:
  properties: [countable, homogeneous, t2, zero-dimensional, countable-pi-weight, has-isolated-point, extremally-disconnected, nodec, admits-topological-group-structure]
status: lean
lean: TopologyByExample.ShiftOrbit.Action.group_topologies
---
## Statement

Let $G$ be a countably infinite group, let $\mathcal F$ be
a countable family of infinite subsets of $G$, and let
$\mathfrak c=2^{\aleph_0}$. There are $2^{\mathfrak c}$ topologies on
$G$, which is the number of all topologies on $G$, such that the resulting
spaces are pairwise nonhomeomorphic and have the following properties.

* If $X$ and $Y$ are two of the spaces and $m,n$ are finite, every space
  that embeds in both $X^m$ and $Y^n$ is
  [discrete](../properties/discrete.md).
* Every member of $\mathcal F$ is dense.
* All left translations are homeomorphisms, and for nonempty open
  $U,V$ one has $gU\cap V\ne\varnothing$ for all but finitely
  many $g\in G$.
* The space has [no isolated points](../properties/has-isolated-point.md).
  It is [Hausdorff](../properties/t2.md),
  [zero-dimensional](../properties/zero-dimensional.md),
  [extremally disconnected](../properties/extremally-disconnected.md)
  and [nodec](../properties/nodec.md), with
  [countable π-weight](../properties/countable-pi-weight.md).
* No [topological group structure](../properties/admits-topological-group-structure.md)
  is compatible with the topology.

## Proof

Use the [shift construction](prescribing-shift-orbits.md) for the
prescribed dense sets. The [clopen lifts](shift-orbit-topology.md)
of this single orbit preserve density and mixing and give all the
separation and base properties.

An extremally disconnected Hausdorff space is
[sequentially discrete](extremally-disconnected-t2-implies-sequentially-discrete.md).
Since our spaces have no isolated points, they cannot be first
countable. On the other hand a
[topological group of countable π-character is first countable](group-countable-pi-character-implies-first-countable.md).
A countable π-base suffices for countable π-character. This excludes
every compatible group structure.

Take the lifts in a [separated sequence](ordered-shift-orbit-family.md)
of length $2^{\mathfrak c}$.
The [finite powers theorem](shift-orbit-finite-powers.md) gives the
common subspace assertion. As the spaces are not discrete, no two of
them are homeomorphic. Finally every topology is a family of
subsets of $G$, so at most $2^{\mathfrak c}$ are possible. $\blacksquare$
