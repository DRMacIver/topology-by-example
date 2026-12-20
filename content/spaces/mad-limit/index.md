---
name: One-point space of a maximal almost disjoint family
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ADFan.Space
  module: TopologyByExample.Spaces.MadLimit
forms:
  subject: the one-point space of a maximal almost disjoint family
---
## Definition

Fix an infinite maximal almost disjoint family $\mathcal A$ on $\mathbb N$.
Its members are infinite, distinct members have finite intersection, and
every infinite subset of $\mathbb N$ meets some member in an infinite set.
One obtains such a family by extending a partition of $\mathbb N$ into
infinitely many infinite sets by Zorn's lemma. The union of a chain of
almost disjoint extensions is again almost disjoint.

Take $X=\mathbb N$, with all points except $0$ isolated. A set containing
$0$ is open if its complement is covered by finitely many members of
$\mathcal A$ together with finitely many points. The union of two such
finite covers covers the complement of the intersection. For a union
containing $0$, a cover from any one term containing $0$ suffices.

## Description

This [countable](countable.md) space has both
[countable strong fan tightness](countable-strong-fan-tightness.md) and
[the Pytkeev property](pytkeev.md). Every [compact subset is finite](anticompact.md),
and the space [fails to be compactly coherent](k1-space.md).
