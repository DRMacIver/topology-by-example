/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadClosure.Pullback

/-!
# Retaining disjoint countably closed sets in small subspaces

Transport the disjoint sets to a closed copy of the Stone–Čech
compactification of the integers. Preserve an adherent point
and a small dense subset of each set when taking subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

/-- Disjoint countably closed sets whose closures all contain one point. -/
def HasRows (X : Type) [TopologicalSpace X] : Prop :=
  ∃ H : ℕ → Set X, Pairwise (fun i j ↦ Disjoint (H i) (H j)) ∧
    (∀ i, ∀ S ⊆ H i, S.Countable → closure S ⊆ H i) ∧
    ∃ x, ∀ i, x ∈ closure (H i)

open Cardinals

variable {X : Type} [TopologicalSpace X]

/-- A copy of βℕ in a Hausdorff space supplies disjoint countably
closed sets which accumulate at a common point. -/
theorem rows_of_beta [T2Space X] [h : ContainsBetaNat X] : HasRows X := by
  obtain ⟨e,he⟩ := h.out
  obtain ⟨H,hd,hc,x,hx⟩ := Tails.beta_rows
  refine ⟨fun i ↦ e '' H i,fun _ _ h ↦ disjoint_image_of_injective he.injective (hd h),
    ?_,e x,fun i ↦ image_closure_subset_closure_image he.continuous (mem_image_of_mem e (hx i))⟩
  intro i S hs hn
  have hm : e ⁻¹' S ⊆ H i := by
    intro y hy
    obtain ⟨z,hz,hzy⟩ := hs hy
    exact he.injective hzy ▸ hz
  have ht : S ⊆ e '' closure (e ⁻¹' S) := by
    intro y hy
    obtain ⟨z,-,rfl⟩ := hs hy
    exact ⟨z,subset_closure (show z ∈ e ⁻¹' S from hy),rfl⟩
  exact (closure_minimal ht (isClosed_closure.isCompact.image he.continuous).isClosed).trans
    (image_mono (hc i _ hm (hn.preimage he.injective)))

/-- In a space of weight at most continuum, continuum many points suffice to keep
a common adherent point of countably closed sets in every larger subspace. -/
theorem seed_traces (hw : WeightAtMostContinuum X) {H : ℕ → Set X}
    (hc : ∀ i, ∀ S ⊆ H i, S.Countable → closure S ⊆ H i) {x : X}
    (hx : ∀ i, x ∈ closure (H i)) :
    ∃ A : Set X, #A ≤ 𝔠 ∧ ∀ Y : Set X, A ⊆ Y →
      (∀ i, ∀ S ⊆ (Subtype.val ⁻¹' H i : Set Y), S.Countable →
        closure S ⊆ (Subtype.val ⁻¹' H i : Set Y)) ∧
      ∃ h : x ∈ Y, ∀ i, (⟨x,h⟩ : Y) ∈ closure (Subtype.val ⁻¹' H i : Set Y) := by
  have aux (i : ℕ) : ∃ D ⊆ H i, #D ≤ 𝔠 ∧ x ∈ closure D := by
    have hl := (density_le_weight (H i)).trans
      ((weight_subtype_le (H i)).trans (weight_le_continuum_iff.mpr hw))
    obtain ⟨D,hD,hm⟩ := (density_le_iff aleph0_le_continuum).mp hl
    refine ⟨Subtype.val '' D,Subtype.coe_image_subset _ _,mk_image_le.trans hm,?_⟩
    refine closure_minimal (fun y hy ↦ ?_) isClosed_closure (hx i)
    exact closure_subtype.mp (hD ⟨y,hy⟩)
  choose D hs hm hy using aux
  let A := insert x (⋃ i, D i)
  refine ⟨A,?_,fun Y hY ↦ ⟨?_,hY (mem_insert _ _),fun i ↦ ?_⟩⟩
  · have hu : #(⋃ i, D i) ≤ 𝔠 :=
      (mk_iUnion_le D).trans ((mul_le_mul' (mk_nat.trans_le aleph0_le_continuum)
        (ciSup_le' hm)).trans_eq (mul_eq_self aleph0_le_continuum))
    exact mk_insert_le.trans (add_le_of_le aleph0_le_continuum hu
      (one_le_aleph0.trans aleph0_le_continuum))
  · intro i S hS hn y h
    exact hc i _ (image_subset_iff.mpr hS) (hn.image _) (closure_subtype.mp h)
  refine closure_subtype.mpr (closure_mono (fun z hz ↦ ?_) (hy i))
  exact ⟨⟨z,hY (Or.inr (mem_iUnion.mpr ⟨i,hz⟩))⟩,hs i hz,rfl⟩

/-- If the original space has weight at most continuum, continuum
many prescribed points suffice to retain the obstruction. -/
theorem seed (hw : WeightAtMostContinuum X) (h : HasRows X) :
    ∃ A : Set X, #A ≤ 𝔠 ∧ ∀ Y : Set X, A ⊆ Y → HasRows Y := by
  obtain ⟨H,hd,hc,x,hx⟩ := h
  obtain ⟨A,ha,hA⟩ := seed_traces hw hc hx
  refine ⟨A,ha,fun Y hY ↦ ?_⟩
  obtain ⟨ht,hm,he⟩ := hA Y hY
  exact ⟨fun i ↦ Subtype.val ⁻¹' H i,fun _ _ h ↦ (hd h).preimage _,ht,⟨x,hm⟩,he⟩

end TopologyByExample.SpreadClosure
