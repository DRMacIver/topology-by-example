/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedMore

/-!
# Fixed points for powers of approximate retracts of cubes

If a compact metric space admits factorizations of its identity
through a cube to arbitrary uniform accuracy, compactness gives the
fixed-point property for all its powers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {K A J : Type*} [MetricSpace K]

/-- Approximate fixed points with a uniform error bound in every coordinate. -/
theorem approximate_fixed (f : (A → K) → A → K) (hf : Continuous f)
    (e : K → J → unitInterval) (he : Continuous e)
    (r : (J → unitInterval) → K) (hr : Continuous r)
    {ε : ℝ} (h : ∀ p, dist (r (e p)) p < ε) :
    ∃ x : A → K, ∀ i, dist (x i) (f x i) < ε := by
  let E (x : A → K) (p : A × J) := e (x p.1) p.2
  let R (y : A × J → unitInterval) (i : A) := r (fun j ↦ y (i, j))
  have hE : Continuous E := continuous_pi fun p ↦
    (continuous_apply p.2).comp (he.comp (continuous_apply p.1))
  have hR : Continuous R := continuous_pi fun i ↦
    hr.comp (continuous_pi fun j ↦ continuous_apply (i, j))
  obtain ⟨y, hy⟩ := (fixedPoint_cube (A × J)).out (E ∘ f ∘ R) (hE.comp (hf.comp hR))
  refine ⟨R y, fun i ↦ ?_⟩
  have hi : R y i = r (e (f (R y) i)) := congrArg r (funext fun j ↦ (congrFun hy (i, j)).symm)
  rw [hi]
  exact h _

/-- A compact metric space approximated through a cube has fixed points
on all powers. -/
theorem approximate_powers [CompactSpace K] (e : K → J → unitInterval) (he : Continuous e)
    (h : ∀ ε : ℝ, 0 < ε → ∃ r : (J → unitInterval) → K,
      Continuous r ∧ ∀ p, dist (r (e p)) p < ε) (A : Type*) : FixedPointProperty (A → K) := by
  constructor
  intro f hf
  by_contra! hn
  let U (n : ℕ) := ⋃ i : A, {x : A → K | 1 / ((n : ℝ) + 1) < dist (x i) (f x i)}
  have ho (n) : IsOpen (U n) := isOpen_iUnion fun i ↦
    isOpen_lt continuous_const ((continuous_apply i).dist ((continuous_apply i).comp hf))
  have hc : univ ⊆ ⋃ n, U n := by
    intro x _
    obtain ⟨i, hi⟩ := Function.ne_iff.mp (hn x)
    obtain ⟨n, hlt⟩ := exists_nat_one_div_lt (dist_pos.mpr hi.symm)
    exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨i, hlt⟩⟩
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover U ho hc
  obtain ⟨N, hN⟩ := F.finite_toSet.bddAbove
  obtain ⟨r, hr, herr⟩ := h (1 / ((N : ℝ) + 1)) (by positivity)
  obtain ⟨x, hx⟩ := approximate_fixed f hf e he r hr herr
  obtain ⟨n, hn, hxn⟩ := mem_iUnion₂.mp (hF (mem_univ x))
  obtain ⟨i, hi⟩ := mem_iUnion.mp hxn
  exact (hx i).not_ge ((Nat.one_div_le_one_div (hN hn)).trans hi.le)

end TopologyByExample.HomogeneousSigma
