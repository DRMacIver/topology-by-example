/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Extract
public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Tests
public import TopologyByExample.OpenProblems.Resolved.Malykhin.Stronger
public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Cover
import Mathlib.Basic.Denumerable

/-!
# The index and extraction tests on a countable subgroup

Enumerate the subgroup and transfer its nowhere dense sets, complements
of neighborhoods of the identity and convergent sets to the natural numbers.
Sequentiality in the ambient group and avoidance of nowhere dense sets
in the subgroup suffice for the two tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

namespace OrderTwo

open Nowhere

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  [SequentialSpace G] {H : Subgroup G} [Countable H]

namespace Avoidance

variable (ha : Avoidance H)

include ha

/-- The three families on the subgroup supply the obstruction. -/
theorem obstruction (hm : ¬ MetrizableSpace H) (e : ℕ ≃ H) {g : H} (hg : g ≠ 1) :
    StrongObstruction {X | IsNowhereDense (e '' X)} {d | (e '' d)ᶜ ∈ 𝓝 (1 : H)}
      {c | Converges 1 (e '' c)} (fun a b ↦ e.symm (twist g (e a) (e b))) where
  proper := by
    change ¬ IsNowhereDense (e '' univ)
    simp [image_univ, e.surjective.range_eq, IsNowhereDense]
  small X hx := Nowhere.finite hm (hx.image e)
  lower X hx Y h := IsNowhereDense.mono (image_mono h) hx
  union X hx Y hy := by
    change IsNowhereDense (e '' (X ∪ Y))
    rw [image_union]
    exact IsNowhereDense.union hx hy
  tests X hx N hn hc := by
    have hsub : e '' X ⊆ ⋃ j, e '' N j := by rw [← image_iUnion]; exact image_mono hc
    obtain ⟨Z, hi, hz⟩ := ha.tests (X := e '' X) hx (fun j ↦ e '' N j) hn hsub
    refine ⟨Z, hi, fun Y hy ↦ ?_⟩
    obtain ⟨i, h⟩ := hz (e '' Y) hy
    refine ⟨i, h.subset fun j hj ↦ ⟨hj.1, fun h' ↦ hj.2 ?_⟩⟩
    obtain ⟨_, ⟨⟨k, hk, rfl⟩, hky⟩, l, hl, he⟩ := h'
    exact ⟨k, ⟨hk, fun h ↦ hky (mem_image_of_mem _ h)⟩, e.injective he ▸ hl⟩
  split X := by
    obtain ⟨d, hd', hx⟩ := Nowhere.split hm fun i ↦ e '' X i
    refine ⟨e ⁻¹' d, ?_, fun i hi ↦ ?_⟩
    · change (e '' (e ⁻¹' d))ᶜ ∈ 𝓝 (1 : H)
      rwa [image_preimage_eq _ e.surjective]
    · change ¬ IsNowhereDense (e '' (X i ∩ e ⁻¹' d))
      rw [image_inter_preimage]
      exact hx i hi
  cover R hr := by
    let S := fun i a b ↦ R i (e.symm a) (e.symm b)
    have hS : ∀ i a b, a ≠ 1 → S i a b ∨ S i a (a * b⁻¹) := by
      intro i a b ha
      simpa only [S, e.apply_symm_apply, twist_of_ne g b ha] using hr i (e.symm a) (e.symm b)
    obtain ⟨c, hc, ht⟩ := cover_of_avoid (ha.avoid_family) S hS
    refine ⟨e ⁻¹' c, ?_, fun i m ht' ↦ ?_⟩
    · change Converges 1 (e '' (e ⁻¹' c))
      rwa [image_preimage_eq _ e.surjective]
    · apply ht i _ ((finite_le_nat m).image e)
      refine IsNowhereDense.mono ?_ ht'
      rintro a ⟨b, hb, hbm, hr⟩
      exact ⟨e.symm a, ⟨e.symm b, show e (e.symm b) ∈ c by simpa,
        lt_of_not_ge fun h ↦ hbm ⟨_, h, e.apply_symm_apply b⟩, hr⟩, e.apply_symm_apply a⟩
  orthogonal c hc d hd' := by
    rw [← finite_image_iff e.injective.injOn, image_inter e.injective]
    exact (hc _ hd').subset fun _ h ↦ ⟨h.1, fun ha ↦ ha h.2⟩
  extract A := by
    rcases OrderTwo.extract hg (e '' A) with ⟨d, hd', h⟩ | ⟨E, he, ht⟩
    · refine .inl ⟨e ⁻¹' d, ?_, fun a ha b ↦ ?_⟩
      · change (e '' (e ⁻¹' d))ᶜ ∈ 𝓝 (1 : H)
        rwa [image_preimage_eq _ e.surjective]
      · simpa only [mem_preimage, e.apply_symm_apply] using h _ (mem_image_of_mem e ha) (e b)
    · refine .inr ⟨fun i ↦ e ⁻¹' E i, fun i ↦ ⟨?_, ?_⟩, fun d hd' ↦ ?_⟩
      · intro k hk
        obtain ⟨l, hl, h⟩ := (he i).1 (show e k ∈ E i from hk)
        exact e.injective h ▸ hl
      · rw [← infinite_image_iff e.injective.injOn, image_preimage_eq _ e.surjective]
        exact (he i).2
      · obtain ⟨i, hi⟩ := ht (e '' d) hd'
        exact ⟨i, (finite_image_iff e.injective.injOn).mp (by rwa [image_preimage_inter])⟩

/-- Under the stronger dichotomy a countable subgroup of a sequential group
is metrizable if it satisfies property (C). -/
theorem metrizable (h : StrongDichotomy) : MetrizableSpace H := by
  by_contra hn
  have : Infinite H := infinite_univ_iff.mp fun hf ↦ by
    simpa [IsNowhereDense] using Nowhere.finite hn hf
  obtain ⟨e⟩ : Nonempty (ℕ ≃ H) := inferInstance
  obtain ⟨g, hg⟩ := exists_ne (1 : H)
  exact h _ _ _ _ (ha.obstruction hn e hg)

end Avoidance

/-- The two-step witness supplies the required avoidance on a dense subgroup. -/
theorem Witness.metrizable (W : Witness H) (F : Coordinates G)
    (hs : HasFiniteSequentialOrderLe G 2) (hd : Dense (H : Set G)) (h : StrongDichotomy) :
    MetrizableSpace G := by
  have : MetrizableSpace H := (W.avoidance F hs hd).metrizable h
  exact metrizable_of_dense_subgroup H hd

end OrderTwo

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
