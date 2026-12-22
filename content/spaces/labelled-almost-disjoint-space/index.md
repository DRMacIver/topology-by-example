---
name: Space of a labelled almost-disjoint family
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Alpha.Slice.Point
  module: TopologyByExample.Spaces.PairAlphaSlice
references:
  - {source: van-douwen-1993-anti-hausdorff, locator: 'Lemmas 7.2–7.5, pp. 153–155', note: 'The countable labelling of the family.'}
forms:
  subject: the space of a labelled almost-disjoint family
---
## Definition

Choose an infinite maximal almost-disjoint family $\mathcal M$ of
infinite subsets of $\mathbb N$. Thus distinct members have finite
intersection and every infinite subset of $\mathbb N$ meets some member
infinitely. Call $S\subseteq\mathbb N$ *positive* if infinitely many
members of $\mathcal M$ meet $S$ infinitely.

Choose $\mathcal M$ together with a labelling $L:\mathcal M\to\mathbb N$
such that every positive set meets infinitely many members of each
label in infinite sets. Such a
[labelled family exists](../../theorems/countable-slicing-of-mad-family.md).
Write $\mathcal A$ and $\mathcal B$ for the families with labels $0$
and $1$ respectively.

Give $\mathbb N$ the following topology. All points except $0$ are
isolated. A set containing $0$ is open if it contains all but finitely
many points of each $S\subseteq\mathbb N$ meeting every member of
$\mathcal A$ in a finite set. This condition is preserved by finite
intersections and by passing to supersets.

## Description

This [countable](countable.md) space has
[property $\alpha_4$](alpha-4.md) and [fails $\alpha_3$](alpha-3.md).
The family $\mathcal B$ supplies both the selections for $\alpha_4$
and the sequence witnessing failure of $\alpha_3$.
