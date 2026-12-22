---
name: 'Stone–Čech compactification of the natural numbers with a free ultrafilter doubled'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubleUltrafilter.Space
  module: TopologyByExample.Spaces.DoubleUltrafilter
forms:
  subject: 'the space $\beta\mathbb{N}$ with a free ultrafilter doubled'
---
## Definition

Fix a free ultrafilter $p$ on the natural numbers, that is, an ultrafilter
containing every cofinite subset of $\mathbb{N}$. Take the disjoint sum of
two copies of the [Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md)
and identify corresponding points other than $p$. Give the resulting set the
quotient topology. The images of the two copies are open, each homeomorphic to
$\beta\mathbb{N}$.

## Description

Neighbourhoods of the two copies of $p$ meet at a principal ultrafilter.
Indeed, their restrictions to the respective copies give two neighbourhoods
of $p$ in $\beta\mathbb{N}$ whose intersection contains a principal ultrafilter.
Yet
[every convergent sequence is eventually equal to its limit](sequentially-discrete.md).
The two open copies of $\beta\mathbb{N}$ are [compact](compact.md), but their intersection
[is not compact](coherent.md).
