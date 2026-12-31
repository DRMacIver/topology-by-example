---
name: 'Under $\mathsf{PFA}$ and $\mathfrak c=\aleph_2$, σ-relatively compact finite-dimensional $k$-Menger countably metacompact spaces of countable tightness are σ-compact'
kind: implication
hypotheses: [finite-dimensional, countable-tightness, countably-metacompact, k-menger, sigma-relatively-compact]
conclusion: sigma-compact
axioms: [pfa, continuum-aleph-two]
status: lean
lean: TopologyByExample.RelativeSpread.sigma
lean_proof: "@TopologyByExample.RelativeSpread.sigma X t h1 h4 a1 (.inr ⟨h2, a2⟩) (.inl h3) h5"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and
[$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
Every [finite-dimensional](../properties/finite-dimensional.md),
[σ-relatively compact](../properties/sigma-relatively-compact.md),
[$k$-Menger](../properties/k-menger.md)
[countably metacompact](../properties/countably-metacompact.md) space
of [countable tightness](../properties/countable-tightness.md)
is [σ-compact](../properties/sigma-compact.md).

## Proof

The space is [Menger](k-menger-implies-menger.md), hence
[Lindelöf](menger-implies-lindelof.md). For a point $x$, take a countable
subcover from any cover of $\overline{\{x\}}$ by open sets of $X$.
Add the complement of the closure and take a point-finite open refinement.
Every member meeting the closure contains $x$. Thus finitely many
refinement members cover the closure, proving it compact.

Take a countable cover by sets $B_n$ such that every open cover has
a finite subfamily covering each fixed $B_n$. Enlarge each $B_n$ to
a [compact set](pfa-relative-spread-bounds.md). The enlarged sets
still cover the space. $\blacksquare$
