---
name: Noetherian space with paired labels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Alpha.NoethLabels.Point
  module: TopologyByExample.Spaces.AlphaProductsNoethProfile
references:
  - {source: van-douwen-1993-anti-hausdorff, locator: 'Lemmas 7.2–7.5, pp. 153–155', note: 'The countable labelling of the family.'}
forms:
  subject: the Noetherian space with paired labels
---
## Definition

Choose an infinite maximal almost-disjoint family $\mathcal M$ of
infinite subsets of $\mathbb N$ together with a
[labelling by natural numbers](../../theorems/countable-slicing-of-mad-family.md)
as follows. Distinct members meet in finite sets, and every infinite
subset of $\mathbb N$ meets some member in an infinite set.
A set is *positive* if it meets infinitely many members of $\mathcal M$
in infinite sets. Require every positive set to meet infinitely many
members of each label in infinite sets.

In particular $\mathbb N$ is positive.
Reserve distinct members $B_n$ of label $2$, one for each $n\in\mathbb N$.
Let $\mathcal A_0$ consist of all members of label $0$ and let
$\mathcal A_1$ consist of the other unreserved members.

Take two copies of $\mathbb N$ and an extra point $\infty$, giving
$$
X=(\{0,1\}\times\mathbb N)\cup\{\infty\}.
$$
Use as a closed subbasis all singletons and all blocks
$\{i\}\times A$ with $A\in\mathcal A_i$.

## Description

This [Noetherian](noetherian.md), [hyperconnected](hyperconnected.md)
space has [$\alpha_4$](alpha-4.md) and
[fails $\alpha_3$](alpha-3.md).
The [reserved rows](../../theorems/alpha-4-incompatible-labelled-tests.md)
give a failure of $\alpha_4$ in both its
[square](../noetherian-paired-labels-square/index.md) and
[countable power](../noetherian-paired-labels-power/index.md).
