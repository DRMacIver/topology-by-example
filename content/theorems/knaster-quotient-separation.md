---
name: 'Normality and Lindelöfness of quotient fans'
kind: transfer
operator: knaster-quotient
clauses:
  - [~arg1.compact, ~arg1.t2, result.t1]
  - [~arg1.compact, ~arg1.t2, result.normal]
  - [~arg1.compact, ~arg1.t2, result.lindelof]
status: lean
lean: TopologyByExample.KnasterQuotient.separation
lean_proof: "⟨fun _ _ ↦ TopologyByExample.KnasterQuotient.separation.1, fun _ _ ↦ TopologyByExample.KnasterQuotient.separation.2.1, fun _ _ ↦ TopologyByExample.KnasterQuotient.separation.2.2⟩"
---
## Statement

For compact Hausdorff $X$, the [Knaster–Kuratowski quotient fan](../operators/knaster-quotient.md) is normal, T₁ and Lindelöf.

## Proof

The fan is second countable, so the
[product with a compact space](product-lindelof-compact-factor.md)
is Lindelöf. It is regular Hausdorff, hence normal.
The quotient inherits Lindelöfness by continuity. The quotient map
is closed, so singletons are closed. Separate the preimages of two
disjoint closed sets by disjoint open sets. The complements of the
images of their complements give disjoint open neighbourhoods downstairs. $\blacksquare$
