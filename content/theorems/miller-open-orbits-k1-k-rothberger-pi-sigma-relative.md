---
name: Open orbits and relative covers in $k_1$-spaces in the Miller model
kind: implication
hypotheses: [countable-pi-character, open-orbits, k1-space, k-rothberger]
conclusion: sigma-relatively-compact
axioms: [miller-principles]
status: lean
lean: TopologyByExample.CoverGames.EventualCompactSelection.sigma_of_kOne
lean_proof: "@TopologyByExample.CoverGames.EventualCompactSelection.sigma_of_kOne X t h1 h2 h3 h4 a1"
---
## Statement

Assume the [Miller principles](../axioms/miller-principles.md).
If a [$k_1$-space](../properties/k1-space.md) with
[open orbits](../properties/open-orbits.md) and
[countable $\pi$-character](../properties/countable-pi-character.md)
is [$k$-Rothberger](../properties/k-rothberger.md),
then it is [σ-relatively compact](../properties/sigma-relatively-compact.md).

## Proof

The [$k$-Rothberger property gives eventual selections](miller-k-rothberger-eventual-compact-selections.md).
By the [open set lemma](eventual-compact-selection-open-region.md),
the orbit of each $x$ contains a nonempty open set $V$ covered by a
finite part of every open cover of the space. A homeomorphism taking
a point of $V$ to $x$ carries $V$ to a neighbourhood of $x$ with
the same property. The space is [$k$-Menger](k-rothberger-implies-k-menger.md), hence
[$k$-Lindelöf](k-menger-implies-k-lindelof.md) and
[Lindelöf](k-lindelof-implies-lindelof.md), so countably many such
neighbourhoods suffice. $\blacksquare$
