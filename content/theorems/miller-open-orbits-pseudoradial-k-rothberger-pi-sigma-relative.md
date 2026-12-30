---
name: Open orbits and relative covers in pseudoradial spaces in the Miller model
kind: implication
hypotheses: [countable-pi-character, open-orbits, pseudoradial, k-rothberger]
conclusion: sigma-relatively-compact
axioms: [miller-principles]
status: lean
lean: TopologyByExample.CoverGames.EventualCompactSelection.sigma_of_pseudoradial
lean_proof: "@TopologyByExample.CoverGames.EventualCompactSelection.sigma_of_pseudoradial X t h1 h2 h3 h4 a1"
---
## Statement

Assume the [Miller principles](../axioms/miller-principles.md).
Every [pseudoradial](../properties/pseudoradial.md)
[$k$-Rothberger](../properties/k-rothberger.md) space with
[open orbits](../properties/open-orbits.md) and
[countable $\pi$-character](../properties/countable-pi-character.md)
is [σ-relatively compact](../properties/sigma-relatively-compact.md).

## Proof

By [eventual compact selections](miller-k-rothberger-eventual-compact-selections.md)
and the [open set lemma](eventual-compact-selection-open-region.md),
each orbit contains a nonempty open set covered by a finite part
of every open cover. As in the
[$k_1$ case](miller-open-orbits-k1-k-rothberger-pi-sigma-relative.md),
the translates of these sets cover the space and Lindelöfness gives
a countable subcover. $\blacksquare$
