---
name: Asphericity from a well-ordered cover with two sides at each step
kind: general
concerns: {properties: [contractible, aspherical, locally-path-connected]}
status: lean
lean: TopologyByExample.ChartLoops.Cover.aspherical
---
## Statement

Let $X$ be [locally path connected](../properties/locally-path-connected.md)
and have the [well-ordered open cover with two sides at each step](free-groups-two-sided-overlaps.md).
Then $X$ is [aspherical](../properties/aspherical.md).

## Proof

Every chart meets the initial chart, so $X$ is path connected. Its
contractible open charts make it
[semilocally simply connected](../properties/semilocally-simply-connected.md).
Hence $X$ has a simply connected
[covering space](../glossary/fundamental-group.md) $\pi:E\to X$.
For each chart and each side, the restricted covering over that
contractible open set is a disjoint union of copies of the set.
Each such inverse image therefore has trivial homology in positive
degrees. The overlap with all earlier lifted charts is the disjoint
union of the lifts of the two sides, so it too has trivial positive
homology. For the initial chart this overlap is empty.

Apply [vanishing on a well-ordered open cover](homology-well-ordered-cover.md)
to these inverse images. This gives $H_n(E;\mathbb Z)=0$ for $n\ge 2$.
Simple connectivity gives $H_1(E;\mathbb Z)=0$ as well. Thus $E$ is
[simply connected and acyclic, hence aspherical](acyclic-simply-connected-implies-aspherical.md).
Covering maps induce isomorphisms on all higher homotopy groups,
which proves the assertion. $\blacksquare$
