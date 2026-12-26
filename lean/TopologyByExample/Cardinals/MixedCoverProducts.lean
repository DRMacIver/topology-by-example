/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CoverDegreeProducts
public import TopologyByExample.Cardinals.CompactNumberMaps
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Cardinals.Operators

/-!
# Compact covers and the Lindelöf degrees of products

For ordinary covers and for ω-covers a compact cover of the second factor
suffices. For k-covers use a cofinal family of compact subsets instead.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal hiding univ
open Set Topology

namespace TopologyByExample.Cardinals

open CoverGames

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private theorem thin_rectangle {U : Set (Set (X × Y))} (ho : ∀ u ∈ U, IsOpen u)
    (hu : ⋃₀ U = univ) {K : Set Y} (hk : IsCompact K) :
    ∃ V ⊆ U, #V ≤ lindelofDegree X ∧ univ ×ˢ K ⊆ ⋃₀ V := by
  have aux (x : X) : ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      ∃ F ⊆ U, F.Finite ∧ W ×ˢ K ⊆ ⋃₀ F := by
    have hc := (isCompact_singleton (x := x)).prod hk
    obtain ⟨F, hf, hfin, hcov⟩ := hc.elim_finite_subcover_image (c := id) ho
      (show {x} ×ˢ K ⊆ ⋃ u ∈ U, u by rw [← sUnion_eq_biUnion, hu]; exact subset_univ _)
    simp only [id_eq, ← sUnion_eq_biUnion] at hcov
    obtain ⟨W, T, hw, _, hx, ht, hs⟩ := generalized_tube_lemma isCompact_singleton hk
      (isOpen_sUnion fun _ hm ↦ ho _ (hf hm)) hcov
    exact ⟨W, hw, hx (mem_singleton _), F, hf, hfin,
      fun _ h ↦ hs ⟨h.1, ht h.2⟩⟩
  choose W hw hx F hf hfin hs using aux
  obtain ⟨s, hm, he⟩ := exists_indexed_subcover_of_lindelofDegree_le
    (le_refl (lindelofDegree X)) hw (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  rw [lift_id, lift_id] at hm
  refine ⟨⋃ i : s, F i.val, iUnion_subset fun _ ↦ hf _,
    mk_iUnion_finite_le (aleph0_le_lindelofDegree X) hm (fun _ ↦ hfin _), ?_⟩
  intro p hp
  obtain ⟨i, hi, hip⟩ := mem_iUnion₂.mp (show p.1 ∈ ⋃ i ∈ s, W i by rw [he]; trivial)
  obtain ⟨u, hu, hpu⟩ := mem_sUnion.mp (hs i (show p ∈ W i ×ˢ K from ⟨hip, hp.2⟩))
  exact mem_sUnion.mpr ⟨u, mem_iUnion.mpr ⟨⟨i, hi⟩, hu⟩, hpu⟩

variable (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]

/-- A compact cover of one factor bounds the Lindelöf degree of a product. -/
theorem lindelofDegree_prod_le_compactCoveringNumber :
    lindelofDegree (X × Y) ≤ max (lindelofDegree X) (compactCoveringNumber Y) := by
  have ha := aleph0_le_compactCoveringNumber Y
  have hκ : ℵ₀ ≤ max (lindelofDegree X) (compactCoveringNumber Y) := ha.trans (le_max_right _ _)
  obtain ⟨C, hc, hcov, hm⟩ := (compactCoveringNumber_le_iff ha).mp le_rfl
  refine (lindelofDegree_le_iff hκ).mpr fun U ho hu ↦ ?_
  choose V hv hn he using fun K : C ↦ thin_rectangle ho hu (hc _ K.property)
  refine ⟨⋃ K, V K, iUnion_subset hv, mk_iUnion_le_of_bounds hκ
    (hm.trans (le_max_right _ _)) (fun K ↦ (hn K).trans (le_max_left _ _)),
    eq_univ_of_forall fun p ↦ ?_⟩
  obtain ⟨K, hk, hp⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ p.2 : p.2 ∈ ⋃₀ C)
  exact sUnion_mono (subset_iUnion V ⟨K, hk⟩) (he ⟨K, hk⟩ ⟨mem_univ _, hp⟩)

