---
name: Single ultrafilter space with an open point over the limit
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.MarkedUltrafilter.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.MarkedUltrafilter.nontrivial}
lean:
  type: TopologyByExample.MarkedUltrafilter.Space Unit
  module: TopologyByExample.Spaces.MarkedUltrafilterValues
forms:
  subject: the single ultrafilter space with an open point over the limit
---
## Definition

Fix a free [ultrafilter](../../glossary/filter-and-ultrafilter.md)
$\mathcal F$ on $\mathbb N$, so $\mathcal F$ contains every cofinite
set. Adjoin two points $p,r$ to $\mathbb N$. A set $U$ is open if
$$p\in U\quad\Longrightarrow\quad r\in U\text{ and }U\cap\mathbb N\in\mathcal F.$$
This condition is preserved by arbitrary unions and finite intersections
by the filter laws. In particular $r$ is isolated.

Equivalently, start with the [single ultrafilter space](../single-ultrafilter/index.md)
$\mathbb N\cup\{p\}$ and form its
[ultrafilter attachment](../../operators/ultrafilter-attachment.md)
with mark $p$ and singleton core $\{r\}$.

## Description

This is a [countable](countable.md), [almost discrete](almost-discrete.md)
[F-space](f-space.md). It is [completely normal](../../theorems/almost-discrete-implies-completely-normal.md),
hence [normal](../../theorems/completely-normal-implies-normal.md)
and therefore an [F-space in the zero-set sense](../../theorems/normal-f-space-implies-zero-set-f-space.md).
But $\mathbb N$ is a cozero set with
[no disjoint cozero set making the union dense](cozero-complemented.md).

Every compact subset is [finite](anticompact.md), and the space is
[Baire](baire.md).
