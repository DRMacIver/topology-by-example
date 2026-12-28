---
name: Ultrafilters with finite incidence points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterIncidence.Space
  module: TopologyByExample.Spaces.UltrafilterIncidence
forms:
  subject: the space of ultrafilters with finite incidence points
---
## Definition

Take the [Stone–Čech compactification](../stone-cech-naturals/index.md)
$\beta\mathbb N$ of the discrete natural numbers, identifying each
$n$ with its principal ultrafilter. For each nonempty finite
$F\subseteq\mathbb N$ adjoin a point $p_F$. A set $U$ is open if
its trace on $\beta\mathbb N$ is open there and
$$
p_F\in U\quad\Longrightarrow\quad F\subseteq U.
$$
Both conditions are preserved by arbitrary unions and finite
intersections.

## Description

The [dense isolated points](dense-isolated-points.md) of
$\beta\mathbb N$ allow the added points to make the space
[superconnected](superconnected.md). The space is
[compact-bounded](compact-bounded.md) but
[not sequentially pseudocompact](sequentially-pseudocompact.md).
