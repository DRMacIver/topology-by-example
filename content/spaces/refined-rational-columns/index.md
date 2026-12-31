---
name: Ultrafilter columns over the refined rationals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RefinedRationalColumns.Space
  module: TopologyByExample.Spaces.RefinedRationalColumns
forms:
  subject: the space of ultrafilter columns over the refined rationals
---
## Definition

Let $Y$ be the [nowhere dense refinement](../../operators/nowhere-dense-refinement.md)
of the [rationals](../rationals/index.md). It is
[countable](../../theorems/nowhere-dense-refinement-countable.md) and
[Hausdorff](../../theorems/nowhere-dense-refinement-t2.md).
Fix an injection $e\colon Y\to\mathbb N$.

Fix a [free ultrafilter](../../glossary/filter-and-ultrafilter.md)
$\mathcal F$ on $\mathbb N$. Thus $\mathcal F$ contains all cofinite
sets, omits the empty set, is closed under finite intersections and
supersets, and contains either $S$ or its complement for every
$S\subseteq\mathbb N$.

Take a column $C_i=\{i\}\times Y$ for each $i\in\mathbb R$. For every
injection $a\colon\mathbb N\to\mathbb R$ add one point $p_a$, called
an *apex*. In the resulting space $X$, each column is open with the
topology of $Y$. A neighbourhood base at $p_a$ consists of the sets
$$
 U(a,S)=\{p_a\}\cup
 \bigcup_{n\in S}\{(a(n),y):e(y)\ge n\},
 \qquad S\in\mathcal F.
$$
Each such set meets any column in the empty set or the complement of
a finite set, hence in an open set. At a fixed apex, intersecting two
basic neighbourhoods corresponds to intersecting their index sets
in $\mathcal F$. This gives a topology.

Each column $C_i$ is also closed. At any apex $p_a$, removing the at
most one index $n$ with $a(n)=i$ leaves a member of $\mathcal F$
whose basic neighbourhood misses $C_i$.

## Description

This [locally countable](locally-countable.md) space has
[countable $\pi$-character](countable-pi-character.md) and
[no isolated points](has-isolated-point.md).
Its [closed discrete layers](sigma-closed-discrete.md) give a
[σ-locally finite network](../../theorems/sigma-closed-discrete-implies-sigma-locally-finite-network.md).
Since the space is [anticompact](anticompact.md), this is a
[$k$-network](../../theorems/anticompact-sigma-locally-finite-network-implies-sigma-locally-finite-k-network.md).
Yet no [σ-locally finite $\pi$-base](sigma-locally-finite-pi-base.md)
exists. Choosing nonempty open sets in infinitely many distinct
columns forces local finiteness to fail at some apex.
