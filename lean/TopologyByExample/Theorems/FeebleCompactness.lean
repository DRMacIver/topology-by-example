/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.FeeblyCompactBaire
public import TopologyByExample.Theorems.Paracompactness
import Mathlib.Tactic.TypeStar

/-!
# Feeble compactness and countable covers

The sequence definition is equivalent to the local finiteness criterion and
to the dense finite subunion condition on countable open covers. This yields
two ways of recovering stronger forms of compactness by covering hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Every sequence of nonempty open sets has a point each neighbourhood of which meets
infinitely many terms. -/
def FeeblyCompactSpace (X : Type*) [TopologicalSpace X] : Prop :=
  OpenProblems.Solutions.KorovinOrbits.FeeblyCompact X

/-- Every nonempty open set contains the closure of a nonempty open set. -/
def QuasiRegularSpace (X : Type*) [TopologicalSpace X] : Prop :=
  FeeblyCompactBaire.QuasiRegular X

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace FeeblyCompactSpace

/-- Countably compact spaces are feebly compact. -/
theorem of_countablyCompact [CountablyCompactSpace X] : FeeblyCompactSpace X :=
  OpenProblems.Solutions.KorovinOrbits.feeblyCompact_of_countablyCompactSpace

/-- Feeble compactness implies pseudocompactness. -/
theorem pseudocompact (h : FeeblyCompactSpace X) : PseudocompactSpace X :=
  OpenProblems.Solutions.KorovinOrbits.FeeblyCompact.pseudocompactSpace h

/-- In a quasi-regular space feeble compactness implies the Baire property. -/
theorem baire (h : FeeblyCompactSpace X) (hq : QuasiRegularSpace X) : BaireSpace X :=
  FeeblyCompactBaire.baireSpace h hq

/-- A locally finite family of open sets has only finitely many nonempty terms. -/
theorem finite_nonempty (h : FeeblyCompactSpace X) {ι : Type*} {U : ι → Set X}
    (hl : LocallyFinite U) (ho : ∀ i, IsOpen (U i)) : {i | (U i).Nonempty}.Finite := by
  by_contra hn
  let e := Set.Infinite.natEmbedding _ hn
  obtain ⟨x, hx⟩ := h (fun n ↦ U (e n)) (fun _ ↦ ho _) (fun n ↦ (e n).property)
  obtain ⟨V, hv, hf⟩ := (hl.comp_injective (Subtype.val_injective.comp e.injective)) x
  exact (Nat.frequently_atTop_iff_infinite.mp (hx _ hv))
    (hf.subset fun _ ⟨z, hz, hz'⟩ ↦ ⟨z, hz', hz⟩)

/-- It suffices to test local finiteness on sequences. -/
theorem iff_locallyFinite : FeeblyCompactSpace X ↔
    ∀ U : ℕ → Set X, LocallyFinite U → (∀ n, IsOpen (U n)) → {n | (U n).Nonempty}.Finite := by
  refine ⟨fun h _ ↦ h.finite_nonempty, fun h U ho hn ↦ ?_⟩
  by_contra! hbad
  have hl : LocallyFinite U := by
    intro x
    obtain ⟨V, hv, hf⟩ := hbad x
    refine ⟨V, hv, ?_⟩
    have ht : ¬ ∃ᶠ n in atTop, (V ∩ U n).Nonempty :=
      not_frequently.mpr (hf.mono fun _ he ↦ not_nonempty_iff_eq_empty.mpr he)
    have hm : {n | (V ∩ U n).Nonempty}.Finite :=
      not_not.mp (fun hi ↦ ht (Nat.frequently_atTop_iff_infinite.mpr hi))
    exact hm.subset fun n ⟨z, hz, hz'⟩ ↦ ⟨z, hz', hz⟩
  exact infinite_univ ((h U hl ho).subset fun i _ ↦ hn i)

