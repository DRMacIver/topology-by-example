---
name: 'Quotient fans over σ-compact spaces'
kind: transfer
operator: knaster-quotient
clauses:
  - [~arg1.t1, result.t1]
  - [~arg1.sigma-compact, result.lindelof]
  - [~arg1.sigma-compact, ~arg1.regular, ~arg1.t2, result.normal]
status: lean
lean: TopologyByExample.KnasterQuotient.normal_sigma
lean_proof: "⟨fun _ ↦ TopologyByExample.KnasterQuotient.t1, fun _ ↦ TopologyByExample.KnasterQuotient.lindelof_sigma, fun _ _ _ ↦ TopologyByExample.KnasterQuotient.normal_sigma⟩"
---
## Statement

The [Knaster–Kuratowski quotient fan](../operators/knaster-quotient.md)
over a T₁ space is T₁. Over a σ-compact space it is Lindelöf,
and if the space is also regular Hausdorff the quotient fan is normal.

## Proof

When $X$ is T₁ the fibres of the quotient map are closed, so quotient
points are closed. If $X$ is σ-compact, write it as a countable union
of compact sets. The fan $K$ is second countable, hence Lindelöf.
The [product of each compact set with the fan](product-lindelof-compact-factor.md)
is Lindelöf. Their countable union $X\times K$ and its continuous
image are therefore Lindelöf.

When $X$ is also regular Hausdorff, $X\times K$ is regular Hausdorff
and Lindelöf, hence normal. Separate the preimages of disjoint closed
sets by disjoint open sets. Take the complements of the images of
their complements. These are open since the quotient map is closed,
and give disjoint neighbourhoods of the original closed sets. $\blacksquare$
