---
name: Sequential compactness of compact sets in countably tight finite-dimensional T₁ spaces under PFA
kind: general
concerns: {properties: [countable-tightness, finite-dimensional, t1, compact, sequentially-compact]}
status: lean
axioms: [pfa, continuum-aleph-two]
lean: TopologyByExample.PfaPseudoradial.compact_subsequence_finite
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and
[$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
In a [finite-dimensional](../properties/finite-dimensional.md)
[$T_1$](../properties/t1.md) space of
[countable tightness](../properties/countable-tightness.md), every
[compact](../properties/compact.md) subset is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

If a compact subset $K$ of $X$ fails to be sequentially compact, its
inclusion $K\to X$ admits
[conditions from closed transversals](pfa-closed-transversals.md).
The [construction of a filter with many limits](pfa-pseudoradial-many-limits.md)
uses only these conditions, compactness of the domain, continuity of
the map and countable tightness of the target. It yields a proper
filter converging to a sequence of distinct points of $X$.

If $\dim X\le d$, choose $d+2$ of these limits. For each of them take the
complement of the set of the other $d+1$. These open sets cover $X$, and
the dimension bound gives an open shrinking that still covers $X$ and has
empty common intersection. Its members are neighbourhoods of the
respective limits, so all of them belong to the filter, a contradiction.
$\blacksquare$
