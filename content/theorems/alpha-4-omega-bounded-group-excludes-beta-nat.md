---
name: '$\omega$-bounded groups with $\alpha_4$ exclude $\beta\mathbb N$'
kind: implication
hypotheses: [admits-topological-group-structure, alpha-4, omega-bounded]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.Alpha.CompactGroup.no_beta_omega
lean_proof: "@TopologyByExample.Alpha.CompactGroup.no_beta_omega X t h1 h2 h3"
---
## Statement

No [$\omega$-bounded](../properties/omega-bounded.md)
[topological group](../properties/admits-topological-group-structure.md)
satisfying [$\alpha_4$](../properties/alpha-4.md)
[contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

A copy of $\beta\mathbb N$ is separable since $\mathbb N$ is dense
in it. It would therefore lie in a
[compact subgroup](omega-bounded-group-compact-subgroup.md). This subgroup
[inherits $\alpha_4$](alpha-properties-hereditary.md) and so
[has weight below $\mathfrak b$](compact-group-alpha-weight.md), with
[$\mathfrak b\le\mathfrak c$](bounding-number-bounds.md). But the
remainder of $\beta\mathbb N$
[has weight at least $\mathfrak c$](power-copy-beta-nat.md), which a
subspace of that subgroup cannot have. $\blacksquare$
