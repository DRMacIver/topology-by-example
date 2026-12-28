---
name: The rationals refined by a maximal codense ideal
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MaximalIdealRationals.Space
  module: TopologyByExample.Spaces.MaximalIdealRationals
forms:
  subject: the rationals refined by a maximal codense ideal
---
## Definition

Choose pairwise disjoint dense sets $D_0,D_1,\ldots$ in the ordinary
[rationals](../rationals/index.md). Such a sequence exists by the
[test for ω-resolvability](../../theorems/omega-resolvable-countable-pi-character-test.md).
The subsets of $\mathbb Q\setminus D_0$ form a codense ideal.
[Extend it](../../theorems/maximal-codense-ideals.md) to a maximal
codense ideal $\mathcal M$ and take the
[refinement by $\mathcal M$](../../glossary/maximal-codense-ideal.md).

Thus $W\subseteq\mathbb Q$ is open in the refinement if, for each
$x\in W$, there are an ordinary open neighbourhood $U$ of $x$ and
$E\in\mathcal M$ with $U\setminus E\subseteq W$.

## Description

This [countable](countable.md) [submetrizable](submetrizable.md)
space is [submaximal](submaximal.md). The sets $D_i$ for $i>0$ become
[closed and discrete](../../glossary/maximal-codense-ideal.md), but every nonempty refined open set still has
closure meeting each $D_i$. Consequently the refinement is
[not quasi-regular](quasi-regular.md) and has
[infinite covering dimension](finite-dimensional.md).
