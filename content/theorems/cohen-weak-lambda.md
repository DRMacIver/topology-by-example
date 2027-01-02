---
name: 'A bound on second countable weak $\lambda$-spaces from countable traces'
kind: general
status: lean
lean: TopologyByExample.SetTheory.CohenRowTraces.Traces.weak_lambda
concerns:
  properties: [second-countable]
references:
  - source: corral-rojas-rodrigues-ronchim-2026-weak-lambda
    locator: 'Definition 1.1, p. 1, and Corollary 6.6, p. 19'
    note: 'The bound for separable metrizable weak λ-spaces in the Cohen extension, proved there via continuous injections from Luzin sets.'
---
## Statement

Assume the first clause of the [Cohen trace hypothesis](../axioms/cohen-row-traces.md).
A *weak $\lambda$-space* is a space in which any two disjoint
countable subsets $A,B$ admit a set $H$ that is both
[$F_\sigma$ and $G_\delta$](../glossary/g-delta-and-f-sigma-sets.md),
with $A\subseteq H$ and $B\cap H=\varnothing$.

Every [second countable](../properties/second-countable.md) weak
$\lambda$-space has cardinality at most $\aleph_1$.

## Proof

Otherwise take the [two countable sets](cohen-closed-pairs.md)
that no countable closed cover separates. Write the separator $H$
and its complement as countable unions of closed sets. Together
these give a countable closed cover no member of which meets both
sets, a contradiction. $\blacksquare$
