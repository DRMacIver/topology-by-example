/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSubsetOrder.LeafPairs.Order
public import TopologyByExample.Spaces.FiniteSubsetOrder.Upper
public import TopologyByExample.Theorems.PiBases

/-!
# Size, density, and semiregularity of the space with paired leaves

The isolated points have the size of the underlying order and determine the
principal open sets. The selectors increase the cardinality to its power set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.FiniteSubsetOrder.LeafPairs

open Node Set Cardinal TopologicalSpace
open scoped Cardinal

variable {I : Type} [LinearOrder I]

/-- The least neighbourhood of each point is regular open. -/
theorem regular_open [Uncountable I] (x : Node I) : interior (closure (Ici x)) = Ici x := by
  refine Subset.antisymm (fun y hy ↦ ?_)
    (interior_maximal subset_closure (open_above x))
  refine le_of_leaves fun p b h ↦ ?_
  have hx := interior_subset (isOpen_iff.mp isOpen_interior h hy)
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hx _ (open_leaf p b) (mem_singleton _)
  rwa [mem_singleton_iff.mp hz] at hz'

/-- These principal neighbourhoods form a regular open base. -/
theorem semiregular [Uncountable I] : SemiregularSpace (Node I) :=
  ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h)
    fun x _ hx hu ↦ ⟨Ici x, regular_open x, self_mem_Ici, fun _ h ↦ isOpen_iff.mp hu h hx⟩⟩

/-- The principal neighbourhood is already a base at each point. -/
theorem countable_pi_character : CountablePiCharacter (Node I) := CountablePiCharacter.of_first

/-- The isolated leaves meet every nonempty open set. -/
theorem dense_leaves : Dense (range (fun p : Point I × Bool ↦ leaf p.1 p.2)) := by
  apply dense_iff_inter_open.mpr
  rintro U hU ⟨x, hx⟩
  obtain ⟨p, b, h⟩ := leaf_above x
  exact ⟨leaf p b, isOpen_iff.mp hU h hx, (p, b), rfl⟩

variable [Infinite I]

omit [LinearOrder I] in
private theorem pairs_mk : #(Point I × Bool) = #I := by
  rw [mk_prod, lift_id, lift_id, show #(Point I) = #I from Upper.cardinality]
  exact mul_eq_left (aleph0_le_mk I) ((lt_aleph0_of_finite _).le.trans (aleph0_le_mk I))
    (by simp)

/-- The density equals the size of the set of indices. -/
theorem density : Cardinals.density (Node I) = #I := by
  refine le_antisymm ((Cardinals.density_le_iff (aleph0_le_mk I)).mpr
    ⟨_, dense_leaves, mk_range_le.trans_eq pairs_mk⟩) ?_
  obtain ⟨D, hD, hc⟩ := Cardinals.exists_dense_mk_le_density (Node I)
  have mem (i : I) : leaf (upper {Sum.inl i}) false ∈ D := by
    obtain ⟨y, hy, hy'⟩ := dense_iff_inter_open.mp hD _ (open_leaf (upper {Sum.inl i}) false)
      (singleton_nonempty _)
    rwa [mem_singleton_iff.mp hy] at hy'
  refine le_trans (mk_le_of_injective (f := fun i ↦ (⟨_, mem i⟩ : D)) ?_) hc
  intro a b h
  simpa [upper] using congrArg Point.set (Node.leaf.inj (congrArg Subtype.val h)).1

omit [LinearOrder I] in
/-- The selectors have the size of the entire space. -/
theorem cardinality : #(Node I) = 2 ^ #I := by
  have hω := aleph0_le_mk I
  let e : Node I ≃ Point I ⊕ (Point I × Bool ⊕ (Subsets I → Bool)) :=
    { toFun := fun
        | core p => Sum.inl p
        | leaf p b => Sum.inr (.inl (p, b))
        | pick f => Sum.inr (.inr f)
      invFun := fun
        | Sum.inl p => core p
        | Sum.inr (.inl (p, b)) => leaf p b
        | Sum.inr (.inr f) => pick f
      left_inv := by rintro (_ | ⟨_, _⟩ | _) <;> rfl
      right_inv := by rintro (_ | (⟨_, _⟩ | _)) <;> rfl }
  have hs : #(Subsets I) = #I := by
    rw [mk_finset_of_infinite, mk_sum, lift_id, add_eq_self hω]
  rw [mk_congr e, mk_sum, mk_sum, pairs_mk, show #(Point I) = #I from Upper.cardinality,
    mk_arrow, mk_bool, hs]
  simp only [lift_id, ← add_assoc, add_eq_self hω]
  exact add_eq_right (hω.trans (cantor _).le) (cantor _).le

end TopologyByExample.FiniteSubsetOrder.LeafPairs
