---
name: First countability and sequences in quotient fans
kind: transfer
operator: knaster-quotient
clauses:
  - [~arg1.first-countable, result.frechet-urysohn]
  - [~arg1.lindelof, ~arg1.t1, ~result.first-countable, arg1.compact]
status: lean
lean: TopologyByExample.KnasterQuotient.compact_of_first
lean_proof: "⟨fun _ ↦ TopologyByExample.KnasterQuotient.frechet_first, fun _ _ _ ↦ TopologyByExample.KnasterQuotient.compact_of_first⟩"
---
## Statement

If $X$ is first countable, its [quotient fan](../operators/knaster-quotient.md)
is Fréchet–Urysohn. If $X$ is Lindelöf and T₁, first countability
of the quotient fan implies compactness of $X$.

## Proof

Write $q:X\times K\to Q_K(X)$ for the quotient map, $p$ for the apex
of $K$ and $t$ for the common tip. Since $q$ is closed, any point in
the closure of $A$ lifts to a point in the closure of $q^{-1}(A)$.
When $X$ is first countable so is the product, and a sequence witnessing
this closure projects to the required sequence in $A$.

Suppose now that $X$ is Lindelöf, T₁ and noncompact. It contains an
infinite closed discrete set, since countable compactness together
with Lindelöfness would give compactness. Choose distinct $x_n$ in
this set. Given any proposed countable neighbourhood base $W_n$ at
$t$, choose $z_n\ne p$ with $q(x_n,z_n)\in W_n$. This is possible
because $p$ is not isolated in the connected nontrivial fan.
The pairs $(x_n,z_n)$ form a closed set, being the graph of a
continuous function on a closed discrete subspace into a Hausdorff
space. Their image is closed and misses $t$, so its complement is a
neighbourhood containing no $W_n$. $\blacksquare$
