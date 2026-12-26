---
name: Ultrafilter space with sparse columns
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterColumns.Space true
  module: TopologyByExample.Spaces.UltrafilterColumns
forms:
  subject: the ultrafilter space with sparse columns
---
## Definition

Put $B=\{0,1\}^{\mathbb N}$ and $D=\mathbb N\times B\times B^{\mathbb N}$.
Write the elements of $D$ as $(n,c,z)$, with $z=(z_i)_{i\in\mathbb N}$.
The *row* $R_n$ consists of all triples with first coordinate $n$.

For a label $a\in B$, the *column* $C_a$ consists of triples $(n,c,z)$
satisfying both conditions below.

* The first $n$ bits of $a$ and $c$ agree.
* Whenever $a(k)\ne c(k)$, there is an $i\le k$ with $z_i=a$.

In particular, if $z$ is constantly $c$, only the label $c$ is possible.

For $A\subseteq D$ write $\widehat A$ for the set of
[ultrafilters](../../glossary/filter-and-ultrafilter.md) on $D$ containing
$A$. These sets form the clopen basis of the
[ultrafilter space](../../theorems/ultrafilter-space-extremally-disconnected.md)
$\beta D$. Take the subspace
$$
X=\bigcup_{n\in\mathbb N}\widehat R_n
  \ \cup\ \bigcup_{a\in B}\widehat C_a .
$$

## Description

The sparse columns give a [meta-Lindelöf](meta-lindelof.md) space that
is [not metacompact](metacompact.md). It is
[subparacompact](subparacompact.md) but
[not countably paracompact](countably-paracompact.md).

The space is [extremally disconnected](extremally-disconnected.md),
[Hausdorff](t2.md) and [weakly Lindelöf](weakly-lindelof.md) and has a
[basis of compact open sets](compact-open-basis.md). Keeping the second
condition only for constant sequences at the centre gives the
[full columns](../ultrafilter-columns-full/index.md), for which
[the meta-Lindelöf property fails](../ultrafilter-columns-full/meta-lindelof.md).
