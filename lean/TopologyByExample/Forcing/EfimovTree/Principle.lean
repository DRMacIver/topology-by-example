/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplittingCompacta.Space

/-!
# The tree splitting principle

A system `S` assigns a real to every node of the tree of countable binary sequences, and thereby a
clopen splitting of the set of all branches. The set `nb S y b` consists of the branches on the
side of `y` at the restriction of `y` to `b`, and `hood S y F` is the intersection of these sets
for `b` in the finite set `F`. The sets `hood S y F` form a base of neighbourhoods of `y`.

The system is *cohesive* if it has three properties.

* Let `z` and `w` be sequences of branches of length `ω₁` such that `z u` and `w u` have the same
  restriction to `u`, and no branch is equal to `w v` for uncountably many `v`. Then for all finite
  sets `F u` there are `v < u` such that `w v` belongs to `hood S (z u) (F u)`.
* Let `z` be a sequence of branches of length `ω₁`. Then for all finite sets `F u` of ordinals
  below a fixed countable ordinal there are `u < v` such that `z v` belongs to
  `hood S (z u) (F u)`.
* If the terms of a sequence of branches are different from `x`, then some node of `x` separates
  infinitely many terms from `x`.

The first property is needed for the later points of a sequence, and the second for the earlier
points and bounded heights. The *tree splitting principle* says that there is a cohesive system.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.EfimovTree

open OrdinalCombinatorics SplittingCompacta SplittingCompacta.System

variable {S : System}

/-- The points on the side of `y` at the restrictions of `y` to the members of `F`. -/
@[expose] def hood (S : System) (y : Branch) (F : Finset OmegaOne) : Set S.Space :=
  {z | ∀ b ∈ F, z ∈ nb S y b}

theorem mem_hood {y : Branch} {F : Finset OmegaOne} {z : S.Space} :
    z ∈ hood S y F ↔ ∀ b ∈ F, z ∈ nb S y b := Iff.rfl

theorem isClopen_hood (y : Branch) (F : Finset OmegaOne) : IsClopen (hood S y F) := by
  have h : hood S y F = ⋂ b ∈ F, nb S y b := by
    ext z
    simp only [mem_hood, mem_iInter]
  rw [h]
  exact F.finite_toSet.isClopen_biInter fun b _ ↦ isClopen_nb y b

theorem self_mem_hood (y : S.Space) (F : Finset OmegaOne) : y ∈ hood S y F := fun b _ ↦
  mem_of_mem_nhds (nb_mem_nhds y b)

theorem hood_mem_nhds (y : S.Space) (F : Finset OmegaOne) : hood S y F ∈ 𝓝 y :=
  (isClopen_hood y F).isOpen.mem_nhds (self_mem_hood y F)

theorem exists_hood_subset {y : S.Space} {U : Set S.Space} (hU : U ∈ 𝓝 y) :
    ∃ F, hood S y F ⊆ U :=
  let ⟨F, hF⟩ := exists_finset_of_mem_nhds hU
  ⟨F, fun z hz ↦ hF z hz⟩

/-- A point which has the restriction of `y` to `a` is on the side of `y` at all nodes below. -/
theorem mem_hood_of_agree {y : Branch} {z : S.Space} {a : OmegaOne} {F : Finset OmegaOne}
    (h : AgreeBelow y z a) (hF : ∀ b ∈ F, b < a) : z ∈ hood S y F :=
  fun b hb ↦ mem_nb_of_agree h (hF b hb)

/-- The splittings of the system are cohesive. -/
structure IsCohesive (S : System) : Prop where
  /-- The neighbourhood of a later point contains an earlier point. -/
  earlier : ∀ (z w : OmegaOne → Branch) (F : OmegaOne → Finset OmegaOne),
    (∀ u, AgreeBelow (z u) (w u) u) → (∀ x, ∃ b, ∀ v, b ≤ v → w v ≠ x) →
      ∃ u, ∃ v < u, w v ∈ hood S (z u) (F u)
  /-- A neighbourhood of bounded height of an earlier point contains a later point. -/
  later : ∀ (z : OmegaOne → Branch) (F : OmegaOne → Finset OmegaOne),
    (∃ d, ∀ u, ∀ a ∈ F u, a < d) → ∃ v, ∃ u < v, z v ∈ hood S (z u) (F u)
  /-- Some node separates infinitely many terms of a sequence from a point. -/
  separate : ∀ (x : Branch) (y : ℕ → Branch), (∀ n, y n ≠ x) →
    ∃ a, ∃ᶠ n in atTop, y n ∉ nb S x a

/-- **The tree splitting principle.** -/
@[expose] def TreeSplitting : Prop := ∃ S : System, IsCohesive S

end TopologyByExample.EfimovTree
