---
name: 'Allowed first coordinates along a word'
order: 15
status: lean
lean: TopologyByExample.VerticalBernstein.accept_scale
---
## Statement

Let $G$ be [admissible](../index.md). Fix $\beta\in\mathbb C$ and a list
of variable steps as in the [word description](words.md). Use either
[choice of allowed motions](interpolation.md).
For the empty list call a first coordinate acceptable if it differs
from $\beta$. For a list starting with $(f^\varepsilon,g)$, call
$s$ acceptable if for a residual set of permitted outputs $y$ of
$f^\varepsilon$ at first coordinate $s$,
$$
  (g\ne 1\ \Longrightarrow\ g(y)\ne y)
  \quad\text{and}\quad z(g(y))\text{ is acceptable for the tail}.
$$
All but countably many first coordinates are acceptable. In the
unrestricted case every coordinate is acceptable for a nonempty list.

## Proof

Induct from the end of the list. In the restricted case the permitted
output region is the fibre over $c^\varepsilon s$. Except at
[countably many fibres](exceptional.md), any nonidentity $g$ moves
a dense open set of outputs. If $g$ is vertical then $z(g(y))$ is a
fixed nonzero multiple of $s$, so only countably many $s$ are lost.
Otherwise $z\circ g$ varies on all but countably many fibres. On each
such fibre every forbidden value for the tail is avoided on a dense
open set.

In the unrestricted case the output region is all of $V$. There
$z\circ g$ is onto and the same dense open tests apply independently
of $s$. The regions are complete metric spaces, so the countably
many tests can be met in every nonempty open patch. $\blacksquare$
