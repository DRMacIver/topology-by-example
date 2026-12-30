---
name: Ultrafilter closed extension of the Fortissimo space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterFortissimo.Space ℝ
  module: TopologyByExample.Spaces.UltrafilterFortissimo
forms:
  subject: the ultrafilter closed extension of the Fortissimo space
---
## Definition

Let $F$ be the [Fortissimo space](../fortissimo-uncountable/index.md)
on $\mathbb R$ and let $\mathcal U$ be a free ultrafilter on
$\mathbb N$. Take the disjoint union of the underlying sets of $F$ and
$\mathbb N$. A nonempty set is open if its trace on $F$ is open in
$F$ and its trace on $\mathbb N$ belongs to $\mathcal U$.

This is the [ultrafilter attachment](../../operators/ultrafilter-attachment.md)
with every point of $F$ marked. The copy of $F$ is closed. Indeed,
$\mathbb N$ is open and every open $V$ of $F$ is the trace of
$V\cup\mathbb N$.

## Description

The space is [hyperconnected](hyperconnected.md) and
[biconnected](biconnected.md). Deleting the added points leaves a
totally disconnected space, while [no single point](has-dispersion-point.md)
has this effect. Its [compact subsets are finite](anticompact.md), so
[it is sequentially discrete](../../theorems/anticompact-t1-implies-sequentially-discrete.md).

The distinguished point of $F$ gives a
[winning Rothberger strategy](strategically-rothberger.md).
For finite or compact targets even [seeing the last two covers](results/two-covers.md)
does not suffice for a finite-choice win.