/-- Covering each coordinate by a compactum bounds the compact covering
number of every finite power. -/
theorem compactCoveringNumber_fin_le (n : ℕ) :
    compactCoveringNumber (Fin n → X) ≤ compactCoveringNumber X := by
  have ha := aleph0_le_compactCoveringNumber X
  obtain ⟨C, hc, hcov, hm⟩ := (compactCoveringNumber_le_iff ha).mp le_rfl
  let B (f : Fin n → C) := univ.pi fun i ↦ (f i).val
  have hB : #(Fin n → C) ≤ compactCoveringNumber X := by
    rw [mk_arrow, lift_id', mk_fintype (Fin n), Fintype.card_fin, lift_natCast]
    exact (power_le_power_right hm).trans (power_nat_le ha)
  refine (compactCoveringNumber_le_iff ha).mpr ⟨range B,
    forall_mem_range.mpr fun f ↦ isCompact_univ_pi fun i ↦ hc _ (f i).property,
    eq_univ_of_forall fun x ↦ ?_, mk_range_le.trans hB⟩
  choose K hk he using fun i ↦ mem_sUnion.mp
    (hcov.symm ▸ mem_univ (x i) : x i ∈ ⋃₀ C)
  exact mem_sUnion.mpr ⟨_, mem_range_self (f := B) (fun i ↦ ⟨K i, hk i⟩), fun i _ ↦ he i⟩

/-- A compact cover in one factor bounds the ω-Lindelöf degree of a product. -/
theorem omegaLindelofDegree_prod_le_compactCoveringNumber :
    omegaLindelofDegree (X × Y) ≤ max (omegaLindelofDegree X) (compactCoveringNumber Y) := by
  rw [omegaLindelofDegree_eq_iSup]
  refine ciSup_le' fun n ↦ ?_
  let f : (Fin n → X) × (Fin n → Y) → (Fin n → X × Y) := fun p i ↦ (p.1 i, p.2 i)
  have hf : Continuous f := by unfold f; fun_prop
  have hs : Function.Surjective f := fun g ↦ ⟨(fun i ↦ (g i).1, fun i ↦ (g i).2), rfl⟩
  exact (lindelofDegree_le_of_continuous_surjective hf hs).trans
    ((lindelofDegree_prod_le_compactCoveringNumber _ _).trans (max_le_max
      (lindelofDegree_fin_le_coverDegree X (k := .omega) (by intro h; cases h) n)
      (compactCoveringNumber_fin_le Y n)))

/-- For k-covers the second factor contributes its compact cofinality. -/
theorem kLindelofDegree_prod_le_compactCofinality :
    kLindelofDegree (X × Y) ≤ max (kLindelofDegree X) (compactCofinality Y) := by
  have ha := aleph0_le_compactCofinality Y
  have hκ : ℵ₀ ≤ max (kLindelofDegree X) (compactCofinality Y) := ha.trans (le_max_right _ _)
  obtain ⟨C, hc, hco, hm⟩ := (compactCofinality_le_iff ha).mp le_rfl
  refine (coverDegree_le_iff hκ).mpr fun U ho hu ↦ ?_
  have aux (K : C) : ∃ V ⊆ U, #V ≤ kLindelofDegree X ∧
      ∀ A : Set X, IsCompact A → ∃ u ∈ V, A ×ˢ K.val ⊆ u := by
    let B := {W : Set X | IsOpen W ∧ ∃ u ∈ U, W ×ˢ K.val ⊆ u}
    have hB : Covers .compact B := by
      intro A ha
      have hA : IsCompact A := ha
      obtain ⟨u, hm, hs⟩ := hu _ (hA.prod (hc _ K.property))
      obtain ⟨W, T, hw, _, hx, ht, hsub⟩ :=
        generalized_tube_lemma hA (hc _ K.property) (ho _ hm) hs
      exact ⟨W, ⟨hw, u, hm, fun _ h ↦ hsub ⟨h.1, ht h.2⟩⟩, hx⟩
    obtain ⟨D, hd, hn, hD⟩ := (coverDegree_le_iff (aleph0_le_kLindelofDegree X)).mp
      le_rfl B (fun _ h ↦ h.1) hB
    choose f hf he using fun W : D ↦ (hd W.property).2
    refine ⟨range f, range_subset_iff.mpr hf, mk_range_le.trans hn, fun A hA ↦ ?_⟩
    obtain ⟨W, hw, hs⟩ := hD A hA
    exact ⟨_, mem_range_self (f := f) ⟨W, hw⟩, fun _ h ↦ he ⟨W, hw⟩ ⟨hs h.1, h.2⟩⟩
  choose V hv hn he using aux
  refine ⟨⋃ K, V K, iUnion_subset hv, mk_iUnion_le_of_bounds hκ
    (hm.trans (le_max_right _ _)) (fun K ↦ (hn K).trans (le_max_left _ _)), fun T ht ↦ ?_⟩
  change IsCompact T at ht
  obtain ⟨K, hk, hK⟩ := hco _ (ht.image continuous_snd)
  obtain ⟨u, hm, hsub⟩ := he ⟨K, hk⟩ _ (ht.image continuous_fst)
  exact ⟨u, mem_iUnion.mpr ⟨_, hm⟩, fun _ h ↦
    hsub ⟨mem_image_of_mem _ h, hK (mem_image_of_mem _ h)⟩⟩

/-- The compact covering bound controls ω-covers as well as ordinary covers. -/
theorem omegaLindelofDegree_le_compactCoveringNumber :
    omegaLindelofDegree X ≤ compactCoveringNumber X := by
  rw [omegaLindelofDegree_eq_iSup]
  exact ciSup_le' fun n ↦ (lindelofDegree_le_compactCoveringNumber _).trans
    (compactCoveringNumber_fin_le X n)

end TopologyByExample.Cardinals
