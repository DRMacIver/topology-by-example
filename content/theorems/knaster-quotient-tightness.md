---
name: 'Countable tightness of quotient fans'
kind: transfer
operator: knaster-quotient
clauses:
  - [~arg1.countable-tightness, result.countable-tightness]
status: lean
lean: TopologyByExample.KnasterQuotient.tight_general
lean_proof: "fun _ ↦ TopologyByExample.KnasterQuotient.tight_general"
---
## Statement

The [Knaster–Kuratowski quotient fan](../operators/knaster-quotient.md)
over a space of countable tightness has countable tightness.

## Proof

Let $q:X\times K\to Q_K(X)$ be the quotient map. For any $y\in\overline S$
choose $(x,z)$ over $y$ in the closure of $q^{-1}(S)$. This is possible
because the image of that closure is closed and contains $S$.

Choose a countable neighbourhood base $(V_n)$ of $z$ in the metric fan.
For each $n$, project $q^{-1}(S)\cap(X\times V_n)$ onto $X$.
This projection has $x$ in its closure, so some countable subset
also has $x$ in its closure. Lift that subset back into
$q^{-1}(S)\cap(X\times V_n)$, choosing one point above each member.
The union of these lifts is countable and meets every basic rectangle
about $(x,z)$. Its image under $q$ is the desired countable subset of $S$.
$\blacksquare$
