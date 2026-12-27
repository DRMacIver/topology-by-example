/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# The part off the rational grid

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.CDHBernstein

variable {X : Type} [TopologicalSpace X]

/-- A real coordinate which never takes rational values has arbitrarily
small clopen tests around each value. -/
theorem coordinate {f : X → ℝ} (hf : Continuous f) (ha : ∀ x q, f x ≠ (q : ℚ))
    (x : X) {ε : ℝ} (he : 0 < ε) :
    ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ ∀ y ∈ U, dist (f y) (f x) < ε := by
  obtain ⟨a, hal, ha'⟩ := exists_rat_btwn (sub_lt_self (f x) he)
  obtain ⟨b, hb', hbu⟩ := exists_rat_btwn (lt_add_of_pos_right (f x) he)
  have h : f ⁻¹' Ioo (a : ℝ) b = f ⁻¹' Icc (a : ℝ) b := by
    refine Subset.antisymm (preimage_mono Ioo_subset_Icc_self) ?_
    exact fun y hy ↦ ⟨lt_of_le_of_ne hy.1 (ha y a).symm, lt_of_le_of_ne hy.2 (ha y b)⟩
  refine ⟨f ⁻¹' Ioo (a : ℝ) b, ⟨?_, isOpen_Ioo.preimage hf⟩, ⟨ha', hb'⟩, fun y hy ↦ ?_⟩
  · rw [h]
    exact isClosed_Icc.preimage hf
  rw [Real.dist_eq, abs_lt]
  change (a : ℝ) < f y ∧ f y < b at hy
  constructor <;> linarith

/-- A planar subspace missing all horizontal and vertical rational
lines has a clopen base. -/
theorem off_grid {f : X → ℝ × ℝ} (hf : IsEmbedding f)
    (ha : ∀ x q, (f x).1 ≠ (q : ℚ)) (hb : ∀ x q, (f x).2 ≠ (q : ℚ)) :
    ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ↦ IsClopen.isOpen) ?_
  intro x W hx hw
  obtain ⟨O, ho, rfl⟩ := hf.isInducing.isOpen_iff.mp hw
  obtain ⟨ε, he, hball⟩ := Metric.isOpen_iff.mp ho _ hx
  obtain ⟨A, hA, hax, hA'⟩ := coordinate hf.continuous.fst ha x he
  obtain ⟨B, hB, hbx, hB'⟩ := coordinate hf.continuous.snd hb x he
  refine ⟨A ∩ B, hA.inter hB, ⟨hax, hbx⟩, fun y hy ↦ hball ?_⟩
  rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
  exact ⟨hA' y hy.1, hB' y hy.2⟩

end TopologyByExample.CDHBernstein
