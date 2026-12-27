---
name: 'Real factorization in strongly Choquet P-groups'
kind: general
concerns: {properties: [strongly-choquet, p-space, discrete, admits-topological-group-structure]}
status: lean
lean: TopologyByExample.NarrowP.factor_iff
---
## Statement

A Hausdorff topological P-group which is
[strongly Choquet](../properties/strongly-choquet.md) is
[$\mathbb R$-factorizable](real-factorization-narrow.md)
if and only if it is countable and discrete.

## Proof

*From countable discreteness to factorization.* A countable
discrete group is second countable. Use its identity homomorphism
in every factorization.

*From factorization to countable discreteness.* The group is
[$\omega$-narrow](real-factorization-narrow.md). Apply the
[scatteredness criterion](strong-choquet-narrow-p-scattered.md)
to the identity map. Some singleton is open, hence all singletons
are open by translation. Countably many translates of the identity
singleton suffice to cover the group. $\blacksquare$
