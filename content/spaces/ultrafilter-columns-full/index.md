---
name: Ultrafilter space with full columns
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterColumns.Space false
  module: TopologyByExample.Spaces.UltrafilterColumns
forms:
  subject: the ultrafilter space with full columns
---
## Definition

Let $B=\{0,1\}^{\mathbb N}$ and $D=\mathbb N\times B\times B^{\mathbb N}$.
Write a point of $D$ as $(n,c,z)$, where $z=(z_i)_{i\in\mathbb N}$.
For each $n$, the *row* $R_n$ consists of the points with first coordinate $n$.

For $a\in B$ the *column* $C_a$ consists of those $(n,c,z)$ for which
$a$ and $c$ agree on the first $n$ bits, with one exception. If $z$ is
constantly $c$, only $a=c$ is allowed. Thus the point
$(n,a,(a,a,\ldots))$ is in $C_a$ alone among the columns.

For $A\subseteq D$, write $\widehat A$ for the set of
[ultrafilters](../../glossary/filter-and-ultrafilter.md) on $D$ containing $A$.
These sets form the clopen basis of the
[ultrafilter space](../../theorems/ultrafilter-space-extremally-disconnected.md)
$\beta D$. Take the subspace
$$
X=\bigcup_{n\in\mathbb N}\widehat R_n
  \ \cup\ \bigcup_{a\in B}\widehat C_a .
$$

## Description

This [extremally disconnected](extremally-disconnected.md)
[Hausdorff](t2.md) space has a
[basis of compact open sets](compact-open-basis.md).
The rows give a [weakly Lindelöf](weakly-lindelof.md) space.
It is [subparacompact](subparacompact.md), but
[not countably paracompact](countably-paracompact.md).
Every open refinement of the cover by rows and columns
[has uncountable order at some point](meta-lindelof.md).
With [sparse columns](../ultrafilter-columns-sparse/index.md) this cover admits
a [point-countable open refinement](../ultrafilter-columns-sparse/meta-lindelof.md).
