---
name: Products with a compact Hausdorff countably tight factor have countable tightness
kind: transfer
operator: product
clauses:
  - [~arg1.compact, ~arg1.t2, ~arg1.countable-tightness, ~arg2.countable-tightness, result.countable-tightness]
  - [~arg2.compact, ~arg2.t2, ~arg1.countable-tightness, ~arg2.countable-tightness, result.countable-tightness]
status: lean
lean: TopologyByExample.CompactHausdorff.product_countablyTight_of_compact_t2
lean_proof: "⟨fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact TopologyByExample.CompactHausdorff.product_countablyTight_of_compact_t2, fun h1 h2 h3 h4 ↦ by let := h1; let := h2; let := h3; let := h4; exact (TopologyByExample.Homeomorph.countablyTightSpace_iff (Homeomorph.prodComm X Y)).mpr TopologyByExample.CompactHausdorff.product_countablyTight_of_compact_t2⟩"
---
## Statement

If $X$ is [compact](../properties/compact.md), [Hausdorff](../properties/t2.md), and [countably tight](../properties/countable-tightness.md) and $Y$ is countably tight, then the [product](../operators/product.md) $X \times Y$ is countably tight (and symmetrically when $Y$ is compact Hausdorff).

## Proof

Let $(x_0, y_0) \in \overline{A}$ in $X \times Y$, and let $T = \{x \in X : \exists\text{ countable } C \subseteq A,\; (x, y_0) \in \overline{C}\}$ be the set of points on the fibre $X \times \{y_0\}$ witnessed by countable subsets of $A$. Countable tightness of $X$ implies that $T$ is closed in $X$. If $x_0 \notin T$, regularity of $X$ yields a compact neighbourhood $K$ of $x_0$ disjoint from $T$. Put $A' = A \cap (K \times Y)$; then $y_0 \in \overline{\pi_2(A')}$, so countable tightness of $Y$ provides a countable $C \subseteq A'$ with $y_0 \in \overline{\pi_2(C)}$. Compactness of $K$ forces $\overline{C}$ to meet $K \times \{y_0\}$, placing a point in $K \cap T$, a contradiction. $\blacksquare$
