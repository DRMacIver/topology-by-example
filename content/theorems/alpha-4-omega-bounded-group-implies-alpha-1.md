---
name: '$\omega$-bounded groups with $\alpha_4$ satisfy $\alpha_1$'
kind: implication
hypotheses: [admits-topological-group-structure, alpha-4, omega-bounded]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.CompactGroup.one_of_omega
lean_proof: "@TopologyByExample.Alpha.CompactGroup.one_of_omega X t h1 h2 h3"
---
## Statement

Every [$\omega$-bounded](../properties/omega-bounded.md)
[topological group](../properties/admits-topological-group-structure.md)
satisfying [$\alpha_4$](../properties/alpha-4.md) also satisfies
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Every closed separable subspace lies in a
[compact subgroup](omega-bounded-group-compact-subgroup.md).
This subgroup [inherits $\alpha_4$](alpha-properties-hereditary.md)
and hence [has weight below $\mathfrak b$](compact-group-alpha-weight.md).
Its local bases therefore [give $\alpha_1$](character-bounding-number-alpha-one.md).
The separable subspace inherits $\alpha_1$, so the
[closed separable test](alpha-closed-separable-test.md) gives $\alpha_1$
for the group. $\blacksquare$
