---
name: A product with a nonempty indiscrete second factor is countably paracompact iff the first factor is
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, ~arg1.countably-paracompact, result.countably-paracompact]
  - [~arg2.indiscrete, ~result.countably-paracompact, arg1.countably-paracompact]
conditions: [arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.countablyParacompactSpace_prod_iff_of_indiscreteTopology
lean_proof: "⟨fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_indiscreteTopology.1⟩"
---
## Statement

If $Y$ is [indiscrete](../properties/indiscrete.md) and nonempty, then $X \times Y$ is [countably paracompact](../properties/countably-paracompact.md) if and only if $X$ is.

The same holds with the two factors exchanged.

## Proof

By [the description of the open sets of such a product](product-indiscrete-factor-open-sets.md), the open sets of $X \times Y$ are the sets $U \times Y$ with $U$ open in $X$. Since $Y$ is nonempty, $U \mapsto U \times Y$ is a bijection from the open sets of $X$ onto those of $X \times Y$, and for subsets $U$, $V$ of $X$ we have $U \subseteq V$ if and only if $U \times Y \subseteq V \times Y$, and $U$ meets $V$ if and only if $U \times Y$ meets $V \times Y$. So a family $\{U_i\}$ covers $X$ if and only if $\{U_i \times Y\}$ covers $X \times Y$, and a family $\{V_j\}$ refines $\{U_i\}$ if and only if $\{V_j \times Y\}$ refines $\{U_i \times Y\}$.

We show that a family $\{V_j\}$ of subsets of $X$ is locally finite if and only if $\{V_j \times Y\}$ is locally finite in $X \times Y$. If $N$ is a neighbourhood of $x$ in $X$ meeting only finitely many $V_j$, then $N \times Y$ is a neighbourhood of every $(x, y)$ meeting only finitely many $V_j \times Y$. Conversely, let $x \in X$, choose $y \in Y$, and let $M$ be a neighbourhood of $(x, y)$ meeting only finitely many $V_j \times Y$. It contains an open set $U \times Y$ with $x \in U$, and $U$ is a neighbourhood of $x$ meeting only finitely many $V_j$.

*If $X$ is countably paracompact.* A countable open cover of $X \times Y$ is $\{U_i \times Y\}$ for a countable open cover $\{U_i\}$ of $X$. A locally finite open refinement $\{V_j\}$ of $\{U_i\}$ gives the locally finite open refinement $\{V_j \times Y\}$ of $\{U_i \times Y\}$.

*If $X \times Y$ is countably paracompact.* Let $\{U_i\}$ be a countable open cover of $X$. Then $\{U_i \times Y\}$ is a countable open cover of $X \times Y$, and it has a locally finite open refinement, whose members are $V_j \times Y$ with $V_j$ open in $X$. Then $\{V_j\}$ is a locally finite open refinement of $\{U_i\}$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$

The first direction holds for empty $Y$ as well; the second needs $Y$ nonempty, since $X \times \emptyset$ is empty, and so countably paracompact, whatever $X$ is.
