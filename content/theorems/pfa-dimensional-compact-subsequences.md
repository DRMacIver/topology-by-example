---
name: Sequential compactness of compact sets in countably tight countable-dimensional spaces under PFA
kind: general
concerns: {properties: [countable-tightness, countable-dimensional, compact, sequentially-compact]}
status: lean
axioms: [pfa, continuum-aleph-two]
lean: TopologyByExample.PfaPseudoradial.compact_subsequence_dimensional
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and
[$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
In a [countable-dimensional](../properties/countable-dimensional.md)
space of [countable tightness](../properties/countable-tightness.md),
every [compact](../properties/compact.md) subset is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

If a compact subset $K$ of $X$ fails to be sequentially compact, its
inclusion $K\to X$ admits
[conditions from closed transversals](pfa-closed-transversals.md).
Apply the [argument with a zero-dimensional piece](pfa-continuum-aleph-two-k2-countably-tight-countable-dimensional-implies-pseudoradial.md)
to these conditions.

Indeed the countable cover by zero-dimensional subspaces gives one
piece and a condition $p$ such that every stronger condition has two
distinguishable image points in that piece. A clopen subset of the
piece separates those points. The recursion and large-set argument
therefore contradict countable tightness of $X$. These steps use only
compactness of $K$, continuity of the inclusion, and the four rules
for the conditions. $\blacksquare$
