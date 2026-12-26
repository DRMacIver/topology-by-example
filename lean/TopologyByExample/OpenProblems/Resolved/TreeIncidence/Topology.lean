/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.LargeCuts

/-!
# Hereditary paracompactness from two incidence principles and cardinal arithmetic

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.CompactHausdorff

open Set Topology Order Cardinal

local notation "I" => OrdinalCombinatorics.OmegaOne
local notation "J" => RudinDowker.Index 1

open Forcing.TreeSplit
open scoped Function

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X] [FirstCountableTopology X] {Y : Set X}

private theorem large_stages (hc : FiniteIncidence) (hp : ClubSeparation)
    (hy : IsOpen Y) (hsize : #Y ≤ #J) :
    ∃ U : J → Set X, (∀ a, Partitioned Y (U a)) ∧
      (∀ a, before U a ⊆ U a) ∧ ⋃ a, U a = Y := by
  classical
  obtain ⟨e⟩ := (le_def _ _).mp hsize
  let K := Function.extend e (fun x ↦ ({x.val} : Set X)) (fun _ ↦ ∅)
  have hk (a : J) : IsLindelof (K a) ∧ K a ⊆ Y := by
    by_cases ha : ∃ x, e x = a
    · obtain ⟨x, rfl⟩ := ha
      rw [show K (e x) = _ from e.injective.extend_apply _ _ _]
      exact ⟨isLindelof_singleton, singleton_subset_iff.mpr x.property⟩
    rw [show K a = _ from Function.extend_apply' _ _ _ ha]
    exact ⟨isLindelof_empty, empty_subset _⟩
  let R (a : J) (V D : Set X) := V ⊆ D ∧ K a ⊆ D
  have step (a : J) (v : Iio a → Set X) (hv : ∀ b, Partitioned Y (v b)) :
      ∃ D, Partitioned Y D ∧ R a (⋃ b, v b) D := by
    choose Q hq hs _ he using fun b ↦ (hv b).2
    have hsize' : #(Iio a × I) ≤ #I := by
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' (small_initial a) le_rfl).trans_eq
        (mul_eq_self (by rw [RudinDowker.cardinal_index 0]; simp))
    obtain ⟨f⟩ := (le_def _ _).mp hsize'
    let V := Function.extend f (fun p ↦ Q p.1 p.2) (fun _ ↦ ∅)
    have hV (i) : IsLindelof (V i) ∧ V i ⊆ Y := by
      by_cases hi : ∃ p, f p = i
      · obtain ⟨p, rfl⟩ := hi
        rw [show V (f p) = _ from f.injective.extend_apply _ _ _]
        exact ⟨(hs _ _).isLindelof, (hq _ _).sub⟩
      rw [show V i = _ from Function.extend_apply' _ _ _ hi]
      exact ⟨isLindelof_empty, empty_subset _⟩
    obtain ⟨Z, hz, hcov⟩ := enlarge_small hc hp hy
      (fun i ↦ (hV i).1.union (hk a).1) (fun i ↦ union_subset (hV i).2 (hk a).2)
    refine ⟨Z, hz, iUnion_subset fun b ↦ ?_, fun _ h ↦
      hcov (mem_iUnion.mpr ⟨Classical.arbitrary I, .inr h⟩)⟩
    rw [← he b]
    refine iUnion_subset fun i x h ↦ hcov (mem_iUnion.mpr ⟨f (b, i), .inl ?_⟩)
    exact show x ∈ V (f (b, i)) by rwa [show V (f (b, i)) = _ from f.injective.extend_apply _ _ _]
  obtain ⟨U, hu⟩ := choose_stages (Partitioned Y) R step
  refine ⟨U, fun a ↦ (hu a).1, fun a ↦ (hu a).2.1,
    le_antisymm (iUnion_subset fun a ↦ (hu a).1.1.sub) fun x hx ↦ ?_⟩
  let y : Y := ⟨x, hx⟩
  refine mem_iUnion.mpr ⟨e y, (hu _).2.2 ?_⟩
  rw [show K (e y) = _ from e.injective.extend_apply _ _ _]
  exact rfl

omit [CompactSpace X] [CompletelyNormalSpace X] [FirstCountableTopology X] [T2Space X] in
private theorem para_patches [RegularSpace X] {D : J → Set X} {Q : J → I → Set X}
    (hd : ∀ a, Patch Y (D a)) (hdis : Pairwise (Disjoint on D)) (he : ⋃ a, D a = Y)
    (hq : ∀ a i, Patch Y (Q a i)) (hs : ∀ a i, IsSigmaCompact (Q a i))
    (hp : ∀ a, Pairwise (Disjoint on Q a)) (hc : ∀ a, D a ⊆ ⋃ i, Q a i) :
    ParacompactSpace Y := by
  let V (p : J × I) := D p.1 ∩ Q p.1 p.2
  let P (p : J × I) := (Subtype.val : Y → X) ⁻¹' V p
  have hv (p) : Patch Y (V p) := (hd _).inter (hq _ _)
  refine paracompactSpace_of_clopen_lindelof_partition (P := P) ?_ ?_ ?_ ?_
  · intro p
    refine ⟨IsInducing.subtypeVal.isClosed_iff.mpr
      ⟨closure (V p), isClosed_closure, ?_⟩, (hv p).isOpen.preimage continuous_subtypeVal⟩
    exact le_antisymm (fun x h ↦ (hv p).closed ⟨x.property, h⟩)
      (preimage_mono subset_closure)
  · rintro ⟨a, i⟩ ⟨b, j⟩ hne
    apply Disjoint.preimage
    by_cases hab : a = b
    · subst b
      exact (hp a (show i ≠ j from fun h ↦ hne (by rw [h]))).mono
        inter_subset_right inter_subset_right
    exact (hdis hab).mono inter_subset_left inter_subset_left
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨a, ha⟩ := mem_iUnion.mp (show x.val ∈ ⋃ a, D a from he.symm ▸ x.property)
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc a ha)
    exact mem_iUnion.mpr ⟨(a, i), ha, hi⟩
  · intro p
    apply IsInducing.subtypeVal.isLindelof_iff.mpr
    unfold P
    rw [Subtype.image_preimage_val, inter_eq_right.mpr (hv p).sub]
    exact ((hv p).sigma (hs _ _) (hq _ _).sub inter_subset_right).isLindelof

/-- In a first countable completely normal compact Hausdorff space of size
at most ℵ₂, the incidence principles and diamond arithmetic suffice for
hereditary paracompactness. -/
theorem hpar_of_incidence (hc : FiniteIncidence) (hp : ClubSeparation)
    (h : (2 : Cardinal.{0}) ^ ℵ₁ = ℵ_ 2) (hx : #X ≤ ℵ_ 2) :
    HereditarilyParacompactSpace X := by
  rw [hereditarilyParacompactSpace_iff_open_paracompact]
  intro Y hy
  have hj : #J = ℵ_ 2 := by rw [RudinDowker.cardinal_index 1]; simp [one_add_one_eq_two]
  obtain ⟨U, hu, hg, he⟩ := large_stages hc hp hy ((mk_set_le Y).trans (hx.trans_eq hj.symm))
  obtain ⟨D, hd, hsub, hdis, hd'⟩ := cut_partition (fun a ↦ (hu a).1.isOpen)
    (fun a ↦ (hu a).1.sub) hg (large_good_cuts h hu hg)
  choose f hf using hsub
  choose Q hq hs hp heq using fun a ↦ (hu (f a)).2
  exact para_patches hd hdis (hd'.trans he) hq hs hp (fun a ↦ (heq a).symm ▸ hf a)

end TopologyByExample.CompactHausdorff
