---
name: $\sigma$-relative compactness from $\alpha_4$ and the $k$-Menger game
kind: implication
hypotheses: [frechet-urysohn, alpha-4, strategically-k-menger]
conclusion: sigma-relatively-compact
status: lean
lean: TopologyByExample.CoverGames.sigmaRelative_of_frechet_alphaFour
lean_proof: "@TopologyByExample.CoverGames.sigmaRelative_of_frechet_alphaFour X t h1 h2 h3"
---
## Statement

Suppose $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md),
has [property $\alpha_4$](../properties/alpha-4.md) and is
[strategically $k$-Menger](../properties/strategically-k-menger.md).
Then $X$ is [$\sigma$-relatively compact](../properties/sigma-relatively-compact.md).

## Proof

By the [game argument](relative-k-game-frechet-alpha-four.md),
each point has an open neighbourhood $V$ covered by finitely many
members of any open cover of $X$.
The space is
[strategically Menger](strategically-k-menger-implies-strategically-menger.md),
hence Menger and Lindelöf. Countably many of these neighbourhoods
therefore cover $X$. $\blacksquare$
