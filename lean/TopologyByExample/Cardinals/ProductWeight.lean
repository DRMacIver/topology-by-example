/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.MetricDensity

/-!
# Weight of arbitrary products

Finite subsets of a disjoint union of bases index a basis for the
product. If the factors are nontrivial T₁ spaces, single-coordinate
changes give a discrete subspace as large as the index.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace Filter

namespace TopologyByExample.Cardinals

universe u v

variable {I : Type u} {X : I → Type v} [∀ i, TopologicalSpace (X i)]

/-- A uniform weight bound for products, allowing different universes
for the index and the factors. -/
theorem weight_pi_le {κ : Cardinal.{max u v}} (hκ : ℵ₀ ≤ κ)
    (hi : lift.{v} #I ≤ κ) (hw : ∀ i, lift.{u} (weight (X i)) ≤ κ) :
    weight (∀ i, X i) ≤ κ := by
  classical
  choose B hb hs using fun i ↦ exists_basis_mk_le_weight (X i)
  let C (p : Σ i, B i) := {f : ∀ i, X i | f p.1 ∈ p.2.val}
  let A (F : Finset (Σ i, B i)) := ⋂ p ∈ F, C p
  rw [weight_le_iff hκ]
  refine ⟨range A, ?_, mk_range_le.trans ((mk_le_of_surjective List.toFinset_surjective).trans
    ((mk_list_le_max _).trans (max_le hκ ?_)))⟩
  · refine IsTopologicalBasis.of_isOpen_of_subset ?_ (isTopologicalBasis_pi hb) ?_
    · rintro _ ⟨F, rfl⟩
      exact isOpen_biInter_finset fun p _ ↦ ((hb p.1).isOpen p.2.property).preimage
        (continuous_apply p.1)
    rintro _ ⟨U, F, hu, rfl⟩
    let g (i : F) : Σ i, B i := ⟨i.val, U i.val, hu _ i.property⟩
    refine ⟨Finset.univ.image g, ?_⟩
    ext f
    simp only [A, C, mem_iInter, Finset.mem_image, Finset.mem_univ, true_and,
      forall_exists_index, forall_apply_eq_imp_iff, Set.mem_ofPred_eq, g, Set.mem_pi]
    exact Subtype.forall
  rw [mk_sigma]
  refine (sum_le_lift_mk_mul_iSup_lift _).trans ((mul_le_mul' hi ?_).trans_eq (mul_eq_self hκ))
  exact ciSup_le' fun i ↦ (lift_le.mpr (hs i)).trans (hw i)

/-- In a product of nontrivial T₁ spaces the index cardinal is bounded
by the weight. -/
theorem lift_card_le_weight_pi [∀ i, T1Space (X i)] [∀ i, Nontrivial (X i)] :
    lift.{v} (card I) ≤ weight (∀ i, X i) := by
  classical
  let x : ∀ i, X i := fun _ ↦ Classical.arbitrary _
  choose y hy using fun i ↦ exists_ne (x i)
  let f (i : I) := Function.update x i (y i)
  obtain ⟨B, hb, hc⟩ := exists_basis_mk_le_weight (∀ i, X i)
  have h (i : I) : ∃ b : B, f i ∈ b.val ∧ ∀ j, f j ∈ b.val → j = i := by
    let U := {p : ∀ i, X i | p i ≠ x i}
    have ho : IsOpen U := isClosed_singleton.isOpen_compl.preimage (continuous_apply i)
    have hm : f i ∈ U := by simpa [U, f] using hy i
    obtain ⟨b, hu, hm, hs⟩ := hb.exists_subset_of_mem_open hm ho
    exact ⟨⟨b, hu⟩, hm, fun j hj ↦ by
      by_contra he
      exact (hs hj : f j i ≠ x i) (Function.update_of_ne (Ne.symm he) _ _)⟩
  choose b hm he using h
  have hbi : Function.Injective b := fun i j hij ↦ he j i (hij ▸ hm i)
  rw [card, lift_max, lift_aleph0]
  have hh := lift_mk_le_lift_mk_of_injective hbi
  rw [lift_umax.{u, v}, lift_id'.{u, v}] at hh
  exact max_le (aleph0_le_weight _) (hh.trans hc)

theorem lift_weight_le_pi [∀ i, Nonempty (X i)] (i : I) :
    lift.{u} (weight (X i)) ≤ weight (∀ i, X i) := by
  classical
  let x : ∀ i, X i := fun _ ↦ Classical.arbitrary _
  have he : Function.LeftInverse (Function.eval i) (Function.update x i) := fun _ ↦
    Function.update_self _ _ _
  have h := lift_weight_le_of_isInducing (he.isEmbedding (continuous_apply i)
    (continuous_const.update i continuous_id)).isInducing
  rwa [lift_umax.{v, u}, lift_id'.{v, u}] at h

/-- Weight of a product of arbitrary nontrivial T₁ spaces. -/
theorem weight_pi [∀ i, T1Space (X i)] [∀ i, Nontrivial (X i)] :
    weight (∀ i, X i) = max (lift.{v} (card I)) (⨆ i, lift.{u} (weight (X i))) := by
  refine le_antisymm (weight_pi_le ?_ ?_ ?_)
    (max_le lift_card_le_weight_pi (ciSup_le' fun i ↦ lift_weight_le_pi i))
  · exact (aleph0_le_lift.mpr (aleph0_le_card I)).trans (le_max_left _ _)
  · exact (lift_le.mpr (mk_le_card I)).trans (le_max_left _ _)
  exact fun i ↦ (le_ciSup bddAbove_of_small i).trans (le_max_right _ _)

/-- Upper bound without any separation or cardinality assumptions. -/
theorem weight_power_le (I : Type u) (Y : Type v) [TopologicalSpace Y] :
    weight (I → Y) ≤ max (lift.{v} (card I)) (lift.{u} (weight Y)) :=
  weight_pi_le ((aleph0_le_lift.mpr (aleph0_le_card I)).trans (le_max_left _ _))
    ((lift_le.mpr (mk_le_card I)).trans (le_max_left _ _)) (fun _ ↦ le_max_right _ _)

theorem weight_power (I : Type u) (Y : Type v) [TopologicalSpace Y]
    [T1Space Y] [Nontrivial Y] [Nonempty I] :
    weight (I → Y) = max (lift.{v} (card I)) (lift.{u} (weight Y)) := by
  rw [weight_pi, ciSup_const]

end TopologyByExample.Cardinals
