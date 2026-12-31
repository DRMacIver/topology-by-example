---
name: 'Under $\mathsf{MA}(\aleph_1)$, $\sigma$-compact $k_1$-Hausdorff spaces of countable spread are hereditarily Lindelöf'
kind: implication
hypotheses: [k1-hausdorff, countable-spread, sigma-compact]
conclusion: hereditarily-lindelof
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.sigma_spread
lean_proof: "(@TopologyByExample.AlphaSpread.sigma_spread X t h2 h3 (.inr h1) a1).1"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [$\sigma$-compact](../properties/sigma-compact.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space of
[countable spread](../properties/countable-spread.md)
is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Cover the space by countably many compact subspaces $K_n$.
These are Hausdorff and of countable spread, hence
[hereditarily Lindelöf](ma-aleph-one-r1-countable-spread-weakly-locally-compact-hereditarily-lindelof.md).
For any open cover of a subspace $A$, countably many members cover each
$A\cap K_n$. Their union over $n$ is a countable subcover of $A$.
$\blacksquare$
