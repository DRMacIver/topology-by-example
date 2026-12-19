---
name: Cone over the ultrafilters with an extra limit
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SequenceCone.Space
  module: TopologyByExample.Spaces.SequenceCone
forms:
  subject: the cone over the ultrafilters with an extra limit
---
## Definition

Let $B=\beta\mathbb N$ be the [space of ultrafilters on the natural
numbers](../stone-cech-naturals/index.md), and identify $n$ with the
principal ultrafilter at $n$. In the [uniform-height cone](../../operators/uniform-cone.md)
$K=C_u(B)$ write $s_n=(n,1)$ for the tip of the $n$th principal arm
$\{n\}\times(0,1]$.

Adjoin one point $p$ to $K$. A subset $U$ of $X=K\cup\{p\}$ is open
if $U\cap K$ is open in $K$ and, whenever $p\in U$, all but finitely
many $s_n$ belong to $U$. These conditions hold for $\emptyset$ and $X$
and are preserved by arbitrary unions and finite intersections.
Thus $K$ is an open subspace of $X$, and $s_n\to p$.

## Description

The cone $K$ and the sequence with its limit are compact Hausdorff
subspaces that [detect closed sets](k3-space.md), even though their
intersection is an infinite discrete space. Thus $X$ is
[compact](compact.md) and [fails to be coherent](coherent.md).

The added limit [forms a path component by itself](results/path-component.md).
This and [uniqueness of sequential limits](unique-sequential-limits.md)
force [every retract to be closed](closed-retracts.md). The space is also
[sober](sober.md) and [semiregular](semiregular.md).
