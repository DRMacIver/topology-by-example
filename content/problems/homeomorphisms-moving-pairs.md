---
name: Moving pairs by homeomorphisms
origin: here
status: solved-here
settled_by: 'The torus split along a linear foliation, the rational plane with cofinite lines and the space of integer pair sequences with a tail condition answer the three questions.'
literature_search: "The monograph identifies a published example for homogeneity without bihomogeneity. We checked the study examples, the monograph bibliography and the catalogue of existence questions. This was not a systematic search of the wider literature."
studies: [homeomorphism-groups]
properties: [t0, torsion-homeomorphism-group, compact-open-homeo-group, homogeneous, bihomogeneous, strongly-2-homogeneous, admits-topological-group-structure, t2, compact, connected, metrizable]
combinations:
  - [homogeneous, ~bihomogeneous, t2, compact]
  - [~torsion-homeomorphism-group, compact-open-homeo-group, strongly-2-homogeneous, ~t2, ~compact]
  - [strongly-2-homogeneous, ~admits-topological-group-structure, ~connected, metrizable]
notes: [notes/homeomorphism-groups-study/obstructions.md]
references:
  - source: kuperberg-1990-knaster
    locator: pp. 129–143
---
## Statement

Each question asks for a single space satisfying all the conditions given. Every one of them
has a positive answer.

### A homogeneous compact Hausdorff space without all interchanges

Is there a $T_0$ space that is homogeneous, is not bihomogeneous, is Hausdorff, and is
compact?

Yes. Kuperberg’s continuum is the published example. Another is
[the torus split along a linear foliation of transcendental slope](../spaces/transcendental-split-torus/index.md).
It is [compact](../spaces/transcendental-split-torus/compact.md),
[Hausdorff](../spaces/transcendental-split-torus/t2.md) and
[homogeneous](../spaces/transcendental-split-torus/homogeneous.md) but
[not bihomogeneous](../spaces/transcendental-split-torus/bihomogeneous.md). It is
[not metrizable](../spaces/transcendental-split-torus/metrizable.md).

### Infinite order and a topological homeomorphism group in a noncompact doubly transitive space

Is there a $T_0$ space that has a homeomorphism of infinite order, has a homeomorphism group
that is topological in the compact-open topology, is strongly $2$-homogeneous, is not
Hausdorff, and is noncompact?

Yes. An example is
[the rational plane with cofinite lines](../spaces/rational-plane-cofinite-lines/index.md). It is
[strongly $2$-homogeneous](../spaces/rational-plane-cofinite-lines/strongly-2-homogeneous.md),
[not Hausdorff](../spaces/rational-plane-cofinite-lines/t2.md) and
[not compact](../spaces/rational-plane-cofinite-lines/compact.md). Its homeomorphisms form
[a topological group](../spaces/rational-plane-cofinite-lines/compact-open-homeo-group.md) and
include
[one of infinite order](../spaces/rational-plane-cofinite-lines/torsion-homeomorphism-group.md).

### Disconnected metric double transitivity without a group law

Is there a $T_0$ space that is strongly $2$-homogeneous, admits no compatible topological
group structure, is disconnected, and is metrizable?

Yes. An example is
[the space of integer pair sequences with a tail condition](../spaces/integer-pair-tails/index.md).
It is [metrizable](../spaces/integer-pair-tails/metrizable.md),
[zero-dimensional](../spaces/integer-pair-tails/zero-dimensional.md) and
[strongly $2$-homogeneous](../spaces/integer-pair-tails/strongly-2-homogeneous.md), and
[no group law is compatible with its topology](../spaces/integer-pair-tails/admits-topological-group-structure.md).
