---
name: 'Under $\mathsf{PFA}$ and $\mathfrak c=\aleph_2$, core-compact finite-dimensional $k$-Menger D-spaces of countable tightness are weakly locally compact'
kind: implication
hypotheses: [finite-dimensional, countable-tightness, van-douwen-d-space, k-menger, core-compact]
conclusion: weakly-locally-compact
axioms: [pfa, continuum-aleph-two]
status: lean
lean: TopologyByExample.RelativeSpread.local_compact
lean_proof: "@TopologyByExample.RelativeSpread.local_compact X t h1 h4 a1 (.inr ⟨h2, a2⟩) (.inr (.inr h3)) h5"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and
[$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
Every [finite-dimensional](../properties/finite-dimensional.md),
[core-compact](../properties/core-compact.md),
[$k$-Menger](../properties/k-menger.md)
[D-space](../properties/van-douwen-d-space.md)
of [countable tightness](../properties/countable-tightness.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

In a finite-dimensional D-space
[each point has compact closure](finite-dimensional-compact-point-closures.md).

By core-compactness each point has a neighbourhood $U$ such that
every open cover of the space has a finite subfamily covering $U$.
Enlarge $U$ to a [compact set](pfa-relative-spread-bounds.md), which
is still a neighbourhood of the point. $\blacksquare$
