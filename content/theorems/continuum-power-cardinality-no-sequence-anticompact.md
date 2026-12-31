---
name: 'Anticompactness of small spaces without convergent injections under $2^{\aleph_1}>\mathfrak c$'
kind: implication
hypotheses: [cardinality-at-most-c, ~has-nontrivial-convergent-sequence]
conclusion: anticompact
axioms: [~continuum-power-aleph-one]
status: lean
lean: TopologyByExample.CompactSplitting.anti
lean_proof: >-
  @TopologyByExample.CompactSplitting.anti X t (@TopologyByExample.CompactSplitting.bound_of_gap X (TopologyByExample.CompactSplitting.gap_of_power a1) h1) h2
---
## Statement

Assume [$2^{\aleph_1}>\mathfrak c$](../axioms/continuum-power-aleph-one.md).
A space $X$ with [$|X|\le\mathfrak c$](../properties/cardinality-at-most-c.md)
and no [injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [anticompact](../properties/anticompact.md).

## Proof

We have $|X|\le\mathfrak c<2^{\aleph_1}\le 2^{\mathfrak t}$,
where $\mathfrak t$ is the
[tower number](../axioms/tower-number-aleph-one.md).
Each compact subset is [sequentially compact](compact-carrier-tree-bound.md).
If it were infinite, a sequence of distinct points in it would have a
convergent subsequence, contrary to hypothesis. $\blacksquare$
