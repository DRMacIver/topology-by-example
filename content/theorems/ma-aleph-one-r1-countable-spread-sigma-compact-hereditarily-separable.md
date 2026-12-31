---
name: 'Under $\mathsf{MA}(\aleph_1)$, $\sigma$-compact $R_1$ spaces of countable spread are hereditarily separable'
kind: implication
hypotheses: [r1, countable-spread, sigma-compact]
conclusion: hereditarily-separable
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.sigma_spread
lean_proof: "(@TopologyByExample.AlphaSpread.sigma_spread X t h2 h3 (.inl h1) a1).2"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [$\sigma$-compact](../properties/sigma-compact.md)
[$R_1$](../properties/r1.md) space of
[countable spread](../properties/countable-spread.md)
is [hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Write $X=\bigcup_n K_n$ with each $K_n$ compact. Each $K_n$
inherits $R_1$ and countable spread, so is
[hereditarily separable](ma-aleph-one-r1-countable-spread-weakly-locally-compact-hereditarily-lindelof.md).
For $A\subseteq X$ take a countable dense subset $D_n$ of each
$A\cap K_n$. The union of the $D_n$ is countable and dense in $A$.
$\blacksquare$
