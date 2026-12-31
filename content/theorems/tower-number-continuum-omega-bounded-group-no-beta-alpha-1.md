---
name: 'Under $\mathfrak t=\mathfrak c$, $\omega$-bounded groups without $\beta\mathbb N$ satisfy $\alpha_1$'
kind: implication
hypotheses: [admits-topological-group-structure, omega-bounded, ~contains-beta-nat]
conclusion: alpha-1
axioms: [tower-number-continuum]
status: lean
lean: TopologyByExample.Alpha.CompactGroup.one_omega_no_beta
lean_proof: "@TopologyByExample.Alpha.CompactGroup.one_omega_no_beta X t h1 h2 h3 (TopologyByExample.Alpha.bounding_of_tower a1)"
---
## Statement

Assume [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md).
Every [$\omega$-bounded](../properties/omega-bounded.md)
[topological group](../properties/admits-topological-group-structure.md)
containing no [copy of $\beta\mathbb N$](../properties/contains-beta-nat.md)
satisfies [$\alpha_1$](../properties/alpha-1.md).

## Proof

Each closed separable subspace lies in a
[compact subgroup](omega-bounded-group-compact-subgroup.md), which
also contains no copy of $\beta\mathbb N$. That subgroup witnesses
its own pointwise countable type, so it
[has $\alpha_1$](tower-number-continuum-pointwise-countable-type-group-no-beta-alpha-1.md).
The closed separable subspace
[inherits $\alpha_1$](alpha-properties-hereditary.md). Now apply the
[closed separable test](alpha-closed-separable-test.md). $\blacksquare$
