/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.MetricSpace.Thickening
public import Mathlib.Topology.UniformSpace.UniformApproximation

/-!
# Uniform limits of controlled approximate selections

Refinement may require extra conditions on the approximations, such
as staying strictly inside balls of varying radius. Once an initial
approximation and a refinement step preserve those conditions, a
geometric sequence of errors gives a continuous selection of the
fibrewise closures in a complete metric space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Filter Topology

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [MetricSpace E] {F : X → Set E}
  {P : (X → E) → Prop}

/-- A family of continuous approximate selections that can be refined
at will, preserving the additional condition `P`. -/
structure HasSelectionRefinement (F : X → Set E) (P : (X → E) → Prop) : Prop where
  /-- Initial approximations exist to every positive accuracy. -/
  initial : ∀ ε : ℝ, 0 < ε → ∃ g : X → E, Continuous g ∧
    (∀ x, g x ∈ thickening ε (F x)) ∧ P g
  /-- Refinement controls the movement by the sum of the two errors. -/
  improve : ∀ {g : X → E}, Continuous g → ∀ {r ε : ℝ},
    (∀ x, g x ∈ thickening r (F x)) → P g → 0 < ε →
    ∃ u : X → E, Continuous u ∧ (∀ x, u x ∈ thickening ε (F x)) ∧ P u ∧
      ∀ x, dist (g x) (u x) < r + ε

namespace HasSelectionRefinement

/-- Approximation inside the ball about a preceding selection supplies
the refinement step. -/
theorem of_inter_ball (hinit : ∀ ε : ℝ, 0 < ε → ∃ g : X → E, Continuous g ∧
      (∀ x, g x ∈ thickening ε (F x)) ∧ P g)
    (hstep : ∀ {g : X → E}, Continuous g → ∀ {r ε : ℝ},
      (∀ x, g x ∈ thickening r (F x)) → P g → 0 < ε →
      ∃ u : X → E, Continuous u ∧
        (∀ x, u x ∈ thickening ε (F x ∩ ball (g x) r)) ∧ P u) :
    HasSelectionRefinement F P := by
  refine ⟨hinit, ?_⟩
  intro g hg r ε hr hp hε
  obtain ⟨u, hu, hm, hp'⟩ := hstep hg hr hp hε
  refine ⟨u, hu, ?_, hp', ?_⟩
  · intro x
    obtain ⟨y, ⟨hy, _⟩, hd⟩ := mem_thickening_iff.mp (hm x)
    exact mem_thickening_iff.mpr ⟨y, hy, hd⟩
  · intro x
    obtain ⟨y, ⟨_, hy⟩, hd⟩ := mem_thickening_iff.mp (hm x)
    exact (dist_triangle (g x) y (u x)).trans_lt
      (add_lt_add ((dist_comm _ _).trans_lt hy) ((dist_comm _ _).trans_lt hd))

/-- A sequence of approximate selections with geometric errors and
geometrically decreasing displacements. -/
theorem exists_sequence (h : HasSelectionRefinement F P) :
    ∃ g : ℕ → X → E, (∀ n, Continuous (g n)) ∧
      (∀ n x, g n x ∈ thickening ((1 / 2 : ℝ) ^ n) (F x)) ∧
      ∀ x n, dist (g n x) (g (n + 1) x) ≤ (3 / 2) * (1 / 2 : ℝ) ^ n := by
  let r (n : ℕ) := (1 / 2 : ℝ) ^ n
  have hr (n : ℕ) : 0 < r n := by unfold r; positivity
  let A (n : ℕ) :=
    {g : X → E // Continuous g ∧ (∀ x, g x ∈ thickening (r n) (F x)) ∧ P g}
  obtain ⟨g₀, hg₀⟩ := h.initial _ (hr 0)
  have hstep (n : ℕ) (u : A n) :
      ∃ v : A (n + 1), ∀ x, dist (u.val x) (v.val x) ≤ (3 / 2) * r n := by
    obtain ⟨v, hv, hm, hp, hd⟩ :=
      h.improve u.property.1 u.property.2.1 u.property.2.2 (hr (n + 1))
    refine ⟨⟨v, hv, hm, hp⟩, fun x ↦ (hd x).le.trans ?_⟩
    unfold r
    rw [pow_succ]
    linarith
  choose step hs using hstep
  let g (n : ℕ) : A n := Nat.rec (motive := A) ⟨g₀, hg₀⟩ step n
  exact ⟨fun n ↦ (g n).val, fun n ↦ (g n).property.1, fun n ↦ (g n).property.2.1,
    fun x n ↦ hs n (g n) x⟩

variable [CompleteSpace E]

/-- Arbitrary refinements yield a selection of the closures. -/
theorem exists_selection_closure (h : HasSelectionRefinement F P) :
    ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ closure (F x) := by
  obtain ⟨g, hg, hm, hd⟩ := h.exists_sequence
  have hhalf : (1 / 2 : ℝ) < 1 := by norm_num
  choose f hf using fun x ↦ cauchySeq_tendsto_of_complete
    (cauchySeq_of_le_geometric (f := fun n ↦ g n x) _ _ hhalf (hd x))
  have hp := tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) hhalf
  have hu : TendstoUniformly g f atTop := by
    apply Metric.tendstoUniformly_iff.mpr
    intro ε hε
    filter_upwards [hp.eventually (gt_mem_nhds (show 0 < ε / 3 by positivity))] with n hn x
    rw [dist_comm]
    refine (dist_le_of_le_geometric_of_tendsto _ _ hhalf (hd x) (hf x) n).trans_lt ?_
    change (1 / 2 : ℝ) ^ n < ε / 3 at hn
    rw [div_lt_iff₀ (by norm_num)]
    linarith
  refine ⟨f, hu.continuous (Eventually.of_forall hg).frequently, fun x ↦ ?_⟩
  rw [Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨n, hn, hn'⟩ := ((hp.eventually (gt_mem_nhds (half_pos hε))).and
    (Metric.tendstoUniformly_iff.mp hu _ (half_pos hε))).exists
  obtain ⟨y, hy, hxy⟩ := mem_thickening_iff.mp (hm n x)
  refine ⟨y, hy, (dist_triangle _ (g n x) _).trans_lt ?_⟩
  exact (add_lt_add (hn' x) (hxy.trans hn)).trans_eq (add_halves ε)

/-- Arbitrary refinements yield an exact selection for closed values. -/
theorem exists_continuous_selection (h : HasSelectionRefinement F P)
    (hcl : ∀ x, IsClosed (F x)) : ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ F x := by
  obtain ⟨g, hg, hm⟩ := h.exists_selection_closure
  exact ⟨g, hg, fun x ↦ (hcl x).closure_eq ▸ hm x⟩

end HasSelectionRefinement

end TopologyByExample.Banach
