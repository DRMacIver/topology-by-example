---
name: Natural numbers with a boundary of doubled limits
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubledBoundary.Space required_pos_ch
  module: TopologyByExample.Spaces.DoubledBoundary
forms:
  subject: the space of natural numbers with a boundary of doubled limits
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Take the
[convergent sequence with two limits](../two-limit-sequence/index.md)
$V$ and form the product $Y=V^{\omega_1}$. We shall attach the natural
numbers to $Y$ in such a way that a compact set containing infinitely
many natural numbers must contain a non-Hausdorff part of $Y$.

View $\beta\mathbb N$ as the space of ultrafilters on $\mathbb N$.
For $B\subseteq\mathbb N$ write $\widehat B$ for the basic clopen set
of ultrafilters containing $B$, and $B^*$ for its subspace of free
ultrafilters. Given a continuous map $f:\beta\mathbb N\to Y$ and
$A\subseteq\mathbb N$, let
$$
P_A(f)=\left\{x\in Y:\text{ for some }p\in A^*,\quad
\bigcap_{B\in p}\overline{f[B^*]}=\{x\}\right\}.
$$
Choose $f$ so that $P_A(f)$ is non-Hausdorff for every infinite $A$.
[Such a map exists](results/attaching-map.md).

On the disjoint union $X=\mathbb N\sqcup Y$, declare $U$ open if
$U\cap Y$ is open in $Y$ and every free ultrafilter $p$ with
$f(p)\in U\cap Y$ contains $U\cap\mathbb N$. The filter laws give
closure under finite intersections and arbitrary unions. The natural
numbers are isolated and $Y$ is a closed subspace with its original
topology, since adjoining all of $\mathbb N$ to any open subset of $Y$
gives an open subset of $X$.

## Description

The space is [compact](compact.md), [$T_1$](t1.md) and
[sober](sober.md), hence
[well-filtered](../../theorems/sober-implies-well-filtered.md).
Continuous maps from compact Hausdorff spaces
[detect closed sets](k2-space.md), but compact Hausdorff subspaces
[do not](k3-space.md).
