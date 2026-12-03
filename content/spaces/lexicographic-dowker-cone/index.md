---
name: Lexicographic Dowker cone
construction: {operator: pathless-cone, args: [rudin-dowker-space]}
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LexicographicDowkerCone
  module: TopologyByExample.Spaces.LexicographicDowkerCone
forms:
  subject: the lexicographic Dowker cone
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 17, §3.2(i), p. 772
    note: Rudin's Dowker space used in the construction
  - source: handbook-set-theoretic-topology
    locator: Chapter 18, Corollary 4.3, p. 802
    note: normal-product obstruction
---
## Definition

Let $X$ be [Rudin’s Dowker space](../rudin-dowker-space/index.md), and let
$K$ be the [lexicographically ordered Hilbert cube](../lexicographic-hilbert-cube/index.md).
Write $0_K$ and $1_K$ for the constant zero and constant one sequences.
The lexicographic Dowker cone is
$$C_K(X)=\{v\}\cup\bigl(X\times(K\setminus\{0_K\})\bigr),$$
where $v$ is a new point, called the apex.
A subset $U$ is open if its intersection with the cylinder is open in the
product topology and, whenever $v\in U$, there is an $\varepsilon>0_K$ such that
$\{v\}\cup\bigl(X\times(0_K,\varepsilon)\bigr)\subseteq U$.
These conditions are preserved by arbitrary unions and finite intersections;
for an intersection at the apex, take the smaller of the two bounds.

## Description

The cone is [completely regular](../../theorems/pathless-cone-completely-regular.md),
[Hausdorff](../../theorems/pathless-cone-t2.md) and
[connected](../../theorems/pathless-cone-connected.md).
[Every path is constant](../../theorems/pathless-cone-paths.md).
Its closed positive-height slabs prevent
[normality](../../theorems/pathless-cone-normal-reflection.md), while its closed
copy of $X$ prevents [countable metacompactness](../../theorems/pathless-cone-countably-metacompact-reflection.md).
The open cylinder prevents [local connectedness](../../theorems/pathless-cone-locally-connected-reflection.md).
[Rudin’s space has an isolated point](../rudin-dowker-space/has-isolated-point.md), so the cone is
[of second category](../../theorems/pathless-cone-isolated-point-second-category.md).
It does not satisfy the [countable chain condition](../../theorems/pathless-cone-not-countable-chain-condition.md),
and so, by the [theorem that separable spaces satisfy it](../../theorems/separable-implies-countable-chain-condition.md), it is not separable.
Its [cardinality](results/cardinality.md) is that of Rudin’s space, and whether this is $\mathfrak c$ is [independent](cardinality-c.md).
