/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Cover
public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Split
public import TopologyByExample.OpenProblems.Resolved.Malykhin.Principle
import Mathlib.Basic.Denumerable

/-!
# Malykhin's problem from the ideal dichotomy

A nonmetrizable countable Fréchet–Urysohn group would provide all the
data forbidden by the ideal dichotomy. Transfer the ideal of nowhere
dense sets, the complements of neighbourhoods and the convergent sets to
the natural numbers along an enumeration of the group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

open Set Filter Topology TopologicalSpace Function

namespace Nowhere

variable {G : Type} [Group G] [TopologicalSpace G] [Countable G]
  [IsTopologicalGroup G] [T2Space G] [FrechetUrysohnSpace G]

/-- Transport the obstruction to the natural numbers. -/
theorem obstruction (hm : ¬ MetrizableSpace G) (e : ℕ ≃ G) {g : G} (hg : g ≠ 1) :
    Obstruction {X | IsNowhereDense (e '' X)} {d | (e '' d)ᶜ ∈ 𝓝 (1 : G)}
      {c | Converges 1 (e '' c)} (fun a b ↦ e.symm (twist g (e a) (e b))) where
  proper := by
    change ¬ IsNowhereDense (e '' univ)
    simp [image_univ, e.surjective.range_eq, IsNowhereDense]
  small X hx := finite hm (hx.image e)
  lower X hx Y h := IsNowhereDense.mono (image_mono h) hx
  union X hx Y hy := by
    change IsNowhereDense (e '' (X ∪ Y))
    rw [image_union]
    exact IsNowhereDense.union hx hy
  tests X hx F hf := by
    obtain ⟨E, he, ht⟩ := tests (singleton hm) (X := e '' X) hx
      (fun j ↦ e '' F j) hf
    refine ⟨fun i ↦ e ⁻¹' E i, fun i ↦ ⟨?_, ?_, fun j ↦ ?_⟩, fun Y hy ↦ ?_⟩
    · rw [← infinite_image_iff e.injective.injOn, image_preimage_eq _ e.surjective]
      exact (he i).1
    · intro a ha
      obtain ⟨b, hb, heq⟩ := (he i).2.1 (show e a ∈ E i from ha)
      exact e.injective heq ▸ hb
    · rw [← finite_image_iff e.injective.injOn, image_preimage_inter]
      exact (he i).2.2 j
    · obtain ⟨i, hi⟩ := ht (e '' Y) hy
      exact ⟨i, (finite_image_iff e.injective.injOn).mp (by rwa [image_preimage_inter])⟩
  split X := by
    obtain ⟨d, hd, hx⟩ := split hm fun i ↦ e '' X i
    refine ⟨e ⁻¹' d, ?_, fun i hi ↦ ?_⟩
    · change (e '' (e ⁻¹' d))ᶜ ∈ 𝓝 (1 : G)
      rwa [image_preimage_eq _ e.surjective]
    · change ¬ IsNowhereDense (e '' (X i ∩ e ⁻¹' d))
      rw [image_inter_preimage]
      exact hx i hi
  cover R hr := by
    let S := fun i a b ↦ R i (e.symm a) (e.symm b)
    have hs : ∀ i a b, a ≠ 1 → S i a b ∨ S i a (a * b⁻¹) := by
      intro i a b ha
      simpa only [S, e.apply_symm_apply, twist_of_ne g b ha] using hr i (e.symm a) (e.symm b)
    obtain ⟨c, hc, ht⟩ := cover (singleton hm) S hs
    refine ⟨e ⁻¹' c, ?_, fun i m ht' ↦ ?_⟩
    · change Converges 1 (e '' (e ⁻¹' c))
      rwa [image_preimage_eq _ e.surjective]
    · apply ht i _ ((finite_le_nat m).image e)
      refine IsNowhereDense.mono ?_ ht'
      rintro a ⟨b, hb, hbm, hr⟩
      exact ⟨e.symm a, ⟨e.symm b, show e (e.symm b) ∈ c by simpa,
        lt_of_not_ge fun hn ↦ hbm ⟨_, hn, e.apply_symm_apply b⟩, hr⟩, e.apply_symm_apply a⟩
  orthogonal c hc d hd := by
    rw [← finite_image_iff e.injective.injOn, image_inter e.injective]
    exact (hc _ hd).subset fun _ h ↦ ⟨h.1, fun ha ↦ ha h.2⟩
  extract A := by
    rcases extract hg (e '' A) with ⟨d, hd, h⟩ | ⟨c, hc, hi⟩
    · refine .inl ⟨e ⁻¹' d, ?_, fun a ha b ↦ ?_⟩
      · change (e '' (e ⁻¹' d))ᶜ ∈ 𝓝 (1 : G)
        rwa [image_preimage_eq _ e.surjective]
      · simpa only [mem_preimage, e.apply_symm_apply] using h _ (mem_image_of_mem e ha) (e b)
    · refine .inr ⟨e ⁻¹' c, ?_, ?_⟩
      · change Converges 1 (e '' (e ⁻¹' c))
        rwa [image_preimage_eq _ e.surjective]
      · rwa [← infinite_image_iff e.injective.injOn, image_preimage_inter]

end Nowhere

/-- The ideal dichotomy implies that every countable Hausdorff
Fréchet–Urysohn group is metrizable. -/
theorem Dichotomy.malykhin (h : Dichotomy) : Malykhin := by
  intro G _ _ _ _ _ _
  by_contra hm
  have : Infinite G := infinite_univ_iff.mp fun hf ↦ by
    simpa [IsNowhereDense] using Nowhere.finite hm hf
  obtain ⟨e⟩ : Nonempty (ℕ ≃ G) := inferInstance
  obtain ⟨g, hg⟩ := exists_ne (1 : G)
  exact h _ _ _ _ (Nowhere.obstruction hm e hg)

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
