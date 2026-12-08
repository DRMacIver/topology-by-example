---
name: Products of non-metrizable separable compacta with infinite countable compacta are not linearly orderable
kind: transfer
operator: product
clauses:
  - [~arg1.compact, ~arg1.t2, ~arg1.separable, arg1.metrizable, ~arg2.compact, ~arg2.t2, ~arg2.countable, arg2.finite, ~result.linearly-orderable]
  - [~arg1.compact, ~arg1.t2, ~arg1.countable, arg1.finite, ~arg2.compact, ~arg2.t2, ~arg2.separable, arg2.metrizable, ~result.linearly-orderable]
status: lean
lean: TopologyByExample.CompactHausdorff.product_not_linearlyOrderable_left
lean_proof: "⟨fun h1 _ h3 h4 h5 h6 hlo ↦ Classical.byContradiction fun h ↦ @TopologyByExample.CompactHausdorff.product_not_linearlyOrderable_left _ _ _ _ h1 h3 (fun hm ↦ h (Or.inl hm)) h4 h5 h6 (fun hf ↦ h (Or.inr hf)) hlo, fun h1 h2 h3 h4 _ h6 hlo ↦ Classical.byContradiction fun h ↦ @TopologyByExample.CompactHausdorff.product_not_linearlyOrderable_right _ _ _ _ h1 h2 h3 (fun hf ↦ h (Or.inl hf)) h4 h6 (fun hm ↦ h (Or.inr hm)) hlo⟩"
references:
  - source: encyclopedia-general-topology
    locator: Linearly ordered topological spaces
---
## Statement

If $X$ is a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [separable](../properties/separable.md) non-[metrizable](../properties/metrizable.md) space and $Y$ is an infinite [countable](../properties/countable.md) compact Hausdorff space, then neither $X \times Y$ nor $Y \times X$ is [linearly orderable](../properties/linearly-orderable.md).

## Proof

Suppose for contradiction that $X \times Y$ admits a linear order generating its topology. Because $X \times Y$ is compact and separable, it has only countably many jumps; in particular, if a separable compact linearly ordered space has only countably many jumps then it is second countable and hence metrizable. Since $X$ is a compact Hausdorff non-metrizable separable space, its inherited order topology has uncountably many adjacent jump pairs $(a, b)$. On the other hand, the infinite countable compact Hausdorff space $Y$ contains a non-isolated point $y_\infty$ which is the limit of a sequence of pairwise distinct isolated points $(y_n)_{n \in \mathbb{N}}$. In a compact linearly ordered space, each clopen set is a finite union of order-convex clopen intervals, so each clopen fibre $X \times \{y_n\}$ can separate only finitely many jump pairs of $X \times Y$. Passing to the limit fibre $X \times \{y_\infty\}$ produces uncountably many pairwise disjoint nonempty open intervals in $X \times Y$, contradicting separability. The symmetric statement for $Y \times X$ follows by swapping coordinates. $\blacksquare$
