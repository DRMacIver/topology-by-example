---
name: Uncountable regular hereditarily Lindelöf anticompact spaces
origin: here
literature_search: 'We checked results on Luzin spaces, Sierpiński spaces, extremally disconnected hereditarily Lindelöf spaces, and ZFC L-spaces, without finding a ZFC construction of an uncountable regular Lindelöf perfectly normal anticompact space or a consistency proof ruling one out.'
status: open
axioms: [ch]
properties: [regular, t1, perfectly-normal, lindelof, anticompact, countable]
combinations:
  - [regular, t1, perfectly-normal, lindelof, anticompact, ~countable]
---
## Statement

Can one construct in ZFC an un-[countable](../properties/countable.md) [regular](../properties/regular.md) [T₁](../properties/t1.md) [Lindelöf](../properties/lindelof.md) [perfectly normal](../properties/perfectly-normal.md) [anticompact](../properties/anticompact.md) space?

## What is known

In a regular space, the conjunction of the Lindelöf property and perfect normality is equivalent to being [hereditarily Lindelöf](../theorems/lindelof-perfectly-normal-implies-hereditarily-lindelof.md) (see also the [converse](../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md)). Every uncountable subspace of a separable metrizable space contains a nontrivial convergent sequence and therefore fails to be anticompact, so any example must be nonmetrizable.

Under the [continuum hypothesis](../axioms/ch.md), a Luzin subspace of the Iliadis absolute of the Cantor set (or a Sierpiński-type subspace of the Stone space of the Lebesgue measure algebra) is dense in a compact extremally disconnected space with the countable chain condition, meets every nowhere-dense closed set in a countable set, and therefore is uncountable, regular, hereditarily Lindelöf, extremally disconnected, and anticompact (since every infinite compact subset of an extremally disconnected Hausdorff space has cardinality at least $2^{\mathfrak{c}}$, whereas the subspace has cardinality $\aleph_1$). In ZFC, known regular hereditarily Lindelöf nonmetrizable spaces such as [Moore’s ZFC L-space](../spaces/moore-zfc-l-space/index.md) and the [Peng–Wu group](../spaces/peng-wu-group/index.md) have second-countable crowded countable subsets and hence contain nontrivial convergent sequences, failing anticompactness.

## Combinations decided

This question decides whether the following combination of properties is realised by a topological space in ZFC:

* [regular](../properties/regular.md), [T₁](../properties/t1.md), [perfectly normal](../properties/perfectly-normal.md), [Lindelöf](../properties/lindelof.md), [anticompact](../properties/anticompact.md), and [not countable](../properties/countable.md).
