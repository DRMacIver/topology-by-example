---
name: The small diagonal criterion for a wedge of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~result.small-diagonal, arg1.small-diagonal]
  - [~result.small-diagonal, arg2.small-diagonal]
  - [~result.small-diagonal, arg1.t1, arg2.countable]
  - [~result.small-diagonal, arg2.t1, arg1.countable]
  - [~arg1.small-diagonal, ~arg2.small-diagonal, ~arg1.t1, ~arg2.t1, result.small-diagonal]
  - [~arg1.small-diagonal, ~arg2.small-diagonal, ~arg1.t1, ~arg1.countable, result.small-diagonal]
  - [~arg1.small-diagonal, ~arg2.small-diagonal, ~arg2.countable, ~arg2.t1, result.small-diagonal]
  - [~arg1.small-diagonal, ~arg2.small-diagonal, ~arg2.countable, ~arg1.countable, result.small-diagonal]
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.smallDiagonal_iff
lean_proof: >-
  let e := TopologyByExample.WedgeOfCopies.smallDiagonal_iff (X := X) (L := Y);
  ⟨fun h ↦ (e.mp h).1, fun h ↦ (e.mp h).2.1, fun h ↦ (e.mp h).2.2.1, fun h ↦ (e.mp h).2.2.2,
  fun h k t u ↦ e.mpr ⟨h,k,.inl t,.inl u⟩, fun h k t u ↦ e.mpr ⟨h,k,.inl t,.inr u⟩,
  fun h k t u ↦ e.mpr ⟨h,k,.inr t,.inl u⟩, fun h k t u ↦ e.mpr ⟨h,k,.inr t,.inr u⟩⟩
---
## Statement

Let $X$ have at least two points and $L$ be nonempty. The [wedge of copies](../operators/wedge-of-copies.md) $X\bowtie L$ has a [small diagonal](../properties/small-diagonal.md) if and only if both factors have small diagonals and each is [T₁](../properties/t1.md) whenever the other is uncountable.

## Proof

Each factor injects continuously into the wedge along a copy or a nonvertex fibre, and so [inherits a small diagonal](small-diagonal-injections.md) from the wedge. A pair of distinct points of $X$ with one in the closure of the other would give a pair specialising to the diagonal in each copy. These pairs are distinct since at least one point lies off the vertex. There are [only countably many such pairs](small-diagonal-specialisation.md), so $L$ would be countable. Similarly, repeat a bad pair of $L$ over each $x\ne x_0$.

Conversely, assume these conditions. Given an uncountable set of pairs off the diagonal, suppose first that the projection $\pi$ onto $X$ distinguishes the entries of uncountably many pairs. Use the [projection argument](small-diagonal-separating-maps.md), since $X$ is T₁ or all fibres of $\pi$ are countable.

Otherwise retain uncountably many pairs whose two entries have the same projection $x$. Necessarily $x\ne x_0$. Some open neighbourhood $U$ of $x_0$ misses the projections of uncountably many pairs. Indeed, if none did, there would be [only countably many distinct projections](small-diagonal-cocountable-limits.md). Each $x$ would occur only countably often, by taking $U=X\setminus\{x\}$ when $X$ is T₁ and by countability of $L$ otherwise.

The wedge map restricts to a closed embedding of $(X\setminus U)\times L$. A closed subset there is closed in the product and saturated under the identification, and its image misses $\pi^{-1}(U)$, so the complement of the image is open in the wedge. The [product criterion](small-diagonal-binary-products.md) gives a small diagonal on $X\times L$, hence on this closed copy. Apply its test to the retained pairs over $X\setminus U$. The resulting closure still misses the diagonal in the entire wedge. $\blacksquare$
