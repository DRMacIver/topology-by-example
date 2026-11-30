---
name: Irregular lattice topology
aliases: []
cross_ids:
  steen-seebach: [79]
  pi-base: S000071
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.IrregularLattice.corner⟩"}
lean:
  type: TopologyByExample.IrregularLattice
  module: TopologyByExample.Spaces.IrregularLattice
---
## Definition

The points of the space $X$ are lattice points of the plane: the *corner* $(0, 0)$, the points
$(i, 0)$ of the horizontal axis for $i \ge 1$, and the points $(i, k)$ with $i, k \ge 1$. A set
$U \subseteq X$ is open if

- whenever $(i, 0) \in U$ with $i \ge 1$, there is $M$ with $(i, k) \in U$ for all $k \ge M$;
- whenever $(0, 0) \in U$, there is $N$ with $(i, k) \in U$ for all $i, k \ge N$.

These sets form a topology: the conditions are preserved by unions, and by intersections of two
sets, taking the larger of the two values of $M$ or $N$. Every point $(i, k)$ with $i, k \ge 1$ is
isolated, since its singleton satisfies the conditions vacuously. For $i, M, N \ge 1$ the sets
$$U_{i,M} = \{(i, 0)\} \cup \{(i, k) : k \ge M\}, \qquad
V_N = \{(0, 0)\} \cup \{(i, k) : i \ge N,\ k \ge N\}$$
are open, and they form neighbourhood bases at $(i, 0)$ and at $(0, 0)$. So each point $(i, 0)$ is
the limit of the column above it, and the corner is the limit of the quadrants $V_N$, which contain
no point of the axis.

## Description

The space is countable and [second countable](second-countable.md). It is
[totally separated](totally-separated.md), so it is
[Urysohn](../../theorems/totally-separated-implies-urysohn.md) and even
[functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md), and it
is [scattered](scattered.md). But it is [not semiregular](semiregular.md): the closure of a
neighbourhood of the corner contains every point $(i, 0)$ with $i$ large together with a
neighbourhood of it, so no regular open neighbourhood of the corner lies in $V_1$. Since
[regular spaces are semiregular](../../theorems/regular-implies-semiregular.md), it is not regular.
So a countable second countable totally separated space need not be regular. It is
[not pseudocompact](pseudocompact.md): the points $(i, 1)$ form an infinite closed set of isolated
points.
