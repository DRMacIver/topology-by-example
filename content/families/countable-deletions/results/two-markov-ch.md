---
name: 'The 2-Markov strategy under CH'
order: 13
when: [compact, second-countable, hausdorff]
axioms: [ch]
status: lean
lean: TopologyByExample.CountableDeletion.two_markov_ch
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md), countable
deletion on a compact second-countable Hausdorff space gives a
2-Markov Menger space.

## Proof

The members of a countable base containing a point determine it,
so $|X|\le\mathfrak c=\aleph_1$. Apply the
[cardinality bound for the strategy](two-markov.md). $\blacksquare$
