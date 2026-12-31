---
name: 'Under $\mathsf{MA}(\aleph_1)$, $\sigma$-compact $R_1$ spaces of countable spread are hereditarily Lindelöf'
kind: implication
hypotheses: [r1, countable-spread, sigma-compact]
conclusion: hereditarily-lindelof
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.sigma_spread
lean_proof: "(@TopologyByExample.AlphaSpread.sigma_spread X t h2 h3 (.inl h1) a1).1"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [$\sigma$-compact](../properties/sigma-compact.md)
[$R_1$](../properties/r1.md) space of
[countable spread](../properties/countable-spread.md)
is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Write $X=\bigcup_n K_n$ with each $K_n$ compact. Each $K_n$
inherits $R_1$ and countable spread, so is
[hereditarily Lindelöf](ma-aleph-one-r1-countable-spread-weakly-locally-compact-hereditarily-lindelof.md).
For $A\subseteq X$, restrict a given open cover of $A$ to each
$A\cap K_n$ and take a countable subcover there. Combining these
countably many choices gives a countable subcover of $A$.
$\blacksquare$
