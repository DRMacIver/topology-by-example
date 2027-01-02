---
name: 'The partial transversal dichotomy implies $\alpha_1$ in $\omega$-bounded groups'
kind: implication
hypotheses: [admits-topological-group-structure, partial-transversal-dichotomy, omega-bounded]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.Transversal.one_of_group
lean_proof: "TopologyByExample.Alpha.Transversal.one_of_group (.inr h2) (.inr h3)"
---
## Statement

An [$\omega$-bounded](../properties/omega-bounded.md)
[topological group](../properties/admits-topological-group-structure.md) with the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

The [cube criterion for $\omega$-bounded groups](transversal-cube-omega-group.md)
identifies each of these two conditions with omission of a copy of
$2^{\mathfrak b}$. $\blacksquare$
