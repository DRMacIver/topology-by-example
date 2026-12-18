---
name: Countability axioms in quotient fans with compact labels
kind: transfer
operator: knaster-quotient
clauses:
  - [~arg1.compact, ~arg1.first-countable, result.first-countable]
  - [~result.second-countable, arg1.second-countable]
status: lean
lean: TopologyByExample.KnasterQuotient.first_compact
lean_proof: "⟨fun _ _ ↦ TopologyByExample.KnasterQuotient.first_compact, fun _ ↦ TopologyByExample.KnasterQuotient.second_labels⟩"
---
## Statement

For compact first-countable $X$, the [quotient fan](../operators/knaster-quotient.md)
over $X$ is first countable. For any $X$, second countability of the
quotient fan implies second countability of $X$.

## Proof

Away from the tip the fan is an open subspace of the product of $X$
with the Knaster–Kuratowski fan $K$. At the tip take the images of
$X\times V$ for $V$ in a countable open neighbourhood base at the
apex of $K$. These products are saturated. By compactness of $X$,
every open set containing the collapsed fibre contains one of them.

For the second assertion take a section at a fixed point of $K$ other
than its apex. This gives a copy of $X$ in the quotient fan, and second
countability passes to subspaces. $\blacksquare$
