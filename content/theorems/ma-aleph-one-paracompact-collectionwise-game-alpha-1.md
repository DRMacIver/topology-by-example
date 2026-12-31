---
name: 'From $\alpha_4$ to $\alpha_1$ by hereditary collectionwise normality and the $k$-Menger game under $\mathsf{MA}(\aleph_1)$'
kind: implication
hypotheses: [paracompact, alpha-4, r1, hereditarily-collectionwise-normal, strategically-k-menger]
conclusion: alpha-1
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.game_collectionwise
lean_proof: "@TopologyByExample.AlphaSpread.game_collectionwise X t h1 h2 h3 h4 a1 h5"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Let $X$ be a [paracompact](../properties/paracompact.md),
[hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md)
[$R_1$](../properties/r1.md) space.
If $X$ is [strategically $k$-Menger](../properties/strategically-k-menger.md)
and has [$\alpha_4$](../properties/alpha-4.md), it has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Every compact subspace is $\omega$-bounded and inherits $R_1$ and
hereditary collectionwise normality. Thus it has
[$\alpha_1$](ma-aleph-one-collectionwise-omega-bounded-alpha-1.md).
Apply the [compact test for the game](paracompact-alpha-4-strategic-k-menger-compact-tests.md).
$\blacksquare$
