/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Cover.Constraints
public import TopologyByExample.Theorems.Banach.Selection.Cover.SingleObstacle
public import TopologyByExample.Theorems.Banach.Selection.Codimension

/-!
# Selections avoiding countably many obstacles on a C-space

Closed convex fields with no σ-compact values permit simultaneous
avoidance of countably many closed graphs with σ-compact fibers.
In particular, a field of closed infinite-dimensional subspaces
has a nowhere-zero continuous section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [ParacompactSpace X] [T2Space X]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- Avoid countably many closed obstacles with σ-compact fibers
inside the prescribed values, within any positive continuous error. -/
theorem HasHaverPropertyC.exists_near_selection_avoiding_sequence (hc : HasHaverPropertyC X)
    {H : X → Set E} (hu : LowerHemicontinuous H) (hcv : ∀ x, Convex ℝ (H x))
    (hcl : ∀ x, IsClosed (H x)) (hH : ∀ x, ¬ IsSigmaCompact (H x))
    {U : ℕ → X → Set E} (ho : ∀ n, HasOpenCGraph (U n))
    (hs : ∀ n x, IsSigmaCompact (H x \ U n x))
    {f : X → E} (hf : Continuous f) (hm : ∀ x, f x ∈ H x)
    {d : X → ℝ} (hd : Continuous d) (hp : ∀ x, 0 < d x) :
    ∃ g : X → E, Continuous g ∧ (∀ x, g x ∈ H x) ∧
      (∀ n x, g x ∈ U n x) ∧ ∀ x, dist (f x) (g x) < d x :=
  exists_near_selection_of_open_constraints hcl ho
    (fun n _ hf hm _ hd hp ↦ hc.exists_near_selection_avoiding hu hcv hcl hH
      (ho n) (hs n) hf hm hd hp) hf hm hd hp

variable {H : X → Submodule ℝ E}

/-- Infinite-dimensional closed subspaces admit a nowhere-zero
selection over any paracompact Hausdorff C-space. -/
theorem HasHaverPropertyC.exists_nonzero_selection (hc : HasHaverPropertyC X)
    (hu : LowerHemicontinuous fun x ↦ (H x : Set E))
    (hcl : ∀ x, IsClosed (H x : Set E)) (hi : ∀ x, ¬ FiniteDimensional ℝ (H x)) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ H x ∧ g x ≠ 0 := by
  let U (_ : X) := ({0} : Set E)ᶜ
  have ho : HasOpenCGraph U := HasOpenCGraph.const isClosed_singleton.isOpen_compl
  have hs (x) : IsSigmaCompact ((H x : Set E) \ U x) := by
    have he : (H x : Set E) \ U x = {0} := by ext; simp [U]
    rw [he]
    exact isCompact_singleton.isSigmaCompact
  obtain ⟨g, hg, hm, _⟩ := hc.exists_near_selection_avoiding hu
    (fun x ↦ (H x).convex) hcl (fun x ↦ not_isSigmaCompact_submodule (hcl x) (hi x)) ho hs
    (f := fun _ ↦ 0) continuous_const (fun x ↦ (H x).zero_mem)
    continuous_const (fun _ ↦ zero_lt_one)
  exact ⟨g, hg, hm⟩

/-- Finite codimension, allowed to vary without bound, suffices
for a nowhere-zero selection on a paracompact Hausdorff C-space. -/
theorem HasHaverPropertyC.exists_nonzero_selection_of_finite_codimension
    (hc : HasHaverPropertyC X) (hi : ¬ FiniteDimensional ℝ E)
    (hu : LowerHemicontinuous fun x ↦ (H x : Set E))
    (hcl : ∀ x, IsClosed (H x : Set E)) (hd : ∀ x, FiniteDimensional ℝ (E ⧸ H x)) :
    ∃ g : X → E, Continuous g ∧ ∀ x, g x ∈ H x ∧ g x ≠ 0 := by
  refine hc.exists_nonzero_selection hu hcl (fun x ↦ ?_)
  have := hd x
  obtain ⟨s, hs⟩ := exists_finite_complement_of_span
    (span_quotient_of_dense (hcl x) (e := id) denseRange_id)
  exact infiniteDimensional_of_isCompl_finite hi
    (FiniteDimensional.span_of_finite ℝ (s.finite_toSet.image id)) hs

end TopologyByExample.Banach
