/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Solenoid

/-!
# An integral relation for any two circle maps on a solenoid

A suitably late common coordinate has small oscillation on fibers for both maps.
The coordinate is covered by a real path winding through the solenoid, so each
map agrees modulo a continuous real angle with an integral power of this same
coordinate. Eliminating the two powers gives the relation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Opit1GeneralContinuaAlgCp

namespace Solenoid

variable (m : ℕ → ℕ)

/-- The power equations cut out a compact subset of a product of circles. -/
theorem compactSpace : CompactSpace (SolenoidSpace m) := by
  apply (isCompact_iff_compactSpace (s := {x : ℕ → Circle | ∀ k, x (k + 1) ^ m k = x k})).mp
  apply IsClosed.isCompact
  simp only [ofPred_forall]
  exact isClosed_iInter fun n ↦ isClosed_eq
    ((continuous_apply (n + 1)).pow (m n)) (continuous_apply n)

/-- A coordinate shared by two circle maps for the small oscillation bound. -/
theorem common_stage (f g : SolenoidSpace m → Circle) (hf : Continuous f) (hg : Continuous g) :
    ∃ n : ℕ, ∀ x y : SolenoidSpace m, x.val n = y.val n →
      f x / f y ∈ short ∧ g x / g y ∈ short := by
  have := compactSpace m
  let A (n : ℕ) := {p : SolenoidSpace m × SolenoidSpace m | p.1.val n = p.2.val n}
  have hc (n : ℕ) : IsClosed (A n) := isClosed_eq
    ((continuous_apply n).comp (continuous_subtypeVal.comp continuous_fst))
    ((continuous_apply n).comp (continuous_subtypeVal.comp continuous_snd))
  have hd (n : ℕ) : A (n + 1) ⊆ A n := by
    rintro ⟨x, y⟩ h
    exact (x.property n).symm.trans
      ((congrArg (fun z : Circle ↦ z ^ m n) h).trans (y.property n))
  let U := {p : SolenoidSpace m × SolenoidSpace m |
    f p.1 / f p.2 ∈ short ∧ g p.1 / g p.2 ∈ short}
  have hu : IsOpen U :=
    (open_short.preimage ((hf.comp continuous_fst).div' (hf.comp continuous_snd))).inter
      (open_short.preimage ((hg.comp continuous_fst).div' (hg.comp continuous_snd)))
  have hi (p : SolenoidSpace m × SolenoidSpace m) (h : ∀ n, p ∈ A n) : p ∈ U := by
    have he : p.1 = p.2 := Subtype.ext (funext h)
    simp [U, he, one_mem_short]
  obtain ⟨n, -, hn⟩ := GraphSeq.closed_stage A hc hd hu hi 0
  exact ⟨n, fun x y ↦ @hn (x, y)⟩

/-- A continuous real path winding with speed one in the prescribed coordinate. -/
theorem exists_winding (hm : ∀ k, 2 ≤ m k) (n : ℕ) :
    ∃ s : ℝ → SolenoidSpace m, Continuous s ∧ ∀ t, (s t).val n = Circle.exp t := by
  let d (k : ℕ) := ∏ i ∈ Finset.range k, (m i : ℝ)
  have hp (i : ℕ) : 0 < (m i : ℝ) := by exact_mod_cast lt_of_lt_of_le (by decide) (hm i)
  have hd (i : ℕ) : 0 < d i := Finset.prod_pos fun j _ ↦ hp j
  let s (t : ℝ) (k : ℕ) := Circle.exp (t * d n / d k)
  have he (t : ℝ) (k : ℕ) : s t (k + 1) ^ m k = s t k := by
    have h : d (k + 1) = d k * m k := Finset.prod_range_succ _ _
    simp only [s, ← Circle.exp_nsmul, nsmul_eq_mul, h]
    congr 1
    field_simp [(hp k).ne', (hd k).ne']
  refine ⟨fun t ↦ ⟨s t, he t⟩, ?_, ?_⟩
  · exact (continuous_pi fun k ↦ Circle.exp.continuous.comp
      ((continuous_id.mul continuous_const).div_const _)).subtype_mk he
  · intro t
    change s t n = _
    simp [s, (hd n).ne']

/-- Any two maps of a solenoid to the circle have an integral relation modulo
functions with real angles. -/
theorem relation (hm : ∀ k, 2 ≤ m k) (f g : SolenoidSpace m → Circle)
    (hf : Continuous f) (hg : Continuous g) :
    ∃ (a b : ℤ) (F : SolenoidSpace m → ℝ), (a ≠ 0 ∨ b ≠ 0) ∧ Continuous F ∧
      ∀ x, Circle.exp (F x) = f x ^ a * g x ^ b := by
  have := compactSpace m
  obtain ⟨n, hn⟩ := common_stage m f g hf hg
  obtain ⟨s, hs, he⟩ := exists_winding m hm n
  let j := fun x : SolenoidSpace m ↦ x.val n
  have hj : Continuous j := (continuous_apply n).comp continuous_subtypeVal
  obtain ⟨a, u, hu, hu'⟩ := degree j hj s hs he f hf fun x y h ↦ (hn x y h).1
  obtain ⟨b, v, hv, hv'⟩ := degree j hj s hs he g hg fun x y h ↦ (hn x y h).2
  by_cases ha : a = 0
  · exact ⟨1, 0, u, Or.inl one_ne_zero, hu, fun x ↦ by simp [hu', ha]⟩
  refine ⟨b, -a, fun x ↦ b • u x + -a • v x, Or.inr (neg_ne_zero.mpr ha),
    (hu.const_smul b).add (hv.const_smul (-a)), ?_⟩
  intro x
  simp only [Circle.exp_add, Circle.exp_zsmul, hu', hv', div_zpow, ← zpow_mul]
  rw [mul_neg, mul_comm b a, zpow_neg, zpow_neg, div_mul_div_comm, mul_inv_cancel, div_one]

end Solenoid

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
