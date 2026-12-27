/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5RestorationNormalization

/-!
# Infinite traces on a dispersion set after one puncture

All nontrivial connected subspaces having finite trace on a fixed dispersion
set share one dispersion point. Removing it makes every remaining nontrivial
connected trace infinite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace
open TopologyByExample.Conj5Restoration

namespace TopologyByExample.Conj5PerfectCore

variable {X : Type*} [TopologicalSpace X] [T1Space X] [BiconnectedSpace X]

omit [T1Space X] [BiconnectedSpace X] in
/-- A finite trace on a dispersion set makes the traced subspace small. -/
theorem small_of_finite_trace {D C : Set X} (hD : IsTotallyDisconnected Dᶜ)
    (hC : (C ∩ D).Finite) : Conj5Restoration.Small C := by
  refine ⟨C ∩ D, hC, totallyDisconnected_mono hD ?_⟩
  exact fun x hx hd ↦ hx.2 ⟨hx.1, hd⟩

/-- After deleting at most one point, every nontrivial connected subset has infinite
trace on any prescribed dispersion set. -/
theorem exists_one_puncture_infinite_traces {D : Set X} (hD : IsTotallyDisconnected Dᶜ) :
    ∃ F : Set X, F.Subsingleton ∧
      ∀ C : Set X, C ⊆ Fᶜ → IsPreconnected C → C.Nontrivial → (C ∩ D).Infinite := by
  classical
  by_cases hall : ∀ C : Set X, IsPreconnected C → C.Nontrivial → (C ∩ D).Infinite
  · exact ⟨∅, subsingleton_empty, fun C _ hc hn ↦ hall C hc hn⟩
  push Not at hall
  obtain ⟨C, hCc, hCn, hCf⟩ := hall
  obtain ⟨p, hpC, hp⟩ := (hasDispersionPoint_iff_exists hCc).mp
    (hasDispersionPoint_of_small hCc hCn (small_of_finite_trace hD hCf))
  refine ⟨{p}, subsingleton_singleton, ?_⟩
  intro E hEp hEc hEn hEf
  have hCEc : IsPreconnected (C ∪ E) :=
    IsPreconnected.union' (nonempty_inter_of_preconnected_nontrivial hCc hEc hCn hEn) hCc hEc
  have hCEf : ((C ∪ E) ∩ D).Finite := by
    rw [union_inter_distrib_right]
    exact hCf.union hEf
  obtain ⟨q, _, hq⟩ := (hasDispersionPoint_iff_exists hCEc).mp
    (hasDispersionPoint_of_small hCEc (hCn.mono subset_union_left) (small_of_finite_trace hD hCEf))
  have hqC := dispersionPoint_mem_of_nontrivial hq subset_union_left hCc hCn
  have hpq : p = q := dispersionPoint_unique_in hCc hCn hpC hqC hp
    (totallyDisconnected_mono hq (sdiff_subset_sdiff_left subset_union_left))
  have hqE := dispersionPoint_mem_of_nontrivial hq subset_union_right hEc hEn
  exact hEp hqE hpq.symm

omit [T1Space X] [BiconnectedSpace X] in
/-- Injectivity on an infinitely met core forces every fiber in the normalized subspace
to be totally disconnected. -/
theorem totallyDisconnected_fibers_of_infinite_traces {Y D : Set X}
    (htrace : ∀ C : Set X, C ⊆ Y → IsPreconnected C → C.Nontrivial → (C ∩ D).Infinite)
    {f : X → ℝ} (hfi : InjOn f D) (y : ℝ) :
    IsTotallyDisconnected (Y ∩ f ⁻¹' {y}) := by
  intro C hC hCc
  by_contra hn
  have hCn := Set.not_subsingleton_iff.mp hn
  apply htrace C (hC.trans inter_subset_left) hCc hCn
  apply Set.Subsingleton.finite
  intro x hx z hz
  exact hfi hx.2 hz.2 ((hC hx.1).2.trans (hC hz.1).2.symm)

end TopologyByExample.Conj5PerfectCore
