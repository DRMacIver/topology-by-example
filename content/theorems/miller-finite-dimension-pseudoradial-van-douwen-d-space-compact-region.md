---
name: 'Compact neighbourhoods in pseudoradial D-spaces in the Miller model'
kind: implication
hypotheses: [countable-pi-character, countable-tightness, finite-dimensional, pseudoradial, van-douwen-d-space, ~empty-space-property, k-rothberger]
conclusion: ~nowhere-locally-compact
axioms: [miller-principles]
status: lean
lean: TopologyByExample.CoverGames.EventualCompactSelection.somewhere_pseudo_dSpace
lean_proof: "@TopologyByExample.CoverGames.EventualCompactSelection.somewhere_pseudo_dSpace X t h1 h2 h3 h4 h5 h6 h7 a1"
---
## Statement

Assume the [Miller principles](../axioms/miller-principles.md).
Let $X$ be a nonempty [finite-dimensional](../properties/finite-dimensional.md)
[$k$-Rothberger](../properties/k-rothberger.md) space of
[countable tightness](../properties/countable-tightness.md) and
[countable $\pi$-character](../properties/countable-pi-character.md).
If $X$ is [pseudoradial](../properties/pseudoradial.md) and a [D-space](../properties/van-douwen-d-space.md),
some point has a [compact neighbourhood](../properties/nowhere-locally-compact.md).

## Proof

In a finite-dimensional D-space
[point closures are compact](finite-dimensional-compact-point-closures.md).
The Miller principles give
[eventual selections from compact covers](miller-k-rothberger-eventual-compact-selections.md).
Thus $X$ contains a
[nonempty open set with compact closure](finite-dimension-eventual-compact-region.md).
The closure is a compact neighbourhood of every point in that open set. $\blacksquare$
