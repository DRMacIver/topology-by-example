---
name: Two single ultrafilter spaces with a shared open point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.MarkedUltrafilter.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.MarkedUltrafilter.nontrivial}
lean:
  type: TopologyByExample.MarkedUltrafilter.Space Bool
  module: TopologyByExample.Spaces.MarkedUltrafilterValues
forms:
  subject: the two single ultrafilter spaces with a shared open point
---
## Definition

Fix a free [ultrafilter](../../glossary/filter-and-ultrafilter.md)
$\mathcal F$ on $\mathbb N$, so $\mathcal F$ contains every cofinite
set. For $i=0,1$ put $N_i=\{i\}\times\mathbb N$. Adjoin three points
$p_0,p_1,r$ to $N_0\cup N_1$. A set $U$ is open when for each $i=0,1$,
$$p_i\in U\quad\Longrightarrow\quad
r\in U\text{ and }\{n:(i,n)\in U\}\in\mathcal F.$$
The filter laws give stability under arbitrary unions and finite
intersections. In particular $r$ is isolated.

Equivalently, take the disjoint sum of two copies $N_i\cup\{p_i\}$ of
the [single ultrafilter space](../single-ultrafilter/index.md). Form its
[ultrafilter attachment](../../operators/ultrafilter-attachment.md)
with marks $p_0,p_1$ and singleton core $\{r\}$.

## Description

This [countable](countable.md) [F-space](f-space.md) fails the
[zero-set form of the F-space property](zero-set-f-space.md).
The closures of $N_0$ and $N_1$ are disjoint, but any zero sets
containing them must both contain $r$. The space also fails
[cozero complementation](cozero-complemented.md).

The space is [Baire](baire.md) and has
[dimension at most one](dim-at-most-one.md). Every compact subset is
[finite](anticompact.md).
