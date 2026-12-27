/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Limit
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Topology.Semicontinuity.Hemicontinuity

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

open Set Metric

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

/-- The uniform approximation property gives refinements without any
additional constraint on the approximate selections. -/
theorem hasSelectionRefinement (h : HasApproximateSelections X E)
    (hF : LowerHemicontinuous F) (hcv : ∀ x, Convex ℝ (F x))
    (hne : ∀ x, (F x).Nonempty) : HasSelectionRefinement F (fun _ ↦ True) := by
  apply HasSelectionRefinement.of_inter_ball
  · intro ε hε
    obtain ⟨g, hg, hm⟩ := h _ hF hcv hne ε hε
    exact ⟨g, hg, hm, trivial⟩
  intro g hg r ε hr _ hε
  have ho : HasOpenCGraph (fun x ↦ ball (g x) r) :=
    isOpen_lt (continuous_snd.dist (hg.comp continuous_fst)) continuous_const
  have hhit (x : X) : (F x ∩ ball (g x) r).Nonempty := by
    obtain ⟨y, hy, hd⟩ := mem_thickening_iff.mp (hr x)
    exact ⟨y, hy, (dist_comm _ _).trans_lt hd⟩
  obtain ⟨u, hu, hm⟩ := h _ (hF.inter_hasOpenCGraph ho)
    (fun x ↦ (hcv x).inter (convex_ball _ _)) hhit ε hε
  exact ⟨u, hu, hm, trivial⟩

/-- Improve a continuous approximate selection with control of the displacement. -/
theorem refine (h : HasApproximateSelections X E) (hF : LowerHemicontinuous F)
    (hcv : ∀ x, Convex ℝ (F x)) {g : X → E} (hg : Continuous g)
    {r ε : ℝ} (hr : ∀ x, g x ∈ thickening r (F x)) (hε : 0 < ε) :
    ∃ u : X → E, Continuous u ∧ (∀ x, u x ∈ thickening ε (F x)) ∧
      ∀ x, dist (g x) (u x) < r + ε := by
  have hne (x : X) : (F x).Nonempty := by
    obtain ⟨y, hy, _⟩ := mem_thickening_iff.mp (hr x)
    exact ⟨y, hy⟩
  obtain ⟨u, hu, hm, _, hd⟩ :=
    (h.hasSelectionRefinement hF hcv hne).improve hg hr trivial hε
  exact ⟨u, hu, hm, hd⟩

/-- A sequence of approximate selections with geometric errors and
geometrically decreasing displacements. -/
theorem exists_sequence (h : HasApproximateSelections X E) (hF : LowerHemicontinuous F)
    (hcv : ∀ x, Convex ℝ (F x)) (hne : ∀ x, (F x).Nonempty) :
    ∃ g : ℕ → X → E, (∀ n, Continuous (g n)) ∧
      (∀ n x, g n x ∈ thickening ((1 / 2 : ℝ) ^ n) (F x)) ∧
      ∀ x n, dist (g n x) (g (n + 1) x) ≤ (3 / 2) * (1 / 2 : ℝ) ^ n :=
  (h.hasSelectionRefinement hF hcv hne).exists_sequence

/-- Uniform approximate selections imply exact selections of maps
with closed values in a Banach space. -/
theorem exists_continuous_selection [CompleteSpace E] (h : HasApproximateSelections X E)
    (hF : LowerHemicontinuous F) (hcv : ∀ x, Convex ℝ (F x))
    (hne : ∀ x, (F x).Nonempty) (hcl : ∀ x, IsClosed (F x)) :
    ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ F x :=
  (h.hasSelectionRefinement hF hcv hne).exists_continuous_selection hcl

end HasApproximateSelections

end TopologyByExample.Banach
