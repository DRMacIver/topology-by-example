/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Perfect

/-!
# A closed kernel with locally large projections

Discard all relatively open pieces of a closed plane set whose horizontal
projections are meagre. The discarded set itself has meagre projection,
so the kernel survives whenever the initial projection contains an interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.VerticalPairs

theorem meagre_singleton (x : ℝ) : IsMeagre ({x} : Set ℝ) :=
  (isClosed_singleton.isNowhereDense_iff.mpr (interior_singleton x)).isMeagre

theorem meagre_countable {S : Set ℝ} (hs : S.Countable) : IsMeagre S := by
  simpa using isMeagre_biUnion (f := fun x ↦ {x}) hs (fun x _ ↦ meagre_singleton x)

/-- Each nonempty relatively open subset has nonmeagre horizontal projection. -/
def Large (K : Set (ℝ × ℝ)) : Prop :=
  ∀ U : Set K, IsOpen U → U.Nonempty → ¬IsMeagre ((fun p : K ↦ p.val.1) '' U)

theorem Large.avoid {K : Set (ℝ × ℝ)} (h : Large K) {U : Set K} (ho : IsOpen U)
    (hne : U.Nonempty) {T : Set ℝ} (ht : IsMeagre T) :
    ∃ p ∈ U, p.val.1 ∉ T := by
  by_contra! hf
  exact h U ho hne (ht.mono (image_subset_iff.mpr hf))

theorem Large.perfect {K : Set (ℝ × ℝ)} (h : Large K) : PerfectSpace K := by
  refine perfectSpace_iff_forall_not_isolated.mpr fun x ↦ ?_
  by_contra hi
  rw [not_neBot, ← isOpen_singleton_iff_punctured_nhds] at hi
  exact h _ hi (singleton_nonempty x) (by rw [image_singleton]; exact meagre_singleton _)

theorem exists_kernel {F : Set (ℝ × ℝ)} (hc : IsClosed F)
    (hi : (interior (Prod.fst '' F)).Nonempty) :
    ∃ K ⊆ F, IsClosed K ∧ K.Nonempty ∧ Large K := by
  let S := {U : Set (ℝ × ℝ) | IsOpen U ∧ IsMeagre (Prod.fst '' (F ∩ U))}
  let W := ⋃₀ S
  have ho : IsOpen W := isOpen_sUnion (fun _ h ↦ h.1)
  have hm : IsMeagre (Prod.fst '' (F ∩ W)) := by
    obtain ⟨T, ht, hts, he⟩ := isOpen_sUnion_countable S (fun _ h ↦ h.1)
    refine (isMeagre_biUnion (f := fun U ↦ Prod.fst '' (F ∩ U)) ht
      (fun _ h ↦ (hts h).2)).mono ?_
    rintro _ ⟨x, hx, rfl⟩
    have hw : x ∈ ⋃₀ T := he.symm ▸ (show x ∈ ⋃₀ S from hx.2)
    obtain ⟨V, hv, hxv⟩ := hw
    exact mem_iUnion₂.mpr ⟨V, hv, x, ⟨hx.1, hxv⟩, rfl⟩
  refine ⟨F \ W, sdiff_subset, hc.inter ho.isClosed_compl, ?_, ?_⟩
  · by_contra hn
    refine not_isMeagre_of_isOpen isOpen_interior hi (hm.mono (interior_subset.trans ?_))
    exact image_mono (fun x hx ↦ ⟨hx, Classical.byContradiction fun h ↦ hn ⟨x, hx, h⟩⟩)
  rintro U hu ⟨x, hx⟩ hbad
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  have hs : V ∈ S := by
    refine ⟨hv, (hm.union hbad).mono ?_⟩
    rintro _ ⟨y, ⟨hy, hyv⟩, rfl⟩
    by_cases hw : y ∈ W
    · exact Or.inl ⟨y, ⟨hy, hw⟩, rfl⟩
    exact Or.inr ⟨⟨y, hy, hw⟩, hyv, rfl⟩
  exact x.property.2 ⟨V, hs, hx⟩

end TopologyByExample.VerticalPairs
