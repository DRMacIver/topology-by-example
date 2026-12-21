---
name: Induced labels on an incidence ray
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.StageInduced.nonempty}
lean:
  type: TopologyByExample.StageInduced.Space
  module: TopologyByExample.Spaces.StageInduced
forms:
  subject: the space of induced labels on an incidence ray
---
## Definition

Let $K$ be the fundamental group of the
[aspherical four-block complex](../higman-four-block-complex/index.md).
Choose a nonidentity element $t\in K$. It has
[infinite order](../higman-four-block-complex/torsion-free-fundamental-group.md).
For each left coset $i$ of $\langle t\rangle$ choose a representative $r_i$.

In the [shift group](../shift-labels/index.md) let $N$ be the kernel
of the integer coordinate and write $s$ for the generator of coordinate
one. Let $B$ be the restricted direct product of copies of $N$ indexed
by the cosets, consisting of families of finite support. For $k\in K$
write
$$
k r_i = r_{ki} t^{c(k,i)}.
$$
Let $k$ send the copy at $i$ to that at $ki$ by conjugation by
$s^{c(k,i)}$. This defines an action since uniqueness of the exponent
gives $c(hk,i)=c(h,ki)+c(k,i)$. Form $W=B\rtimes K$.

Use $W$ as the group of labels in the
[incidence ray construction](../stage-shift-labels/index.md).
Thus for an injection $d:W\to\mathbb N$ take pairs consisting of a
stage $v_n$ or $e_n$ and a nonempty partial labelling of
$\{0,\ldots,n\}$ in which every ratio $a^{-1}b$ is either $1$ or
has $d(a^{-1}b)\le n$. Give these pairs the subspace topology from
the ray and the extension order on finite labellings, and identify
simultaneous left translates of the labels.

## Description

This [countable](countable.md), [locally finite](locally-finite.md)
space is [aspherical](aspherical.md) and [acyclic](acyclic.md).
Its [fundamental group](results/fundamental-group.md) is
[finitely generated](finitely-generated-fundamental-group.md) and
[contains an involution](torsion-free-fundamental-group.md).
