/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Connected.Clopen

/-!
# Fine walks through finite sets

In a connected metric space a finite set can be visited in a walk of arbitrarily
small mesh. Repeating the last point lets us take the number of steps odd.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HISpanZero

variable {X : Type*} [MetricSpace X]

private def Ends (T : Set X) (δ : ℝ) : Set X :=
  {y | ∃ (n : ℕ) (z : ℕ → X), n % 2 = 1 ∧
    (∀ i, dist (z i) (z (i + 1)) < δ) ∧ (∀ x ∈ T, ∃ i ≤ n, z i = x) ∧ z n = y}

private theorem extend {T : Set X} {δ : ℝ} (hd : 0 < δ) {x y : X}
    (h : x ∈ Ends T δ) (hxy : dist x y < δ) : y ∈ Ends T δ := by
  obtain ⟨n, z, ho, hs, ht, rfl⟩ := h
  let w i := if i ≤ n then z i else y
  refine ⟨n + 2, w, by omega, ?_, ?_, by simp [w]⟩
  · intro i
    rcases lt_trichotomy i n with h | rfl | h
    · simpa [w, h.le, h] using hs i
    · simpa [w] using hxy
    · simp [w, h.not_ge, show ¬ i + 1 ≤ n by omega, hd]
  · intro x hx
    obtain ⟨i, hi, he⟩ := ht x hx
    exact ⟨i, by omega, by simpa only [w, ite_eq_left hi] using he⟩

/-- An odd number of steps, each shorter than δ, suffices to visit any prescribed
finite subset. The sequence is defined on all naturals to simplify indexing. -/
theorem exists_odd_walk [ConnectedSpace X] {δ : ℝ} (hd : 0 < δ)
    {T : Set X} (ht : T.Finite) :
    ∃ (n : ℕ) (z : ℕ → X), n % 2 = 1 ∧
      (∀ i, dist (z i) (z (i + 1)) < δ) ∧ ∀ x ∈ T, ∃ i ≤ n, z i = x := by
  induction T, ht using Set.Finite.induction_on with
  | empty =>
    obtain ⟨p⟩ := (inferInstance : Nonempty X)
    exact ⟨1, fun _ ↦ p, rfl, by simpa using hd, by simp⟩
  | @insert p T _ _ ih =>
    have hc : IsClopen (Ends T δ) := by
      constructor
      · apply isOpen_compl_iff.mp
        refine Metric.isOpen_iff.mpr fun x hx ↦ ⟨δ, hd, ?_⟩
        intro y hy h
        exact hx (extend hd h (Metric.mem_ball.mp hy))
      · refine Metric.isOpen_iff.mpr fun x hx ↦ ⟨δ, hd, ?_⟩
        intro y hy
        exact extend hd hx ((dist_comm x y).trans_lt (Metric.mem_ball.mp hy))
    obtain ⟨n, z, ho, hs, hv⟩ := ih
    have he : Ends T δ = univ := hc.eq_univ ⟨z n, n, z, ho, hs, hv, rfl⟩
    obtain ⟨m, w, hm, hw, ht', hp⟩ := show p ∈ Ends T δ from he.ge (mem_univ _)
    refine ⟨m, w, hm, hw, ?_⟩
    rintro x (rfl | h)
    · exact ⟨m, le_rfl, hp⟩
    · exact ht' x h

end TopologyByExample.HISpanZero
