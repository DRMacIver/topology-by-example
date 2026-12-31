---
name: 'Radial $\omega$-bounded groups satisfy $\alpha_1$'
kind: implication
hypotheses: [admits-topological-group-structure, radial, omega-bounded]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.CompactGroup.one_radial
lean_proof: "@TopologyByExample.Alpha.CompactGroup.one_radial X t h1 h2 h3"
---
## Statement

Every [radial](../properties/radial.md)
[$\omega$-bounded](../properties/omega-bounded.md)
[topological group](../properties/admits-topological-group-structure.md)
satisfies [$\alpha_1$](../properties/alpha-1.md).

## Proof

Each closed separable subspace lies in a
[compact subgroup](omega-bounded-group-compact-subgroup.md).
Radiality passes to this subgroup because a transfinite sequence
witnessing closure at a point of a subspace also converges there.
The whole compact subgroup witnesses its own pointwise countable type,
so the [radial group criterion](radial-pointwise-countable-type-group-implies-first-countable.md)
makes it first countable. Its subspaces inherit first countability
and hence [satisfy $\alpha_1$](first-countable-implies-alpha-1.md).
Apply the [closed separable test](alpha-closed-separable-test.md). $\blacksquare$
