---
name: Neighbourhoods with compact closure from $\alpha_4$ and the $k$-Menger game
kind: implication
hypotheses: [frechet-urysohn, alpha-4, strategically-k-menger, countably-paracompact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CoverGames.locallyRelative_of_frechet_alphaFour
lean_proof: "@TopologyByExample.CoverGames.locallyRelative_of_frechet_alphaFour X t h1 h2 h4 h3"
---
## Statement

Suppose $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md),
has [property $\alpha_4$](../properties/alpha-4.md) and is
[strategically $k$-Menger](../properties/strategically-k-menger.md).
If $X$ is [countably paracompact](../properties/countably-paracompact.md),
then it is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

The space is
[strategically Menger](strategically-k-menger-implies-strategically-menger.md),
hence Menger and Lindelöf. It is therefore
[paracompact](lindelof-countably-paracompact-implies-paracompact.md).
By the [game argument](relative-k-game-frechet-alpha-four.md),
each point has an open neighbourhood $V$ covered by finitely many
members of any open cover of $X$.

Given an open cover of $\overline V$, add its open complement
$X\setminus\overline V$ and take a locally finite open refinement.
Cover $V$ by finitely many open sets each meeting only finitely many
members of the refinement. Thus only finitely many members meet $V$.
They cover $\overline V$, since every open set meeting $\overline V$
meets $V$. Each refines a member of the original cover, proving
compactness of $\overline V$. $\blacksquare$