/-- The dense finite subunion criterion for countable open covers. -/
theorem iff_countable : FeeblyCompactSpace X ↔
    ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ x, ∃ n, x ∈ U n) →
      ∃ m, Dense (⋃ i ≤ m, U i) := by
  constructor
  · intro h U ho hc
    by_contra hn
    have hne (m : ℕ) : (closure (⋃ i ≤ m, U i))ᶜ.Nonempty := by
      by_contra hno
      exact hn ⟨m, fun x ↦ by_contra fun hx ↦ hno ⟨x, hx⟩⟩
    obtain ⟨x, hx⟩ := h _ (fun _ ↦ isClosed_closure.isOpen_compl) hne
    obtain ⟨m, hm⟩ := hc x
    obtain ⟨n, hmn, y, hy, hy'⟩ := frequently_atTop.mp (hx _ ((ho m).mem_nhds hm)) m
    exact hy' (subset_closure (mem_iUnion₂.mpr ⟨m, hmn, hy⟩))
  · intro h U ho hn
    by_contra hno
    let V (m : ℕ) := (closure (⋃ i ≥ m, U i))ᶜ
    have hc (x : X) : ∃ m, x ∈ V m := by
      by_contra hbad
      refine hno ⟨x, fun W hw ↦ frequently_atTop.mpr fun m ↦ ?_⟩
      have hx : x ∈ closure (⋃ i ≥ m, U i) :=
        by_contra fun hx ↦ hbad ⟨m, hx⟩
      obtain ⟨y, hy, hy'⟩ := mem_closure_iff_nhds.mp hx W hw
      obtain ⟨n, hmn, hyn⟩ := mem_iUnion₂.mp hy'
      exact ⟨n, hmn, y, hy, hyn⟩
    obtain ⟨m, hd⟩ := h V (fun _ ↦ isClosed_closure.isOpen_compl) hc
    obtain ⟨y, hy, hy'⟩ := hd.inter_open_nonempty _ (ho m) (hn m)
    obtain ⟨n, hnm, hyn⟩ := mem_iUnion₂.mp hy'
    exact hyn (subset_closure (mem_iUnion₂.mpr ⟨m, hnm, hy⟩))

/-- Quasi-H-closedness implies feeble compactness. -/
theorem of_quasiHClosed (h : QuasiHClosedSpace X) : FeeblyCompactSpace X := by
  refine iff_countable.mpr fun U ho hc ↦ ?_
  obtain ⟨s, hs, hcov⟩ := ClosureCover.elim (b := .finite) h U ho hc
  obtain ⟨m, hm⟩ := (show s.Finite from hs).bddAbove
  refine ⟨m, fun x ↦ ?_⟩
  obtain ⟨i, hi, hx⟩ := hcov x
  exact closure_mono (subset_iUnion₂ i (hm hi)) hx

/-- On Lindelöf spaces feeble compactness already gives quasi-H-closedness. -/
theorem quasiHClosed [LindelofSpace X] (h : FeeblyCompactSpace X) : QuasiHClosedSpace X := by
  intro 𝒰 ho hc
  obtain ⟨s, hs, hcnt, hcov⟩ := isLindelof_univ.elim_countable_subcover_image
    (c := id) ho (by simp only [id, ← sUnion_eq_biUnion, hc, subset_univ])
  rcases eq_empty_or_nonempty s with rfl | hne
  · refine ⟨∅, empty_subset _, finite_empty, fun x ↦ ?_⟩
    obtain ⟨_, hi, -⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
    exact hi.elim
  obtain ⟨U, rfl⟩ := hcnt.exists_eq_range hne
  have hfull (x : X) : ∃ i, x ∈ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
    exact ⟨i, hi⟩
  obtain ⟨m, hd⟩ := iff_countable.mp h U (fun i ↦ ho _ (hs (mem_range_self i))) hfull
  refine ⟨U '' Iic m, (image_subset_range _ _).trans hs, (finite_Iic m).image _, fun x ↦ ?_⟩
  have hx := hd x
  rw [closure_iUnion₂_le_nat] at hx
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp hx
  exact ⟨U i, mem_image_of_mem _ hi, hx⟩

