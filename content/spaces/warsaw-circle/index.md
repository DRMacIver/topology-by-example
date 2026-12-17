---
name: "Warsaw circle"
aliases: []
cross_ids:
  pi-base: S000205
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.WarsawCircle"
  module: TopologyByExample.Spaces.SparseTwin005
forms:
  subject: the Warsaw circle
---
## Definition

Let
$$G = \{(x, \sin(1/x)) : 0 < x \le 1\}$$
be the graph of $\sin(1/x)$ over $(0, 1]$, and let $A$ be the arc made of the three segments
$$\{0\} \times [-2, 1], \qquad [0, 1] \times \{-2\}, \qquad \{1\} \times [-2, \sin 1].$$
The **Warsaw circle** is the subset
$$W = G \cup A$$
of the plane, with the subspace topology. The arc $A$ contains the segment
$L = \{0\} \times [-1, 1]$, so $W$ is the
[closed topologist's sine curve](../closed-topologists-sine-curve/index.md) $G \cup L$ closed
up by an arc that runs from the bottom of $L$ down to height $-2$, across to $x = 1$, and up to
the end $(1, \sin 1)$ of the graph.

## Description

The Warsaw circle is [compact](compact.md),
[completely metrizable](completely-metrizable.md) and [injectively path connected](injectively-path-connected.md) (and hence
[path connected](../../theorems/injectively-path-connected-implies-path-connected.md)),
but [not locally connected](locally-connected.md): the only points of $A$ at distance less than
$1$ from the origin lie on $L$, so $W$ and the closed sine curve have the same points there. The
[extended topologist's sine curve](../extended-topologists-sine-curve/index.md) has the same
properties; it adds a single horizontal segment to the closed sine curve instead of an arc.
