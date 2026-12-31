---
name: Ultrafilter closed extension of the Fortissimo space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterFortissimo.Space ℝ
  module: TopologyByExample.Spaces.FortissimoExtensionDiscrete
forms:
  subject: the ultrafilter closed extension of the Fortissimo space
---
## Definition

Let $F$ be the [Fortissimo space](../fortissimo-uncountable/index.md)
on $\mathbb R\cup\{p\}$, whose only nonisolated point is $p$, and let
$\mathcal U$ be a free [ultrafilter](../../glossary/filter-and-ultrafilter.md)
on $\mathbb N$. Take the disjoint union of the underlying sets of $F$ and
$\mathbb N$. A nonempty set is open if its trace on $F$ is open in
$F$ and its trace on $\mathbb N$ belongs to $\mathcal U$.

This is the [ultrafilter attachment](../../operators/ultrafilter-attachment.md)
with every point of $F$ marked. The copy of $F$ is closed. Indeed,
$\mathbb N$ is open and every open $V$ of $F$ is the trace of
$V\cup\mathbb N$.

## Description

The space is [T₁](t1.md), [hyperconnected](hyperconnected.md) and
[biconnected](biconnected.md). Deleting the [countable set $\mathbb N$](has-countable-dispersion-set.md)
leaves a totally disconnected space, while [no single point](has-dispersion-point.md)
has this effect. Its [compact subsets are finite](anticompact.md), so
[it is sequentially discrete](../../theorems/anticompact-t1-implies-sequentially-discrete.md).

Playing first at the point $p$ of $F$ gives a
[winning Rothberger strategy](strategically-rothberger.md).
In the finite-choice games on [$k$-covers](results/two-covers.md) and
[$\omega$-covers](results/finite-targets.md) the second player cannot win by
using only the last two covers.

The ordinary points of $F$ form an uncountable discrete subspace, so the space
does not have [countable spread](countable-spread.md). Nor does it have
[countable tightness](countable-tightness.md). It is nevertheless
[σ-discrete](sigma-discrete.md), [subparacompact](subparacompact.md) and
[countably metacompact](countably-metacompact.md).
