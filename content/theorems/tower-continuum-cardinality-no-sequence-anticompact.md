---
name: 'Anticompactness of small spaces without convergent injections under $\mathfrak t=\mathfrak c$'
kind: implication
hypotheses: [cardinality-less-than-2-to-c, ~has-nontrivial-convergent-sequence]
conclusion: anticompact
axioms: [tower-number-continuum]
status: lean
lean: TopologyByExample.CompactSplitting.anti
lean_proof: >-
  @TopologyByExample.CompactSplitting.anti X t (@TopologyByExample.CompactSplitting.bound_of_tower X a1 h1) h2
---
## Statement

Assume [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md).
A space $X$ with [$|X|<2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md)
and no [injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [anticompact](../properties/anticompact.md).

## Proof

We have $|X|<2^{\mathfrak c}=2^{\mathfrak t}$.
Each compact subset is [sequentially compact](compact-carrier-tree-bound.md).
If it were infinite, a sequence of distinct points in it would have a
convergent subsequence, contrary to hypothesis. $\blacksquare$
