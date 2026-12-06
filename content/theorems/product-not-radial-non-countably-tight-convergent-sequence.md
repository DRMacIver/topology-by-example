---
name: Products of a non-countably-tight space with a T₁ space having a nontrivial convergent sequence are not radial
kind: transfer
operator: product
clauses:
  - [~arg2.t1, arg1.countable-tightness, ~arg2.has-nontrivial-convergent-sequence, ~result.radial]
  - [~arg1.t1, arg2.countable-tightness, ~arg1.has-nontrivial-convergent-sequence, ~result.radial]
status: lean
lean: TopologyByExample.CompactHausdorff.product_not_radial_of_not_countablyTight_of_hasNontrivialConvergentSequence
lean_proof: "⟨fun h1 h2 h3 ↦ by_contra fun hct ↦ by let := h1; exact TopologyByExample.CompactHausdorff.product_not_radial_of_not_countablyTight_of_hasNontrivialConvergentSequence hct h2 h3, fun h1 h2 h3 ↦ by_contra fun hct ↦ by let := h1; exact TopologyByExample.CompactHausdorff.product_not_radial_of_not_countablyTight_of_hasNontrivialConvergentSequence hct h2 ((TopologyByExample.Homeomorph.radialSpace_iff (Homeomorph.prodComm X Y)).mp h3)⟩"
---
## Statement

If $X$ fails [countable tightness](../properties/countable-tightness.md) and $Y$ is [$T_1$](../properties/t1.md) and [has a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) (or symmetrically with $X$ and $Y$ exchanged), then $X \times Y$ is not [radial](../properties/radial.md).

## Proof

Choose $x \in \overline{A}$ in $X$ outside the closure of every countable subset of $A$, and let $(y_n)$ be an injective sequence in $Y$ converging to $y$. Then $(x, y) \in \overline{A \times \{y_n : n \in \mathbb{N}\}}$; any transfinite sequence in $A \times \{y_n\}$ converging to $(x, y)$ must have uncountable cofinality to force the first coordinates to converge to $x$, yet by regularity some single $y_m$ would occur cofinally often, contradicting convergence of the second coordinates to $y$. $\blacksquare$
