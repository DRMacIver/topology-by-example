---
name: 'Compact neighbourhoods in pseudoradial countably metacompact spaces in the Miller model'
kind: implication
hypotheses: [countable-pi-character, countable-tightness, finite-dimensional, pseudoradial, countably-metacompact, ~empty-space-property, k-rothberger]
conclusion: ~nowhere-locally-compact
axioms: [miller-principles]
status: lean
lean: TopologyByExample.CoverGames.EventualCompactSelection.somewhere_pseudo_meta
lean_proof: "@TopologyByExample.CoverGames.EventualCompactSelection.somewhere_pseudo_meta X t h1 h2 h3 h4 h5 h6 h7 a1"
---
## Statement

Assume the [Miller principles](../axioms/miller-principles.md).
Let $X$ be a nonempty [finite-dimensional](../properties/finite-dimensional.md)
[$k$-Rothberger](../properties/k-rothberger.md) space of
[countable tightness](../properties/countable-tightness.md) and
[countable $\pi$-character](../properties/countable-pi-character.md).
If $X$ is [pseudoradial](../properties/pseudoradial.md) and [countably metacompact](../properties/countably-metacompact.md),
some point has a [compact neighbourhood](../properties/nowhere-locally-compact.md).

## Proof

The space is [$k$-Menger](k-rothberger-implies-k-menger.md), hence
[$k$-Lindelöf](k-menger-implies-k-lindelof.md) and
[Lindelöf](k-lindelof-implies-lindelof.md). Each point closure
$\overline{\{x\}}$ is therefore compact. Indeed, from a cover of
it by open sets of $X$ take a countable subcover and add the
complement of the closure. In a point-finite open refinement every
member meeting the closure contains $x$, so finitely many members
cover it.
The Miller principles give
[eventual selections from compact covers](miller-k-rothberger-eventual-compact-selections.md).
Thus $X$ contains a
[nonempty open set with compact closure](finite-dimension-eventual-compact-region.md).
The closure is a compact neighbourhood of every point in that open set. $\blacksquare$
