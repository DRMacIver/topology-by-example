---
name: 'The unit interval is a union of $\aleph_1$ disjoint nonempty closed sets'
abbreviation: '$[0,1]$ splits into $\aleph_1$ closed sets'
negation: '$[0,1]$ does not split into $\aleph_1$ closed sets'
consistency: 'The statement follows from CH, and it holds after adding any number of random reals to a model of CH, so it is consistent with $\aleph_2 < \mathfrak c$. Its negation holds under $\mathsf{MA}+\neg\mathrm{CH}$. Both are consistent relative to ZFC.'
lean: TopologyByExample.IntervalAlephOnePartition
references:
- source: miller-1980-disjoint-closed-sets
  locator: 'Theorems 3, 4, 5 and 6'
  note: 'consistency of the statement with the failure of CH, its truth in every random real extension of a model of CH, the equivalence for all uncountable Polish spaces, and that the statement does not follow from a covering of $2^\omega$ by $\aleph_1$ meagre sets'
- source: blass-2003-combinatorial-cardinal
  locator: §11
  note: the random real model
- source: kunen-1980-independence-proofs
  locator: Chapter II, §2 and Chapter VIII, §6
  note: 'consistency of the negation, which follows from $\mathsf{MA}+\neg\mathrm{CH}$'
---
## Statement

The axiom **$[0,1]$ splits into $\aleph_1$ closed sets** states that there is a partition of $[0, 1]$ into $\aleph_1$
nonempty closed sets.

It follows from the [continuum hypothesis](ch.md), since
[the one-point sets form such a partition](../theorems/ch-implies-interval-aleph-one-closed-partition.md). It implies that
[every uncountable cofinite space has a nonconstant path](../theorems/interval-partition-cofinite-uncountable-implies-nonconstant-path.md).
If the statement fails, then
[every T₁ space of cardinality $\aleph_1$ has only constant paths](../theorems/not-interval-aleph-one-closed-partition-t1-cardinality-aleph-one-implies-totally-path-disconnected.md).
On the other hand, [Martin’s axiom for $\sigma$-centred posets](martins-axiom-sigma-centred.md) implies that
[T₁ spaces with fewer than $\mathfrak c$ points have only constant paths](../theorems/ma-sigma-centred-t1-cardinality-less-than-c-implies-totally-path-disconnected.md).
So the statement fails under this axiom if $\mathfrak c > \aleph_1$.
