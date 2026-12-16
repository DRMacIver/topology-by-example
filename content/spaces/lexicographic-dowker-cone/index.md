---
name: Lexicographic Dowker cone
construction: {operator: pathless-cone, args: [rudin-dowker-space]}
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LexicographicDowkerCone
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle10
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

Let $X$ be [Rudin's Dowker space](../rudin-dowker-space/index.md), and let $K$ be the [lexicographically ordered Hilbert cube](../lexicographic-hilbert-cube/index.md), with least element $0_K = (0, 0, \dots)$ and greatest element $1_K = (1, 1, \dots)$. The **lexicographic Dowker cone** is the [uniform cone with lexicographic height](../../operators/pathless-cone.md) over $X$: its underlying set is
$$
C_K(X) = \{v\} \cup \bigl(X \times (K \setminus \{0_K\})\bigr),
$$
where $v$ is a new point called the *apex* and $X \times (K \setminus \{0_K\})$ is called the *cylinder*.

A subset $U \subseteq C_K(X)$ is open if and only if its intersection with the cylinder is open in the product topology on $X \times (K \setminus \{0_K\})$ and, whenever $v \in U$, there is $\varepsilon \in K$ with $\varepsilon > 0_K$ such that
$$
\{v\} \cup \bigl(X \times (0_K, \varepsilon)\bigr) \subseteq U.
$$
Both conditions hold for $\emptyset$ and $C_K(X)$ (using $\varepsilon = 1_K$) and are preserved by arbitrary unions and finite intersections (taking the smaller of the two bounds $\varepsilon$ at the apex), so they define a topology.

## Description

Because Rudin's Dowker space $X$ is [Hausdorff](../rudin-dowker-space/t2.md), completely regular, and totally path disconnected, the cone $C_K(X)$ is [Hausdorff](../../theorems/pathless-cone-t2.md), [completely regular](../../theorems/pathless-cone-completely-regular.md), [connected](../../theorems/pathless-cone-connected.md), and [totally path disconnected](../../theorems/pathless-cone-paths.md), yet [not biconnected](../../theorems/pathless-cone-not-biconnected.md). Because $X$ [has an isolated point](../rudin-dowker-space/has-isolated-point.md), the cone is [of second category](../../theorems/pathless-cone-isolated-point-second-category.md).

In the other direction, the cone reflects several failures of $X$: since $X$ is [not countably paracompact](../rudin-dowker-space/countably-paracompact.md), $C_K(X)$ is [not normal](../../theorems/pathless-cone-normal-reflection.md); since $X$ is not countably metacompact, $C_K(X)$ is [not countably metacompact](../../theorems/pathless-cone-countably-metacompact-reflection.md); and since $X$ is not locally connected, $C_K(X)$ is [not locally connected](../../theorems/pathless-cone-locally-connected-reflection.md). It [does not satisfy the countable chain condition](../../theorems/pathless-cone-not-countable-chain-condition.md), and so is not separable, since [separable spaces satisfy the countable chain condition](../../theorems/separable-implies-countable-chain-condition.md). Its [cardinality](results/cardinality.md) equals that of Rudin's Dowker space, and whether this equals $\mathfrak{c}$ is [independent of ZFC](cardinality-c.md).
