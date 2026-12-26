/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Topology.Semicontinuity.Hemicontinuity
public import Mathlib.Topology.UniformSpace.UniformApproximation

/-!
# From uniform approximate selections to exact selections

If all nonempty convex-valued lower hemicontinuous maps admit
continuous selections up to a uniform error, the same holds with
zero error for closed values in a complete target. At each step
restrict the original map to an open ball about the preceding
approximation. A geometric error bound forces uniform convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Filter Topology

namespace TopologyByExample.Banach

/-- Uniform approximation property for selections of lower
hemicontinuous convex-valued maps. -/
def HasApproximateSelections (X E : Type*) [TopologicalSpace X]
    [NormedAddCommGroup E] [NormedSpace ℝ E] : Prop :=
  ∀ F : X → Set E, LowerHemicontinuous F → (∀ x, Convex ℝ (F x)) →
    (∀ x, (F x).Nonempty) → ∀ ε : ℝ, 0 < ε →
      ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ thickening ε (F x)

namespace HasApproximateSelections

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {F : X → Set E}

/-- Improve a continuous approximate selection with control of the displacement. -/
theorem refine (h : HasApproximateSelections X E) (hF : LowerHemicontinuous F)
    (hcv : ∀ x, Convex ℝ (F x)) {g : X → E} (hg : Continuous g)
    {r ε : ℝ} (hr : ∀ x, g x ∈ thickening r (F x)) (hε : 0 < ε) :
    ∃ u : X → E, Continuous u ∧ (∀ x, u x ∈ thickening ε (F x)) ∧
      ∀ x, dist (g x) (u x) < r + ε := by
  have ho : HasOpenCGraph (fun x ↦ ball (g x) r) :=
    isOpen_lt (continuous_snd.dist (hg.comp continuous_fst)) continuous_const
  have hne (x : X) : (F x ∩ ball (g x) r).Nonempty := by
    obtain ⟨y, hy, hd⟩ := mem_thickening_iff.mp (hr x)
    exact ⟨y, hy, (dist_comm _ _).trans_lt hd⟩
  obtain ⟨u, hu, hm⟩ := h _ (hF.inter_hasOpenCGraph ho)
    (fun x ↦ (hcv x).inter (convex_ball _ _)) hne ε hε
  refine ⟨u, hu, ?_, ?_⟩
  · intro x
    obtain ⟨y, ⟨hy, _⟩, hd⟩ := mem_thickening_iff.mp (hm x)
    exact mem_thickening_iff.mpr ⟨y, hy, hd⟩
  · intro x
    obtain ⟨y, ⟨_, hy⟩, hd⟩ := mem_thickening_iff.mp (hm x)
    exact (dist_triangle (g x) y (u x)).trans_lt
      (add_lt_add ((dist_comm _ _).trans_lt hy) ((dist_comm _ _).trans_lt hd))

/-- A sequence of approximate selections with geometric errors and
geometrically decreasing displacements. -/
theorem exists_sequence (h : HasApproximateSelections X E) (hF : LowerHemicontinuous F)
    (hcv : ∀ x, Convex ℝ (F x)) (hne : ∀ x, (F x).Nonempty) :
    ∃ g : ℕ → X → E, (∀ n, Continuous (g n)) ∧
      (∀ n x, g n x ∈ thickening ((1 / 2 : ℝ) ^ n) (F x)) ∧
      ∀ x n, dist (g n x) (g (n + 1) x) ≤ (3 / 2) * (1 / 2 : ℝ) ^ n := by
  let r (n : ℕ) := (1 / 2 : ℝ) ^ n
  have hr (n : ℕ) : 0 < r n := by unfold r; positivity
  let A (n : ℕ) := {g : X → E // Continuous g ∧ ∀ x, g x ∈ thickening (r n) (F x)}
  obtain ⟨g₀, hg₀⟩ := h _ hF hcv hne _ (hr 0)
  have hstep (n : ℕ) (u : A n) :
      ∃ v : A (n + 1), ∀ x, dist (u.val x) (v.val x) ≤ (3 / 2) * r n := by
    obtain ⟨v, hv, hm, hd⟩ := h.refine hF hcv u.property.1 u.property.2 (hr (n + 1))
    refine ⟨⟨v, hv, hm⟩, fun x ↦ (hd x).le.trans ?_⟩
    unfold r
    rw [pow_succ]
    linarith
  choose step hs using hstep
  let g (n : ℕ) : A n := Nat.rec (motive := A) ⟨g₀, hg₀⟩ step n
  exact ⟨fun n ↦ (g n).val, fun n ↦ (g n).property.1, fun n ↦ (g n).property.2,
    fun x n ↦ hs n (g n) x⟩

/-- Uniform approximate selections imply exact selections of maps
with closed values in a Banach space. -/
theorem exists_continuous_selection [CompleteSpace E] (h : HasApproximateSelections X E)
    (hF : LowerHemicontinuous F) (hcv : ∀ x, Convex ℝ (F x))
    (hne : ∀ x, (F x).Nonempty) (hcl : ∀ x, IsClosed (F x)) :
    ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ F x := by
  obtain ⟨g, hg, hm, hd⟩ := h.exists_sequence hF hcv hne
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
  rw [← (hcl x).closure_eq, Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨n, hn, hn'⟩ := ((hp.eventually (gt_mem_nhds (half_pos hε))).and
    (Metric.tendstoUniformly_iff.mp hu _ (half_pos hε))).exists
  obtain ⟨y, hy, hxy⟩ := mem_thickening_iff.mp (hm n x)
  refine ⟨y, hy, (dist_triangle _ (g n x) _).trans_lt ?_⟩
  exact (add_lt_add (hn' x) (hxy.trans hn)).trans_eq (add_halves ε)

end HasApproximateSelections

end TopologyByExample.Banach
