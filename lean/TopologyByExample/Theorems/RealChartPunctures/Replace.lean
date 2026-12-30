/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RealChartPunctures.Adjust
import Mathlib.Tactic.TypeStar

/-!
# Relative replacement after deleting a discrete family of points

A compact image meets the closed discrete set only finitely often.
Remove these points from the image one at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Punctures

variable {X : Type*} [TopologicalSpace X] {U : Set X}

variable {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  (hu : IsPathConnected U) (ho : IsOpen U) (hd : IsDiscrete Uᶜ)
  (he : ∀ x ∉ U, LocalModels.At x ℝ) {A : Set K} (ha : IsClosed A)

include hu ho hd he ha

private theorem finite {S : Set X} (hs : S.Finite) (hsub : S ⊆ Uᶜ)
    {f : K → X} (hf : Continuous f) (hm : MapsTo f A U) (hf' : ∀ z, f z ∈ U ∨ f z ∈ S) :
    ∃ g : K → X, Continuous g ∧ EqOn g f A ∧ ∀ z, g z ∈ U := by
  induction S, hs using Set.Finite.induction_on generalizing f with
  | empty =>
    exact ⟨f, hf, fun _ _ ↦ rfl, fun z ↦ (hf' z).resolve_right (notMem_empty _)⟩
  | @insert x S _ _ ih =>
    have h : x ∉ U := hsub (mem_insert _ _)
    obtain ⟨g, hg, hgf, hg'⟩ := one hu ho hd h (he x h) hf ha hm
    have hgm : MapsTo g A U := fun z hz ↦ (hgf hz).symm ▸ hm hz
    have hgs (z : K) : g z ∈ U ∨ g z ∈ S := by
      rcases hg' z with hz | ⟨hz, hn⟩
      · exact .inl hz
      rw [hz]
      exact (hf' z).imp_right fun h ↦ (mem_insert_iff.mp h).resolve_left hn
    obtain ⟨p, hp, hpg, hp'⟩ := ih ((subset_insert _ _).trans hsub) hg hgm hgs
    exact ⟨p, hp, hpg.trans hgf, hp'⟩

/-- In a compact Hausdorff family one may avoid all the punctures while
keeping fixed any closed parameter set on which the image already avoids them. -/
theorem replace {f : K → X} (hf : Continuous f) (hm : MapsTo f A U) :
    ∃ g : K → X, Continuous g ∧ EqOn g f A ∧ ∀ z, g z ∈ U := by
  have hs : (range f ∩ Uᶜ).Finite :=
    ((isCompact_range hf).inter_right ho.isClosed_compl).finite (hd.mono inter_subset_right)
  apply finite hu ho hd he ha hs inter_subset_right hf hm
  intro z
  exact or_iff_not_imp_left.mpr fun h ↦ ⟨mem_range_self _, h⟩

end Punctures

end TopologyByExample.LineBridges
