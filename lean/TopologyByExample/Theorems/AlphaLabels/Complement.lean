/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLabels.Approach
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Cofinite amalgamation outside the collapsed labels

On the complement of the chosen labels every convergent set
meets each original row finitely. After amalgamating its section
use a countable outer base to trim away points with labels too
far from the chosen compact set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Labels

open RowSpectrum

variable {Y K : Type*} [TopologicalSpace Y] [TopologicalSpace K] [T2Space Y] [T2Space K]
  [CompactSpace K] {y : Y} {s : ℕ → Set Y} {g : ℕ → K} {r : Y → K} {F : Set K} {t : K}

theorem finite_inter (ho : ∀ a ≠ y, IsOpen ({a} : Set Y))
    (hr : ∀ i, ∀ a ∈ s i, r a = g i) (hf : IsCompact F) (ht : t ∈ F)
    {A : Set (Source y r)} (ha : @Converges _ (induced y r F) (edge y r t) A)
    (hs : A ⊆ (label y r ⁻¹' F)ᶜ) (i : ℕ) : (s i ∩ node y r ⁻¹' A).Finite := by
  by_cases h : g i ∈ F
  · apply finite_empty.subset
    exact fun a h' ↦ (hs h'.2 (show r a ∈ F from (hr i a h'.1).symm ▸ h)).elim
  have hu := isClosed_singleton.isOpen_compl.mem_nhdsSet.mpr (subset_compl_singleton_iff.mpr h)
  apply ((((converges ho hf ht A).mp ha).2 _ hu).preimage (node_injective y r).injOn).subset
  exact fun a ha ↦ ⟨ha.2, fun hn ↦ hn (hr i a ha.1)⟩

theorem outside (ho : ∀ a ≠ y, IsOpen ({a} : Set Y)) (hr : ∀ i, ∀ a ∈ s i, r a = g i)
    (hb : BaseOne y s) (hf : IsCompact F) (hc : (𝓝ˢ F).IsCountablyGenerated) (ht : t ∈ F)
    (k : Kind) : @SelectsOn _ (induced y r F) k (edge y r t) (label y r ⁻¹' F)ᶜ := by
  refine @SelectsOn.weaken _ (induced y r F) (edge y r t) _ .one k ?_ (by cases k <;> decide)
  intro a ha hd _
  have he (n) := (converges ho hf ht _).mp (ha n).2.2
  obtain ⟨B, hw, _, hm⟩ := hb.upper (t := fun n ↦ node y r ⁻¹' a n)
    (fun n ↦ ⟨(ha n).1.preimage (node_injective y r), (he n).1⟩)
    (fun n ↦ finite_inter ho hr hf ht (ha n).2.2 (hd n))
  obtain ⟨U, hu⟩ := (𝓝ˢ F).exists_antitone_basis
  obtain ⟨D, hD, hA⟩ := trim (t := a) (s := fun i ↦ (label y r ⁻¹' U i)ᶜ)
    (fun n i ↦ ((he n).2 _ (hu.mem i)).subset fun b hb ↦ ⟨hb.2, hb.1⟩)
  let E := (node y r '' B ∪ (range (node y r))ᶜ) ∩ D
  refine @Rows.solution _ (induced y r F) (edge y r t) a .one ha E
    ((converges ho hf ht E).mpr ⟨hw.subset ?_, ?_⟩) ?_
  · exact fun b h ↦ (node_injective y r).mem_set_image.mp
      (h.1.resolve_right fun e ↦ e (mem_range_self _))
  · intro V hv
    obtain ⟨i, hi⟩ := hu.mem_iff.mp hv
    exact (hD i).subset fun b h ↦ ⟨fun hn ↦ h.2 (hi hn), h.1.2⟩
  intro n
  apply ((hA n).union ((hm n).image (node y r))).subset
  rintro b ⟨hb, hn⟩
  apply or_iff_not_imp_left.mpr
  intro h
  have hd : b ∈ D := by_contra fun e ↦ h ⟨hb, e⟩
  obtain ⟨p, rfl⟩ : b ∈ range (node y r) := by_contra fun e ↦ hn ⟨.inr e, hd⟩
  exact ⟨p, ⟨hb, fun e ↦ hn ⟨.inl (mem_image_of_mem _ e), hd⟩⟩, rfl⟩

end TopologyByExample.Alpha.Labels
