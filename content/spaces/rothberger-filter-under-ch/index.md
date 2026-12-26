---
name: A Rothberger space of filter members under CH
construction: base
requires: [ch]
lean:
  type: TopologyByExample.GapFilter.OneChoice.Example required_pos_ch
  module: TopologyByExample.Spaces.PairAlphaGapFilter
forms:
  subject: the Rothberger space of filter members under CH
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Fix a
[filter $\mathcal F$ with prescribed gaps and single selections](../../theorems/gap-filter-under-ch.md).
The points are the sets $A\in\mathcal F$. For a finite $t\subseteq\mathbb N$
write
$$
[t]=\{A\in\mathcal F:t\subseteq A\}.
$$
Take as a base the sets $[t]\setminus D$ with $D\subseteq\mathcal F$
countable.

## Description

Allowing countable deletions makes the space [anticompact](anticompact.md).
It is [$\omega$-Rothberger](omega-rothberger.md) and hence
[$k$-Rothberger](../../theorems/anticompact-omega-rothberger-implies-k-rothberger.md).
The coordinate cover $\{[\{i\}]:i\in\mathbb N\}$ has
[no groupable $\omega$-subcover](omega-choose-groupable.md).

The space is [T₁](t1.md) and [uncountable](countable.md), and any two nonempty
open sets [meet](hyperconnected.md). It is
[nowhere locally compact](nowhere-locally-compact.md) and
[not a Baire space](baire.md), and it has a
[retract that is not closed](closed-retracts.md).
