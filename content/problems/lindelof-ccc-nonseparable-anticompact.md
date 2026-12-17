---
name: Regular Lindelöf nonseparable anticompact spaces with the countable chain condition
origin: here
literature_search: 'We checked measure-algebra Stone spaces, Iliadis absolutes, slalom compacta, and ZFC L-spaces, without finding a ZFC construction of a regular Lindelöf nonseparable anticompact space with the countable chain condition or a model excluding all such spaces.'
status: open
axioms: [ch]
properties: [regular, t1, lindelof, countable-chain-condition, separable, anticompact]
combinations:
  - [regular, t1, lindelof, countable-chain-condition, ~separable, anticompact]
---
## Statement

Can one construct in ZFC a [regular](../properties/regular.md) [T₁](../properties/t1.md) [Lindelöf](../properties/lindelof.md) [nonseparable](../properties/separable.md) [anticompact](../properties/anticompact.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md)?

## What is known

Under the [continuum hypothesis](../axioms/ch.md), a Sierpiński-type subspace of cardinality $\aleph_1$ inside the Stone space of the Lebesgue measure algebra meets every closed set of measure zero in a countable set, and is therefore regular, T₁, hereditarily Lindelöf, extremally disconnected, nonseparable, anticompact, and satisfies the countable chain condition.

In ZFC, dropping anticompactness allows both the [Iliadis absolute of the measure-algebra Stone space times the rationals](../spaces/iliadis-measure-rationals/index.md) and hereditarily Lindelöf examples such as [Moore’s ZFC L-space](../spaces/moore-zfc-l-space/index.md) and the [Peng–Wu group](../spaces/peng-wu-group/index.md); however, the former contains infinite compact fibres, while the latter have metrizable crowded countable subsets and hence nontrivial convergent sequences. Dropping nonseparability yields the [ultrafilter space from changes of single coordinates](../spaces/cofinal-flips/index.md), and dropping the countable chain condition allows one-point Lindelöfications of uncountable discrete spaces.

## Combinations decided

This question decides whether the following combination of properties is realised by a topological space in ZFC:

* [regular](../properties/regular.md), [T₁](../properties/t1.md), [Lindelöf](../properties/lindelof.md), [satisfying the countable chain condition](../properties/countable-chain-condition.md), [not separable](../properties/separable.md), and [anticompact](../properties/anticompact.md).
