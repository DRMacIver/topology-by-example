---
name: 'From $\alpha_4$ to $\alpha_1$ at countable spread in $k_1$-Hausdorff spaces by the $k$-Menger game under $\mathsf{MA}(\aleph_1)$'
kind: implication
hypotheses: [paracompact, alpha-4, k1-hausdorff, countable-spread, strategically-k-menger]
conclusion: alpha-1
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.game
lean_proof: "@TopologyByExample.AlphaSpread.game X t h1 h2 h4 (.inr h3) a1 h5"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Let $X$ be a [paracompact](../properties/paracompact.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space of
[countable spread](../properties/countable-spread.md).
If $X$ is [strategically $k$-Menger](../properties/strategically-k-menger.md)
and has [$\alpha_4$](../properties/alpha-4.md), it has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Every compact subspace is Hausdorff and inherits countable spread,
so is [first countable](ma-aleph-one-r1-countable-spread-weakly-locally-compact-hereditarily-lindelof.md)
and hence has [$\alpha_1$](first-countable-implies-alpha-1.md).
The [compact test for the game](paracompact-alpha-4-strategic-k-menger-compact-tests.md)
gives $\alpha_1$ on $X$. $\blacksquare$
