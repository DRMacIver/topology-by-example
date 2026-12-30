---
name: Compact neighbourhoods in countably paracompact $k_1$-spaces in the Miller model
kind: implication
hypotheses: [countable-pi-character, countably-paracompact, k1-space, ~empty-space-property, k-rothberger]
conclusion: ~nowhere-locally-compact
axioms: [miller-principles]
status: lean
lean: TopologyByExample.CoverGames.EventualCompactSelection.somewhere_of_kOne
lean_proof: "@TopologyByExample.CoverGames.EventualCompactSelection.somewhere_of_kOne X t h1 h2 h3 h4 h5 a1"
---
## Statement

Assume the [Miller principles](../axioms/miller-principles.md).
Let $X$ be a nonempty [countably paracompact](../properties/countably-paracompact.md)
[$k_1$-space](../properties/k1-space.md) with
[countable $\pi$-character](../properties/countable-pi-character.md).
If $X$ is [$k$-Rothberger](../properties/k-rothberger.md), some point
has a [compact neighbourhood](../properties/nowhere-locally-compact.md).

## Proof

The [$k$-Rothberger property gives eventual selections](miller-k-rothberger-eventual-compact-selections.md).
Thus [some nonempty open set](eventual-compact-selection-open-region.md)
$V$ is covered by a finite part of every open cover of $X$.

Taking the finite unions from any open cover without a finite subcover
gives a $k$-cover. Apply the $k$-Rothberger property to the constant
sequence of these covers to get a countable subcover of the original
cover. Hence $X$ is Lindelöf and therefore
[paracompact](lindelof-countably-paracompact-implies-paracompact.md).
The [compactness criterion for closed sets](paracompact-compact-finite-closures.md)
makes $\overline V$ compact. $\blacksquare$
