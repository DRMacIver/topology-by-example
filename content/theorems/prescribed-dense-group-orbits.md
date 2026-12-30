---
name: 'Maximally many homogeneous topologies with prescribed dense sets'
kind: general
concerns:
  properties: [countable, homogeneous, t2, zero-dimensional, countable-pi-weight, has-isolated-point, extremally-disconnected, nodec, admits-topological-group-structure]
status: lean
lean: TopologyByExample.ShiftOrbit.Action.maximal_family
---
## Statement

Let $G$ be any countably infinite group and let $\mathcal F$ be
a countable family of infinite subsets of $G$. There are
$2^{\mathfrak c}$ pairwise nonhomeomorphic topologies on $G$
with all of the following properties.

* Every member of $\mathcal F$ is dense.
* All left translations are homeomorphisms. For nonempty open
  $U,V$ one has $gU\cap V\ne\varnothing$ for all but finitely
  many $g\in G$.
* The space is crowded, [Hausdorff](../properties/t2.md),
  [zero-dimensional](../properties/zero-dimensional.md),
  [extremally disconnected](../properties/extremally-disconnected.md)
  and [nodec](../properties/nodec.md), with
  [countable π-weight](../properties/countable-pi-weight.md).
* No [topological group structure](../properties/admits-topological-group-structure.md)
  is compatible with the topology.

The family can be taken so that even finite powers of distinct
members have only discrete common subspaces. Its size is best
possible.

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

Use the [well-ordered selection](ordered-shift-orbit-family.md).
The [finite powers theorem](shift-orbit-finite-powers.md) gives the
common subspace assertion, in particular ruling out homeomorphisms
between distinct members. Finally every topology is a family of
subsets of $G$, so at most $2^{\mathfrak c}$ are possible. $\blacksquare$
