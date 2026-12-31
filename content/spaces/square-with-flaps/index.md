---
name: Square with flaps
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SquareFlaps.Space
  module: TopologyByExample.Spaces.SquareFlaps
forms:
  subject: the square with flaps
---
## Definition

Let $I = [0,1]$. Put $h(0) = 0$ and $h(t) = |\sin(\pi/t)|$ for $0 < t \le 1$.
The **square with flaps** is the subspace $X = A \cup B$ of $I^3$ given by
$$
A = \{(t,y,0) : t,y \in I\}, \qquad
B = \{(t,y,ty) : t \in I,\ 0 \le y \le h(t)\}.
$$
Think of $y$ as distance down the square $A$ from its top edge
$E = \{(t,0,0) : t \in I\}$. The projection $p:X \to I$ sends $(t,y,z)$ to $t$.

Between $t = 1/(n+1)$ and $t = 1/n$, for each $n \ge 1$, the surface $B$
forms a flap attached to $A$ along $E$. The flap narrows to a point at each end.
It reaches all the way down to $y = 1$ at $t = 1/(n+1/2)$.
The flaps lie closer and closer to the square since $z \le t$.

## Description

The projection is an [open and closed continuous surjection with arc fibres](results/projection.md).
There is even a [continuous section through each point](results/sections.md).
Yet $X$ is [not locally connected](locally-connected.md) at any point of the
left edge below $E$. The space is [compact](compact.md),
[metrizable](metrizable.md) and [contractible](contractible.md).

The fibre over each point of $(0,1)$ [separates $X$](results/fibre-deletion.md).
Deleting any proper subset of any fibre leaves a
[path connected space](results/fibre-deletion.md), so $X$ has
[no cut point](has-cut-point.md).
