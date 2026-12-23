---
name: Category of countable blade fans
kind: transfer
operator: countable-blade-fan
clauses:
  - [~arg1.t1, ~arg1.second-category, result.second-category]
  - [~arg1.t1, ~result.second-category, arg1.second-category]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.BladeFan.secondCategory_iff
lean_proof: "⟨fun h ↦ by let := h; exact (TopologyByExample.BladeFan.secondCategory_iff (X := X) (k := some false) (by simp)).2, fun h ↦ by let := h; exact (TopologyByExample.BladeFan.secondCategory_iff (X := X) (k := some false) (by simp)).1⟩"
---
## Statement

Let $X$ be a nonempty [T₁](../properties/t1.md) space. The [countable blade fan](../operators/countable-blade-fan.md) $\Phi_{1}(X)$ is of the [second category](../properties/second-category.md) if and only if $X$ is.

## Proof

If $X$ is of the second category, then [so is its product with the nonempty locally compact Hausdorff space $C$](product-locally-compact-second-category-right.md). Conversely, [both factors of a product of the second category are of the second category](product-second-category-factors.md). Moreover, [the cone $K$ is of the second category if and only if $X\times C$ is](uniform-cone-second-category.md). We show that $\Phi_{1}(X)$ is meagre in itself if and only if $K$ is.

A closed set of $K$ is closed in $\Phi_{1}(X)$ and has the same interior there, by the third fact in the [description of the fan](../operators/countable-blade-fan.md). So a nowhere dense set of $K$ is nowhere dense in $\Phi_{1}(X)$, and if $K$ is meagre in itself, so is $\Phi_{1}(X)$.

For the converse it is enough to show that a nowhere dense set $N$ of $\Phi_{1}(X)$ is meagre in $K$. Let $O$ be a nonempty open set of $K$. It contains a set $U\setminus E$ that is disjoint from $N$, with $U\subseteq O$ open and nonempty in $K$ and $E\in\mathcal J$. So $N\cap U\subseteq E$. The union of one blade and $\{\infty\}$ is closed in $K$, because $X\times C$ is a T₁ space, and it has empty interior, because every nonempty open set of $K$ meets infinitely many blades. So $E$ is contained in a countable union of nowhere dense sets, and $N\cap U$ is meagre in $K$. The union of all open sets $U$ for which $N\cap U$ is meagre is therefore dense. By the Banach category theorem the intersection of $N$ with this union is meagre, and the rest of $N$ is nowhere dense. $\blacksquare$