/-- A countably paracompact feebly compact space is countably compact. -/
theorem countablyCompact [CountablyParacompactSpace X] (h : FeeblyCompactSpace X) :
    CountablyCompactSpace X := by
  refine ⟨isCountablyCompact_iff_countable_open_cover'.mpr fun U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hcov, hl, hsub⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range U) (countable_range _) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hc)
  have hf := h.finite_nonempty hl fun v ↦ hv _ v.property
  have refines (v : V) : ∃ i, v.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hsub _ v.property
    exact ⟨i, hi⟩
  choose i hi using refines
  refine ⟨_, hf.image i, fun x _ ↦ ?_⟩
  obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃₀ V)
  exact mem_iUnion₂.mpr ⟨i ⟨v, hv⟩, mem_image_of_mem _ ⟨x, hx⟩, hi _ hx⟩

/-- A continuous map with dense range takes feeble compactness to the whole target. -/
theorem dense_image (h : FeeblyCompactSpace X) {f : X → Y} (hf : Continuous f)
    (hd : DenseRange f) : FeeblyCompactSpace Y := by
  refine iff_locallyFinite.mpr fun U hl ho ↦ ?_
  refine (h.finite_nonempty (hl.preimage_continuous hf) fun n ↦
    (ho n).preimage hf).subset fun n hn ↦ ?_
  obtain ⟨_, hy, x, rfl⟩ := (show Dense (range f) from hd).inter_open_nonempty _ (ho n) hn
  exact ⟨x, hy⟩

/-- Homeomorphism invariance of feeble compactness. -/
theorem invariant (e : X ≃ₜ Y) : FeeblyCompactSpace X ↔ FeeblyCompactSpace Y :=
  ⟨fun h ↦ h.dense_image e.continuous e.surjective.denseRange,
    fun h ↦ h.dense_image e.symm.continuous e.symm.surjective.denseRange⟩

/-- Both factors of a nonempty feebly compact product are feebly compact. -/
theorem factors [Nonempty X] [Nonempty Y] :
    (FeeblyCompactSpace (X × Y) → FeeblyCompactSpace X) ∧
    (FeeblyCompactSpace (X × Y) → FeeblyCompactSpace Y) :=
  ⟨fun h ↦ h.dense_image continuous_fst Prod.fst_surjective.denseRange,
    fun h ↦ h.dense_image continuous_snd Prod.snd_surjective.denseRange⟩

/-- A feebly compact countable power has feebly compact base. -/
theorem of_power (h : FeeblyCompactSpace (ℕ → X)) : FeeblyCompactSpace X :=
  h.dense_image (continuous_apply 0) (Function.Surjective.denseRange fun x ↦ ⟨fun _ ↦ x, rfl⟩)

/-- A disjoint sum is feebly compact exactly when both summands are. -/
theorem sum_iff : FeeblyCompactSpace (X ⊕ Y) ↔ FeeblyCompactSpace X ∧ FeeblyCompactSpace Y := by
  constructor
  · intro h
    constructor
    · rcases isEmpty_or_nonempty X with he | ⟨⟨x⟩⟩
      · exact of_countablyCompact
      exact h.dense_image (f := Sum.elim id (fun _ ↦ x)) (continuous_id.sumElim continuous_const)
        (Function.Surjective.denseRange fun z ↦ ⟨.inl z, rfl⟩)
    · rcases isEmpty_or_nonempty Y with he | ⟨⟨y⟩⟩
      · exact of_countablyCompact
      exact h.dense_image (f := Sum.elim (fun _ ↦ y) id) (continuous_const.sumElim continuous_id)
        (Function.Surjective.denseRange fun z ↦ ⟨.inr z, rfl⟩)
  · rintro ⟨hX, hY⟩
    refine iff_locallyFinite.mpr fun U hl ho ↦ ?_
    have hx := hX.finite_nonempty (hl.preimage_continuous continuous_inl)
      (fun n ↦ (ho n).preimage continuous_inl)
    have hy := hY.finite_nonempty (hl.preimage_continuous continuous_inr)
      (fun n ↦ (ho n).preimage continuous_inr)
    refine (hx.union hy).subset ?_
    rintro n ⟨(x | y), hn⟩
    · exact .inl ⟨x, hn⟩
    · exact .inr ⟨y, hn⟩

end FeeblyCompactSpace
end TopologyByExample
