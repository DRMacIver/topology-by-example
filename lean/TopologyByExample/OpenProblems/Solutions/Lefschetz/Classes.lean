/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Comparison
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Retract

/-!
# The homology action of a finite approximation

Subdivision replaces a representative by a homologous cycle. Once each
simplex is small enough for comparison, the approximation of this cycle
represents the image of the original class under the continuous map.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.Lefschetz

section Subdivision

variable {X : Type*} [TopologicalSpace X] {n : ℕ}

/-- Subdivision preserves cycles. -/
theorem ClosedChain.subdivide {c : Ch X n} (hc : ClosedChain c) (k : ℕ) :
    ClosedChain (((sdSingular ℚ X n) ^ k) c) := by
  cases n with
  | zero => trivial
  | succ n =>
    change bd X n c = 0 at hc
    change bd X n (((sdSingular ℚ X (n + 1)) ^ k) c) = 0
    have h := LinearMap.congr_fun (concreteBoundary_comp_sdSingular_pow ℚ X n k) c
    refine h.trans ?_
    change ((sdSingular ℚ X n) ^ k) (bd X n c) = 0
    rw [hc, map_zero]

/-- Subdivision preserves the class of a cycle. -/
theorem Retraction.proj_subdivide (A : Retraction X) {c : Ch X n} (hc : ClosedChain c)
    (k : ℕ) : A.proj n (((sdSingular ℚ X n) ^ k) c) = A.proj n c := by
  cases n with
  | zero =>
    rw [sdSingular_zero, ← Module.End.one_eq_id, one_pow, Module.End.one_eq_id,
      LinearMap.id_apply]
  | succ n =>
    change bd X n c = 0 at hc
    have h := LinearMap.congr_fun (homotopySingularIter_identity ℚ X n k) c
    change bd X (n + 1) (homotopySingularIter ℚ X (n + 1) k c) +
      homotopySingularIter ℚ X n k (bd X n c) = c - ((sdSingular ℚ X (n + 1)) ^ k) c at h
    rw [hc, map_zero, add_zero] at h
    symm
    rw [← sub_eq_zero, ← map_sub, ← h, A.proj_bd]

end Subdivision

/-- The approximation on sufficiently subdivided representatives induces the original
continuous map on homology in each degree below the control bound. -/
theorem Retraction.approx_class {X : Type*} [MetricSpace X] {m D : ℕ} {P : Scheme X m}
    {f : C(X, X)} {r : ℕ → ℝ} {δ : ℝ} (A : Retraction X) (h : Control P f D r δ)
    (hf : ∀ x z, z ∈ ball x δ → dist (f z) (f x) < r 0) (n : ℕ) (hn : n < D)
    (k : ℕ) (z : SingularHomology ℚ X n)
    (hs : ∀ s ∈ (((sdSingular ℚ X n) ^ k) (A.rep n z)).support, ∃ x, range s ⊆ ball x δ) :
    A.proj n (P.approx n (((sdSingular ℚ X n) ^ k) (A.rep n z))) =
      singularHomologyMap ℚ f n z := by
  have hc := (A.closed_rep n z).subdivide k
  obtain ⟨w, hw⟩ := h.comparison hf n hn _ hc hs
  have he := A.proj_bd n w
  rw [hw, map_sub, sub_eq_zero, A.naturality f n _ hc,
    A.proj_subdivide (A.closed_rep n z), A.proj_rep] at he
  exact he

end TopologyByExample.Lefschetz
