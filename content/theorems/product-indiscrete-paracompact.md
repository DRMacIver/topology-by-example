---
name: A product with a nonempty indiscrete second factor is paracompact iff the first factor is
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, ~arg1.paracompact, result.paracompact]
  - [~arg2.indiscrete, ~result.paracompact, arg1.paracompact]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.paracompactSpace_prod_iff_of_indiscreteTopology
lean_proof: "⟨fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_indiscreteTopology.1⟩"
---
## Statement

If $Y$ is [indiscrete](../properties/indiscrete.md) and nonempty, then $X \times Y$ is [paracompact](../properties/paracompact.md) if and only if $X$ is.

## Proof

By [the description of the open sets of such a product](product-indiscrete-factor-open-sets.md), the open sets of $X \times Y$ are precisely the sets $U \times Y$ with $U$ open in $X$. Because $Y$ is nonempty, $U \mapsto U \times Y$ is an order-preserving bijection from the open sets of $X$ onto those of $X \times Y$ that preserves covers, refinements, and nonempty intersections.

We show that a family $\{V_j\}$ of open subsets of $X$ is locally finite if and only if $\{V_j \times Y\}$ is locally finite in $X \times Y$. If $N$ is a neighbourhood of $x$ in $X$ meeting only finitely many $V_j$, then $N \times Y$ is a neighbourhood of every $(x, y)$ meeting only finitely many $V_j \times Y$. Conversely, let $x \in X$, choose $y \in Y$, and let $M$ be a neighbourhood of $(x, y)$ meeting only finitely many $V_j \times Y$. Then $M$ contains an open set $U \times Y$ with $x \in U$, and $U$ is a neighbourhood of $x$ meeting only finitely many $V_j$.

*If $X$ is paracompact.* Every open cover of $X \times Y$ has the form $\{U_i \times Y\}$ for an open cover $\{U_i\}$ of $X$, and a locally finite open refinement $\{V_j\}$ of $\{U_i\}$ yields the locally finite open refinement $\{V_j \times Y\}$ of $\{U_i \times Y\}$.

*If $X \times Y$ is paracompact.* Given an open cover $\{U_i\}$ of $X$, the family $\{U_i \times Y\}$ is an open cover of $X \times Y$ and admits a locally finite open refinement $\{V_j \times Y\}$; then $\{V_j\}$ is a locally finite open refinement of $\{U_i\}$. $\blacksquare$
