---
name: The ultrafilter fan of fences
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterFenceFan.Space
  module: TopologyByExample.Spaces.UltrafilterFenceFan
forms:
  subject: the ultrafilter fan of fences
---
## Definition

In the [countable fan of fences](../countable-fence-fan/index.md),
replace each vertex by a countably infinite set of isolated points.
Keep the apex $a$ and the edges $e(m,n)$, where $m\in\mathbb N$ is
the arm and $n\in\mathbb N$ the height. Write
$$
V(m,n)=\{v(m,n,k):k\in\mathbb N\}
$$
for the isolated points replacing the vertex on arm $m$ at height $n$.

Fix a [free ultrafilter](../../glossary/filter-and-ultrafilter.md)
$p$ on $\mathbb N$. A set $U$ is open if it meets the following two
conditions.

* If $e(m,n)\in U$, then $\{k:v(m,j,k)\in U\}\in p$ for both $j=n$
  and $j=n+1$.
* If $a\in U$, then $T_N\subseteq U$ for some $N$, where $T_N$ consists
  of $a$ and all edges and isolated points of height at least $N$.

## Description

This [countable](countable.md) [scattered](scattered.md) space is
[KC](kc-space.md). It is [paracompact](paracompact.md) and
[fails strong paracompactness](strongly-paracompact.md). The shared
ultrafilter forces neighbourhoods of consecutive edges to intersect,
while a compact set can meet each $V(m,n)$ in only finitely many points.
