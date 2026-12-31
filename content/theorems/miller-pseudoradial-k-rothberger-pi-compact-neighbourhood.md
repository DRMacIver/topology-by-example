---
name: Compact neighbourhoods in countably paracompact pseudoradial spaces in the Miller model
kind: implication
hypotheses: [countable-pi-character, countably-paracompact, pseudoradial, ~empty-space-property, k-rothberger]
conclusion: ~nowhere-locally-compact
axioms: [miller-principles]
status: lean
lean: TopologyByExample.CoverGames.EventualCompactSelection.somewhere_of_pseudoradial
lean_proof: "@TopologyByExample.CoverGames.EventualCompactSelection.somewhere_of_pseudoradial X t h1 h2 h3 h4 h5 a1"
---
## Statement

Assume the [Miller principles](../axioms/miller-principles.md).
Let $X$ be a nonempty [pseudoradial](../properties/pseudoradial.md)
space which is [countably paracompact](../properties/countably-paracompact.md)
and has [countable $\pi$-character](../properties/countable-pi-character.md).
If $X$ is [$k$-Rothberger](../properties/k-rothberger.md), some point
has a [compact neighbourhood](../properties/nowhere-locally-compact.md).

## Proof

Apply [eventual compact selections](miller-k-rothberger-eventual-compact-selections.md)
and the [open set lemma](eventual-compact-selection-open-region.md)
in its pseudoradial case. This gives a nonempty open $V$ covered by
a finite part of every open cover of $X$. As in the
[$k_1$ case](miller-k1-k-rothberger-pi-compact-neighbourhood.md),
$X$ is Lindelöf and hence paracompact, so $\overline V$ is compact.
$\blacksquare$
