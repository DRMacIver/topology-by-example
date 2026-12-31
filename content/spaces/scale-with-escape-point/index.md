---
name: A bounding scale with one extra point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ScaleEscape.nontrivial, lean_proof: '@Nontrivial.to_nonempty _ TopologyByExample.ScaleEscape.nontrivial'}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ScaleEscape.nontrivial}
lean:
  type: TopologyByExample.ScaleEscape.Space
  module: TopologyByExample.Spaces.ScaleWithEscapePoint
forms:
  subject: the bounding scale with one extra point
references:
- source: banakh-bokalo-tkachuk-2020-scattered-compact-sets
  locator: Theorem 4
  note: 'the space constructed from $\mathfrak b=\aleph_1$ in the proof that (4) implies (1)'
---
## Definition

Fix a [$\mathfrak b$-scale](../../theorems/bounding-scales.md)
$(f_\alpha)_{\alpha<\mathfrak b}$ in [Baire space](../baire-space/index.md).
Each $f_\alpha\colon\mathbb N\to\mathbb N$ is strictly increasing.
For $\alpha<\beta$ we have $f_\alpha(n)<f_\beta(n)$ for all sufficiently
large $n$, and no single function eventually dominates the whole family.

Take the ordinals $\alpha<\mathfrak b$ as isolated points and add a point
$p$. A set $U$ containing $p$ is open if and only if for every set $D$ of ordinals
omitted by $U$, the set
$$
\{f_\alpha:\alpha\in D\}
$$
is closed in Baire space. This condition persists when $U$ is enlarged.
It also holds for the intersection of two such open sets, since any set
of ordinals omitted by the intersection splits into two sets, each omitted
by one of the two open sets.

## Description

Adding $p$ to every inverse fibre of the scale gives a
[K-analytic presentation](k-analytic.md) with at most two points in each
value. A set containing $p$ is [compact](results/compact-sets.md) exactly
when its scale functions have a common pointwise bound. The space is [Hausdorff](t2.md) and [uncountable](countable.md), and whether it has
[only countable compact subsets](compact-sets-countable.md) depends on
the value of the [bounding number](../../axioms/bounding-number-aleph-one.md).
