---
name: 'Spaces of cardinality $\aleph_1$ without nontrivial convergent sequences are anticompact'
kind: implication
hypotheses: [cardinality-aleph-one, ~has-nontrivial-convergent-sequence]
conclusion: anticompact
status: lean
lean: TopologyByExample.anticompact_of_aleph_one_of_no_sequence
---
## Statement

A space of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
without a [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [anticompact](../properties/anticompact.md).

## Proof

Let $K$ be a compact subspace. It has at most $\aleph_1$ points, so it is
either countable or of cardinality $\aleph_1$. In both cases it is
sequentially compact, since
[countable compact spaces are sequentially compact](compact-countable-implies-sequentially-compact.md)
and so are
[compact spaces of size $\aleph_1$](compact-aleph-one-sequentially-compact.md).
If $K$ were infinite, it would contain a sequence of distinct points. A
convergent subsequence would be a nontrivial convergent sequence in the
whole space, a contradiction. $\blacksquare$
