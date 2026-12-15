/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.GridProperties

/-!
# A locally connected, sequentially discrete space containing `βℕ`

The space `TopologyByExample.BetaRealExt`.

Adjoin the real line to `βℕ` and declare a set open when it is empty, or when its trace on `βℕ`
is open and its trace on `ℝ` has countable complement. Then `βℕ` is embedded, and any two nonempty
open sets meet in the real part, so every open set is connected and the space is locally
connected. A sequence converging to a real point eventually equals it, since the real points not
taken by the sequence, together with the limit, form an open set. A sequence converging to a point
of `βℕ` eventually stays in `βℕ` (delete its countably many real values), so it eventually
equals its limit because `βℕ` has no nontrivial convergent sequences.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- `βℕ` together with a copy of `ℝ` whose nonempty open sets have countable complement. -/
def BetaRealExt : Type := Ultrafilter ℕ ⊕ ℝ

namespace BetaRealExt

/-- The inclusion of `βℕ`. -/
def ofBeta : Ultrafilter ℕ → BetaRealExt := Sum.inl

/-- The inclusion of the real points. -/
def ofReal : ℝ → BetaRealExt := Sum.inr

/-- Open sets are empty, or have open trace on `βℕ` and cocountable trace on `ℝ`. -/
instance : TopologicalSpace BetaRealExt where
  IsOpen s := s = ∅ ∨ (IsOpen (ofBeta ⁻¹' s) ∧ (ofReal ⁻¹' s)ᶜ.Countable)
  isOpen_univ := Or.inr ⟨isOpen_univ, by simp⟩
  isOpen_inter s t hs ht := by
    rcases hs with rfl | ⟨hs₁, hs₂⟩
    · exact Or.inl (empty_inter t)
    rcases ht with rfl | ⟨ht₁, ht₂⟩
    · exact Or.inl (inter_empty s)
    refine Or.inr ⟨hs₁.inter ht₁, ?_⟩
    rw [preimage_inter, compl_inter]
    exact hs₂.union ht₂
  isOpen_sUnion S hS := by
    by_cases h : ∀ t ∈ S, t = ∅
    · exact Or.inl (sUnion_eq_empty.2 h)
    push Not at h
    obtain ⟨t, htS, ht⟩ := h
    have hr : ∀ u ∈ S, IsOpen (ofBeta ⁻¹' u) := fun u hu ↦ by
      rcases hS u hu with rfl | ⟨hu, -⟩
      · exact isOpen_empty
      · exact hu
    refine Or.inr ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion hr
    · obtain ⟨-, ht⟩ := (hS t htS).resolve_left ht.ne_empty
      exact ht.mono (compl_subset_compl.2 (preimage_mono (subset_sUnion_of_mem htS)))

theorem isOpen_iff {s : Set BetaRealExt} :
    IsOpen s ↔ s = ∅ ∨ (IsOpen (ofBeta ⁻¹' s) ∧ (ofReal ⁻¹' s)ᶜ.Countable) := Iff.rfl

/-- Any two nonempty open sets meet. -/
theorem inter_nonempty {s t : Set BetaRealExt} (hs : IsOpen s) (ht : IsOpen t) (hs' : s.Nonempty)
    (ht' : t.Nonempty) : (s ∩ t).Nonempty := by
  obtain ⟨-, hs⟩ := hs.resolve_left hs'.ne_empty
  obtain ⟨-, ht⟩ := ht.resolve_left ht'.ne_empty
  by_contra h
  apply Cardinal.not_countable_real
  refine (hs.union ht).mono fun r _ ↦ ?_
  by_contra hr
  simp only [mem_union, mem_compl_iff, mem_preimage, not_or, not_not] at hr
  exact h ⟨ofReal r, hr⟩

theorem isEmbedding_ofBeta : IsEmbedding ofBeta := by
  refine ⟨⟨TopologicalSpace.ext (funext fun U ↦ propext ?_)⟩, Sum.inl_injective⟩
  rw [isOpen_induced_iff]
  constructor
  · intro hU
    have hpre : ofBeta ⁻¹' (ofBeta '' U ∪ range ofReal) = U := by
      ext p
      constructor
      · rintro (⟨q, hq, h⟩ | ⟨r, h⟩)
        · exact Sum.inl_injective h ▸ hq
        · exact (Sum.inr_ne_inl h).elim
      · exact fun hp ↦ Or.inl ⟨p, hp, rfl⟩
    refine ⟨ofBeta '' U ∪ range ofReal, Or.inr ⟨by rw [hpre]; exact hU, ?_⟩, hpre⟩
    convert countable_empty
    ext r
    simp only [mem_compl_iff, mem_empty_iff_false, iff_false, not_not]
    exact Or.inr ⟨r, rfl⟩
  · rintro ⟨V, hV, rfl⟩
    rcases hV with rfl | ⟨hV, -⟩
    · exact isOpen_empty
    · exact hV

instance : LocallyConnectedSpace BetaRealExt := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x N hN
  obtain ⟨U, hUN, hUo, hxU⟩ := mem_nhds_iff.1 hN
  refine ⟨U, hUN, hUo, hxU, ⟨x, hxU⟩, fun P Q hP hQ _ hUP hUQ ↦ ?_⟩
  obtain ⟨z, ⟨hzU, hzP⟩, -, hzQ⟩ := inter_nonempty (hUo.inter hP) (hUo.inter hQ) hUP hUQ
  exact ⟨z, hzU, hzP, hzQ⟩

theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace BetaRealExt := by
  refine ⟨fun u x hu ↦ ?_⟩
  have hC : (ofReal ⁻¹' range u).Countable := (countable_range u).preimage Sum.inr_injective
  rcases x with p | r
  · let V : Set BetaRealExt := range ofBeta ∪ ofReal '' (ofReal ⁻¹' range u)ᶜ
    have hV : IsOpen V := by
      refine Or.inr ⟨?_, ?_⟩
      · convert isOpen_univ
        ext q
        simp only [mem_preimage, mem_univ, iff_true]
        exact Or.inl ⟨q, rfl⟩
      · refine hC.mono fun r hr ↦ ?_
        simp only [V, mem_compl_iff, mem_preimage, mem_union, not_or] at hr
        by_contra h
        exact hr.2 ⟨r, h, rfl⟩
    have hev : ∀ᶠ n in atTop, u n ∈ V := hu (hV.mem_nhds (Or.inl ⟨p, rfl⟩))
    let v : ℕ → Ultrafilter ℕ := fun n ↦ Sum.elim id (fun _ ↦ p) (u n)
    have huv : ∀ᶠ n in atTop, ofBeta (v n) = u n := hev.mono fun n hn ↦ by
      rcases hn with ⟨q, hq⟩ | ⟨r, hr, hr'⟩
      · change ofBeta (Sum.elim id (fun _ ↦ p) (u n)) = u n
        rw [← hq]
        rfl
      · exact (hr ⟨n, hr'.symm⟩).elim
    have hv : Tendsto v atTop (𝓝 p) :=
      isEmbedding_ofBeta.tendsto_nhds_iff.2 (hu.congr' (huv.mono fun _ h ↦ h.symm))
    have : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
    have : SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
      SequentiallyDiscreteSpace.of_extremallyDisconnected
    filter_upwards [huv, SequentiallyDiscreteSpace.eventually_eq_of_tendsto v p hv] with n h₁ h₂
    rw [← h₁, h₂]
    rfl
  · let V : Set BetaRealExt := {Sum.inr r} ∪ ofReal '' (ofReal ⁻¹' range u)ᶜ
    have hV : IsOpen V := by
      refine Or.inr ⟨?_, ?_⟩
      · convert isOpen_empty
        ext q
        simp only [mem_preimage, mem_empty_iff_false, iff_false]
        rintro (h | ⟨s, -, h⟩)
        · exact Sum.inl_ne_inr h
        · exact Sum.inr_ne_inl h
      · refine hC.mono fun s hs ↦ ?_
        simp only [V, mem_compl_iff, mem_preimage, mem_union, not_or] at hs
        by_contra h
        exact hs.2 ⟨s, h, rfl⟩
    filter_upwards [hu (hV.mem_nhds (Or.inl rfl))] with n hn
    rcases hn with hn | ⟨s, hs, hs'⟩
    · exact hn
    · exact (hs ⟨n, hs'.symm⟩).elim

theorem containsBetaNat : ContainsBetaNat BetaRealExt := ⟨⟨ofBeta, isEmbedding_ofBeta⟩⟩

end BetaRealExt

end TopologyByExample
