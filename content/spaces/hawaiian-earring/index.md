---
name: "Hawaiian earring"
aliases: [infinite earring, shrinking wedge of circles]
cross_ids:
  pi-base: S000201
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.HawaiianEarring"
  module: TopologyByExample.Spaces.SparseTwin018
forms:
  subject: the Hawaiian earring
---
## Definition

For $n \in \mathbb{N}$ let $r_n = 1/(n + 1)$ and let
$$C_n = \bigl\{(x, y) : (x - r_n)^2 + y^2 = r_n^2\bigr\}$$
be the circle in the plane with centre $(r_n, 0)$ and radius $r_n$. Every $C_n$ passes through the
origin $o = (0, 0)$. The **Hawaiian earring** is the subset
$$E = \bigcup_{n \in \mathbb{N}} C_n$$
of the plane, with the subspace topology. Expanding the square, a point $(x, y)$ lies on $C_n$ if
and only if $x^2 + y^2 = 2 r_n x$. In particular two of the circles meet only at $o$, and every
point of $C_n$ satisfies $0 \le x \le 2 r_n$.

## Description

The Hawaiian earring is a union of countably many circles with the point $o$ in common, and the
circles shrink to $o$: [every neighbourhood of $o$ contains all but finitely many of
them](results/circles-converge.md). It is [compact](compact.md), [metrizable](metrizable.md) and
[infinite](finite.md). It is [path connected](path-connected.md), since every circle passes
through $o$, and [locally injectively path connected](locally-injectively-path-connected.md). At $o$ the small injectively path connected
neighbourhoods are the parts of the earring to the left of a vertical line $x = \delta$, each a
union of whole small circles and arcs of the large ones; away from $o$, since
[inversion carries each circle onto a straight line](results/inversion.md), small neighbourhoods
are arcs of a single circle.
The origin is [the unique wild point](results/wild-point.md).
Every map homotopic to the identity [fixes it](results/fixed-origin.md).
