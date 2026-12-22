---
name: A homotopy unit from a focal point of a clopen subspace
kind: general
concerns:
  properties: [has-focal-point, h-space]
status: lean
lean: TopologyByExample.IsolatedUnit.of_clopen
---
## Statement

If a clopen subspace $P$ of $X$ has a
[focal point](../properties/has-focal-point.md), then $X$ admits
an [H-space structure](../properties/h-space.md).

## Proof

Let $e$ be focal in $P$. Define the product of two points in $P$
to be $e$. Otherwise take the first factor outside $P$, reading from
left to right. These rules give a continuous map on each of four
clopen pieces of $X\times X$.

Both translations by $e$ collapse $P$ to $e$ and fix its complement.
Use this map at time $0$ and the identity at every positive time.
On $P$ this gives a continuous homotopy since every neighbourhood of $e$
contains $P$. It fixes $e$ and all points outside $P$. $\blacksquare$
