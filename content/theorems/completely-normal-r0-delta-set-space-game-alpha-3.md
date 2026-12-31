---
name: 'From $\alpha_4$ to $\alpha_3$ by the $k$-Menger game on completely normal $R_0$ $\Delta$-spaces'
kind: implication
hypotheses: [completely-normal, r0, alpha-4, delta-set-space, strategically-k-menger]
conclusion: alpha-3
status: lean
lean: TopologyByExample.Alpha.three_of_delta_game
lean_proof: "@TopologyByExample.Alpha.three_of_delta_game X t h1 h2 h3 h4 h5"
---
## Statement

Let $X$ be a [completely normal](../properties/completely-normal.md)
[$R_0$](../properties/r0.md)
[$\Delta$-space](../properties/delta-set-space.md).
If $X$ is [strategically $k$-Menger](../properties/strategically-k-menger.md)
and has [$\alpha_4$](../properties/alpha-4.md), it has
[$\alpha_3$](../properties/alpha-3.md).

## Proof

The winning strategy makes $X$ [$k$-Menger](strategically-k-menger-implies-k-menger.md),
hence [Menger](k-menger-implies-menger.md) and
[Lindelöf](menger-implies-lindelof.md). As $X$ is
[completely regular](normal-r0-implies-completely-regular.md),
it is [paracompact](regular-lindelof-implies-paracompact.md).

By the [compact subspace test](paracompact-alpha-4-strategic-k-menger-compact-tests.md)
it suffices to prove $\alpha_3$ on each compact subspace.
Such a subspace inherits complete normality and $R_0$. It also
inherits the $\Delta$ property by restricting open expansions of
decreasing sets. The entire subspace witnesses pointwise countable
type, so [it has $\alpha_3$](completely-normal-r0-delta-set-space-pointwise-countable-type-alpha-3.md).
$\blacksquare$
