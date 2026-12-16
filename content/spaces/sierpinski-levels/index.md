---
name: Sierpiński levels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SierpinskiLevels.Space
  module: TopologyByExample.Spaces.General.Bundle28
forms:
  subject: the space of Sierpiński levels
---
## Definition

Take a point $p$ and a pair $\{c_{n,x},g_{n,x}\}$ for every
$n\in\mathbb N$ and $x\in\mathbb R$. Give each pair the
[Sierpiński topology](../sierpinski-space/index.md), with
$g_{n,x}$ isolated. For $k\in\mathbb N$ write
$$
T_k=\{p\}\cup\{g_{n,x}:n\ge k,\ x\in\mathbb R\}.
$$
A set is open if its intersection with each pair is open in that
pair and, whenever it contains $p$, it contains some $T_k$.
This defines a topology since the $T_k$ decrease with $k$ and
their intersections with the pairs are open.

## Description

A [countable union of locally finite families](sigma-locally-finite-base.md)
forms a base. The space is therefore
[meta-Lindelöf](../../theorems/sigma-locally-finite-base-implies-meta-lindelof.md).
The tails $T_k$ prevent [local countability of refinements](para-lindelof.md)
for a particular open cover.
