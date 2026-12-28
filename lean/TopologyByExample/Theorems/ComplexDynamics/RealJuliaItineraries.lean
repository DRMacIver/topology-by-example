/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealOrbitSeparation
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticPeriodicParameters
import TopologyByExample.Theorems.ComplexDynamics.QuadraticLifts
import TopologyByExample.Theorems.ComplexDynamics.QuadraticJulia

/-!
# Weak sign itineraries for quadratic maps

Either sign is allowed at zero. Compactness supplies a point
following every infinite word, and real orbit separation gives
uniqueness for each parameter up to and including minus two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample

/-- Use one letter for each closed half of the real line. -/
def branchSign (b : Bool) : ℝ := if b then 1 else -1

/-- Each real part along the orbit has the prescribed weak sign. -/
def HasQuadraticSigns (c z : ℂ) (s : ℕ → Bool) : Prop :=
  ∀ i : ℕ, 0 ≤ branchSign (s i) * ((quadraticMap c)^[i] z).re

variable {c z : ℂ} {s : ℕ → Bool}

/-- Every orbit has a weak sign coding. -/
theorem exists_quadratic_signs (c z : ℂ) : ∃ s, HasQuadraticSigns c z s := by
  refine ⟨fun i ↦ decide (0 ≤ ((quadraticMap c)^[i] z).re), fun i ↦ ?_⟩
  simp only [branchSign, decide_eq_true_eq]
  split <;> simp <;> linarith

/-- The joint sign relation is closed under limits of parameters,
starting points and symbolic sequences. -/
theorem isClosed_hasQuadraticSigns {X : Type*} [TopologicalSpace X]
    {p h : X → ℂ} {u : X → ℕ → Bool}
    (hp : Continuous p) (hh : Continuous h) (hu : Continuous u) :
    IsClosed {x | HasQuadraticSigns (p x) (h x) (u x)} := by
  unfold HasQuadraticSigns
  simp only [ofPred_forall]
  refine isClosed_iInter (fun i ↦ isClosed_le continuous_const ?_)
  have hb : Continuous branchSign := continuous_of_discreteTopology
  exact (hb.comp ((continuous_apply i).comp hu)).mul
    (continuous_iterate_quadraticMap hp hh i).re

/-- A preimage with either prescribed weak sign can always be
chosen in the filled Julia set. -/
theorem exists_preimage_of_sign (hz : z ∈ filledJuliaSet c) (b : Bool) :
    ∃ w ∈ filledJuliaSet c, quadraticMap c w = z ∧ 0 ≤ branchSign b * w.re := by
  obtain ⟨w, hw⟩ := surjective_quadraticMap c z
  have h (v : ℂ) (hv : quadraticMap c v = z) : v ∈ filledJuliaSet c :=
    quadraticMap_mem_filledJuliaSet_iff.mp (hv.symm ▸ hz)
  rcases le_total 0 (branchSign b * w.re) with hs | hs
  · exact ⟨w, h w hw, hw, hs⟩
  · have he : quadraticMap c (-w) = z := (congrArg (· + c) (neg_sq w)).trans hw
    exact ⟨-w, h _ he, he, by simpa only [Complex.neg_re, mul_neg, neg_nonneg] using hs⟩

/-- Any finite list of signs is realised by a bounded orbit. -/
theorem exists_quadratic_signs_finite (c : ℂ) (s : ℕ → Bool) (n : ℕ) :
    ∃ z ∈ filledJuliaSet c, ∀ i < n, 0 ≤ branchSign (s i) * ((quadraticMap c)^[i] z).re := by
  induction n generalizing s with
  | zero =>
    obtain ⟨z, hz⟩ := (nontrivial_filledJuliaSet c).nonempty
    exact ⟨z, hz, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
  | succ n ih =>
    obtain ⟨z, hz, he⟩ := ih (fun i ↦ s (i + 1))
    obtain ⟨w, hw, hw', hs⟩ := exists_preimage_of_sign hz (s 0)
    refine ⟨w, hw, ?_⟩
    rintro (_ | i) hi
    · exact hs
    · rw [iterate_succ_apply, hw']
      exact he i (Nat.lt_of_succ_lt_succ hi)

/-- Every binary sequence occurs as a weak sign sequence of the
real parts of a bounded orbit, for any complex parameter. -/
theorem exists_mem_filledJuliaSet_hasQuadraticSigns (c : ℂ) (s : ℕ → Bool) :
    ∃ z ∈ filledJuliaSet c, HasQuadraticSigns c z s := by
  let D (i : ℕ) := {z : ℂ | 0 ≤ branchSign (s i) * ((quadraticMap c)^[i] z).re}
  let K (n : ℕ) := filledJuliaSet c ∩ ⋂ i < n, D i
  have hd (i) : IsClosed (D i) := isClosed_le continuous_const
    (continuous_const.mul ((continuous_quadraticMap c).iterate i).re)
  have hk (n) : IsClosed (K n) :=
    (isCompact_filledJuliaSet c).isClosed.inter
      (isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ hd i)
  have hm (i) : K (i + 1) ⊆ K i := fun _ h ↦ ⟨h.1, mem_iInter₂.mpr
    (fun j hj ↦ mem_iInter₂.mp h.2 j (Nat.lt_succ_of_lt hj))⟩
  have hn (n) : (K n).Nonempty := by
    obtain ⟨z, hz, h⟩ := exists_quadratic_signs_finite c s n
    exact ⟨z, hz, mem_iInter₂.mpr h⟩
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K hm hn
    ((isCompact_filledJuliaSet c).of_isClosed_subset (hk 0) inter_subset_left) hk
  exact ⟨z, (mem_iInter.mp hz 0).1, fun i ↦
    mem_iInter₂.mp (mem_iInter.mp hz (i + 1)).2 i (Nat.lt_succ_self _)⟩

/-- For every real parameter at most minus two each infinite
sequence determines a unique point, including at the endpoint. -/
theorem existsUnique_realJuliaPoint {b : ℝ} (hb : b ≤ -2) (s : ℕ → Bool) :
    ∃! z, z ∈ filledJuliaSet b ∧ HasQuadraticSigns b z s := by
  obtain ⟨z, hz, hs⟩ := exists_mem_filledJuliaSet_hasQuadraticSigns b s
  refine ⟨z, ⟨hz, hs⟩, fun w hw ↦ eq_of_compatible_signs hb hw.1 hz (fun i ↦ ?_)⟩
  have h := mul_nonneg (hw.2 i) (hs i)
  cases he : s i <;> simpa [he, branchSign] using h

end TopologyByExample
