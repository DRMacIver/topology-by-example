/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CompactHausdorffCore
import Mathlib.Topology.Separation.PerfectlyNormal
import Mathlib.Topology.Metrizable.Basic

/-!
# Convergent sequences in functionally Hausdorff F-spaces

For two disjoint subsequences, countably many functions distinguish their values
from the opposite subsequence and its limit. Pulling back zero sets from a metric
space then contradicts disjointness of cozero closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.ForbiddenTriples

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem separateSequence (h : FunctionallyHausdorffSpace X) (s : ℕ → X)
    (K : Set X) (hc : K.Countable) (hk : IsCompact K) (hs : ∀ n, s n ∉ K) :
    ∃ f : X → ℝ, Continuous f ∧ (∀ x ∈ K, f x = 0) ∧ ∀ n, f (s n) ≠ 0 := by
  have := hc.to_subtype
  choose g hg using fun p : ℕ × K ↦ functionallyHausdorffSpace_iff_real.mp h (s p.1) p.2.val
    (fun he ↦ hs p.1 (he.symm ▸ p.2.property))
  let q : X → (ℕ × K → ℝ) := fun x i ↦ g i x
  have hq : Continuous q := continuous_pi fun i ↦ (g i).continuous
  let _ : MetricSpace (ℕ × K → ℝ) := metrizableSpaceMetric _
  obtain ⟨f, hf, he⟩ := isZeroSet_of_closed_perfectlyNormal (hk.image hq).isClosed
  refine ⟨f ∘ q, hf.comp hq, fun x hx ↦ ?_, fun n hn ↦ ?_⟩
  · exact (show q x ∈ f ⁻¹' {0} by rw [he]; exact mem_image_of_mem _ hx)
  · have hm : q (s n) ∈ f ⁻¹' {0} := hn
    rw [he] at hm
    obtain ⟨y, hy, hyq⟩ := hm
    exact hg (n, ⟨y, hy⟩) (congrFun hyq.symm _)

private theorem disjointSequences (h : FunctionallyHausdorffSpace X) (hF : FSpace X)
    (a b : ℕ → X) (x : X) (ha : Tendsto a atTop (𝓝 x)) (hb : Tendsto b atTop (𝓝 x))
    (hax : ∀ n, a n ≠ x) (hbx : ∀ n, b n ≠ x) (hab : ∀ m n, a m ≠ b n) : False := by
  obtain ⟨f, hf, hfb, hfa⟩ := separateSequence h a (insert x (range b))
    ((countable_range b).insert x) hb.isCompact_insert_range (by
      rintro n (hx | ⟨m, hm⟩)
      · exact hax n hx
      · exact hab n m hm.symm)
  obtain ⟨g, hg, hga, hgb⟩ := separateSequence h b (insert x (range a))
    ((countable_range a).insert x) ha.isCompact_insert_range (by
      rintro n (hx | ⟨m, hm⟩)
      · exact hbx n hx
      · exact hab m n hm)
  let u : C(X, ℝ) := ⟨fun y ↦ max (|f y| - |g y|) 0, (hf.abs.sub hg.abs).max continuous_const⟩
  let v : C(X, ℝ) := ⟨fun y ↦ max (|g y| - |f y|) 0, (hg.abs.sub hf.abs).max continuous_const⟩
  have hd : Disjoint {y | u y ≠ 0} {y | v y ≠ 0} := by
    apply disjoint_left.mpr
    intro y hu hv
    rcases le_total |f y| |g y| with hle | hle
    · exact hu (max_eq_right (sub_nonpos.mpr hle))
    · exact hv (max_eq_right (sub_nonpos.mpr hle))
  refine disjoint_left.mp (hF.out u v hd) (show x ∈ closure {y | u y ≠ 0} from ?_) ?_
  · apply mem_closure_of_tendsto ha
    refine Eventually.of_forall fun n ↦ ?_
    change max (|f (a n)| - |g (a n)|) 0 ≠ 0
    rw [hga _ (.inr (mem_range_self n)), abs_zero, sub_zero, max_eq_left (abs_nonneg _)]
    exact (abs_pos.mpr (hfa n)).ne'
  · apply mem_closure_of_tendsto hb
    refine Eventually.of_forall fun n ↦ ?_
    change max (|g (b n)| - |f (b n)|) 0 ≠ 0
    rw [hfb _ (.inr (mem_range_self n)), abs_zero, sub_zero, max_eq_left (abs_nonneg _)]
    exact (abs_pos.mpr (hgb n)).ne'

/-- Functional separation suffices to rule out nontrivial sequences in F-spaces. -/
theorem f1_1 (X : Type u) [TopologicalSpace X] (h : FunctionallyHausdorffSpace X)
    (hF : FSpace X) (hn : ¬SequentiallyDiscreteSpace X) : False := by
  have : T1Space X := by
    constructor
    intro x
    apply isClosed_of_closure_subset
    intro y hy
    by_contra hne
    obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp h y x hne
    exact hf (closure_minimal (singleton_subset_iff.mpr rfl)
      (isClosed_singleton.preimage f.continuous) hy)
  apply hn
  apply CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
  rintro ⟨⟨f, x, hi, ht⟩⟩
  obtain ⟨N, hN⟩ : ∃ N : ℕ, ∀ n ≥ N, f n ≠ x := by
    by_cases hex : ∃ n, f n = x
    · obtain ⟨m, rfl⟩ := hex
      exact ⟨m + 1, fun n hn he ↦ (Nat.ne_of_lt hn) (hi he).symm⟩
    · exact ⟨0, fun n _ he ↦ hex ⟨n, he⟩⟩
  apply disjointSequences h hF (fun n ↦ f (N + 2 * n)) (fun n ↦ f (N + 2 * n + 1)) x
  · exact ht.comp (tendsto_atTop_mono (fun n ↦ by dsimp; omega) tendsto_id)
  · exact ht.comp (tendsto_atTop_mono (fun n ↦ by dsimp; omega) tendsto_id)
  · exact fun n ↦ hN _ (by omega)
  · exact fun n ↦ hN _ (by omega)
  · exact fun m n he ↦ by have := hi he; omega

end TopologyByExample.ForbiddenTriples
