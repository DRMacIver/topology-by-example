/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteTracks.Avoid
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Separating a finite family of squares relative to a closed set

Insert the squares one at a time. Each new square avoids the previous
ones by successive perturbations, each small enough to preserve all
previous avoidance conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Tracks

local notation "V" => Fin 3 → ℝ
local notation "D" => I × I

variable {ι X : Type} [MetricSpace X] {C : Set (D)}

private theorem avoid_finite {e : V → X} (he : IsOpenEmbedding e) (hC : IsClosed C)
    (F : C(D, V)) (H : ι → C(D, X)) (s : Finset ι)
    (h : ∀ i ∈ s, ∀ p ∈ C, e (F p) ≠ H i p) :
    ∃ G : C(D, V), EqOn G F C ∧ ∀ i ∈ s, ∀ p, e (G p) ≠ H i p := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨F, fun _ _ ↦ rfl, by simp⟩
  | @insert i s _ ih =>
    obtain ⟨G, hG, hg⟩ := ih (fun j hj ↦ h j (Finset.mem_insert_of_mem hj))
    have hu : ∀ᶠ v in 𝓝 (0 : V), ∀ j ∈ s, ∀ p ∈ (univ : Set (D)), e (G p + v) ≠ H j p :=
      (eventually_all_finset s).mpr fun j hj ↦ safe_near he isCompact_univ
        (fun p _ ↦ hg j hj p)
    obtain ⟨ε, hε, hd⟩ := Metric.mem_nhds_iff.mp hu
    have hi : ∀ p ∈ C, e (G p) ≠ H i p := by
      intro p hp
      rw [hG hp]
      exact h i (Finset.mem_insert_self _ _) p hp
    obtain ⟨K, hK, hk, hki⟩ := avoid_one he hC hi hε
    refine ⟨K, hK.trans hG, ?_⟩
    intro j hj p
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact hki p
    have ht := hd (mem_ball_zero_iff.mpr (show ‖K p - G p‖ < ε by
      rw [← dist_eq_norm]; exact hk p)) j hj p trivial
    rwa [add_sub_cancel] at ht

/-- Separate finitely many squares at equal parameters while preserving their
coordinates on any closed subset where they are already separated. Each square
may be given in a different three-dimensional chart. -/
theorem separate [Finite ι] {e : ι → V → X} (he : ∀ i, IsOpenEmbedding (e i))
    (hC : IsClosed C) (F : ι → C(D, V))
    (h : ∀ i j, i ≠ j → ∀ p ∈ C, e i (F i p) ≠ e j (F j p)) :
    ∃ G : ι → C(D, V), (∀ i, EqOn (G i) (F i) C) ∧
      ∀ i j, i ≠ j → ∀ p, e i (G i p) ≠ e j (G j p) := by
  classical
  have hs (s : Finset ι) : ∃ G : ι → C(D, V), (∀ i, EqOn (G i) (F i) C) ∧
      ∀ i ∈ s, ∀ j ∈ s, i ≠ j → ∀ p, e i (G i p) ≠ e j (G j p) := by
    induction s using Finset.induction_on with
    | empty => exact ⟨F, fun _ ↦ fun _ _ ↦ rfl, by simp⟩
    | @insert i s hi ih =>
      obtain ⟨G, hG, hg⟩ := ih
      let H (j : ι) : C(D, X) := ⟨fun p ↦ e j (G j p), (he j).continuous.comp (G j).continuous⟩
      have hjs (j : ι) (hj : j ∈ s) : j ≠ i := fun h ↦ hi (h ▸ hj)
      have ha (j : ι) (hj : j ∈ s) (p : D) (hp : p ∈ C) : e i (F i p) ≠ H j p := by
        change e i (F i p) ≠ e j (G j p)
        rw [hG j hp]
        exact h i j (hjs j hj).symm p hp
      obtain ⟨K, hK, hk⟩ := avoid_finite (he i) hC (F i) H s ha
      refine ⟨update G i K, fun j ↦ ?_, ?_⟩
      · by_cases hji : j = i
        · subst j
          rwa [update_self]
        rw [update_of_ne hji]
        exact hG j
      intro j hj k hkk hjk p
      rcases Finset.mem_insert.mp hj with rfl | hj₀
      · rw [update_self, update_of_ne hjk.symm]
        exact hk _ ((Finset.mem_insert.mp hkk).resolve_left hjk.symm) p
      rw [update_of_ne (hjs j hj₀)]
      rcases Finset.mem_insert.mp hkk with rfl | hkk
      · rw [update_self]
        exact (hk _ hj₀ p).symm
      rw [update_of_ne (hjs k hkk)]
      exact hg j hj₀ k hkk hjk p
  let := Fintype.ofFinite ι
  obtain ⟨G, hG, hg⟩ := hs Finset.univ
  exact ⟨G, hG, fun i j ↦ hg i (Finset.mem_univ _) j (Finset.mem_univ _)⟩

assert_standard_axioms separate

end TopologyByExample.FixedPointIndex.Tracks
