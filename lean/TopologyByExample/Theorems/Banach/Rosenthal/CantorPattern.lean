/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.CantorStability
public import TopologyByExample.Theorems.Banach.Rosenthal.Ternary
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Neighbouring ternary ranges have asymptotically equal coefficients

Translate a single sequence of two-valued functions so that each of the
first few sums takes all the values of a prescribed three-term arithmetic
progression or of its shift by one step. A uniform gap between coefficients
on these two ranges would contradict the sign test for Rosenthal spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology

namespace TopologyByExample.Banach.CantorColour

open scoped Semidirect
attribute [local instance] homeomorphTopology

/-- The three equally spaced values starting at a. -/
def levels (a d : ℝ) (i : Fin 3) := a + d * i.val

/-- A sequence of functions taking values 0 and −d. -/
def wave (n : ℕ) (d : ℝ) (i : ℕ) : C(K, ℝ) :=
  paint (fun j ↦ -(d * bit j)) (trit n (i + 1))

/-- All finite choices between consecutive three-point ranges can be
realized by adding a common function to the sequence. -/
theorem exists_wave_translate (n : ℕ) (a d : ℝ) {m : ℕ} (t : Fin m → Bool) :
    ∃ b : C(K, ℝ), ∀ i : Fin m, ∃ p : C(K, Fin 3), FullAt n p ∧
      b + wave n d i.val = paint (levels (a + d * offset (t i)) d) p := by
  let z := tuple (fun i : Fin (m + 1) ↦ trit n i.val)
  let b : C(K, ℝ) := ⟨fun x ↦ a + d * control t (z x),
    (continuous_of_discreteTopology (f := fun y ↦ a + d * control t y)).comp z.continuous⟩
  refine ⟨b, fun i ↦ ?_⟩
  let p : C(K, Fin 3) := ⟨fun x ↦ digit t (z x) i,
    (continuous_of_discreteTopology (f := fun y ↦ digit t y i)).comp z.continuous⟩
  refine ⟨p, ?_, ?_⟩
  · intro x j
    obtain ⟨u, hu⟩ := surjective_digit t i j
    obtain ⟨y, hy, he⟩ := fullAt_tuple_trit n (m + 1) x u
    exact ⟨y, hy, (congrArg (fun w ↦ digit t w i) he).trans hu⟩
  · refine ContinuousMap.ext fun x ↦ ?_
    change a + d * control t (z x) + -(d * bit (z x i.succ)) =
      a + d * offset (t i) + d * (digit t (z x) i).val
    rw [control_eq t (z x) i]
    push_cast
    ring

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  (π : StrongLinearAction Motion E) (v : E) (ψ : StrongDual ℝ E)

/-- In a Rosenthal space shifting the whole ternary range by one step has
vanishing effect on coefficients as the cylinders become finer. -/
theorem tendsto_shift (hE : IsRosenthal E) (a d : ℝ) :
    Tendsto (fun n ↦ value π v ψ (paint (levels a d) (trit n 0)) -
      value π v ψ (paint (levels (a + d) d) (trit n 0))) atTop (𝓝 0) := by
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  have hδ : 0 < ε / 4 := by positivity
  obtain ⟨n, hn⟩ := exists_stable_depth π v ψ hE (levels a d) hδ
  obtain ⟨k, hk⟩ := exists_stable_depth π v ψ hE (levels (a + d) d) hδ
  filter_upwards [eventually_ge_atTop n, eventually_ge_atTop k] with l hnl hkl
  let x := value π v ψ (paint (levels a d) (trit l 0))
  let y := value π v ψ (paint (levels (a + d) d) (trit l 0))
  rw [Real.dist_eq, sub_zero]
  change |x - y| < ε
  by_contra! hd
  let f (i : ℕ) := translate (wave l d i)
  refine hE.not_sign_pattern π v ψ f hδ ?_
  intro m t
  have lift (s : Fin m → Bool) : ∃ b : Motion, ∀ i : Fin m,
      |π.coefficient v ψ (b * f i.val) - (if s i then y else x)| < ε / 4 := by
    obtain ⟨b, hb⟩ := exists_wave_translate l a d s
    refine ⟨translate b, fun i ↦ ?_⟩
    obtain ⟨p, hp, he⟩ := hb i
    unfold f
    rw [← translate_add, he]
    cases hi : s i
    · simp only [offset, Bool.false_eq_true, ite_false, Nat.cast_zero, mul_zero, add_zero]
      exact hn _ _ (hp.mono hnl) ((fullAt_trit _ _).mono hnl)
    · simp only [offset, ite_true, Nat.cast_one, mul_one]
      exact hk _ _ (hp.mono hkl) ((fullAt_trit _ _).mono hkl)
  obtain ⟨b, hb⟩ := lift t
  obtain ⟨c, hc⟩ := lift fun i ↦ !(t i)
  rcases le_abs.mp hd with hd | hd
  · refine ⟨c, b, fun i ↦ ?_⟩
    have h₁ := abs_lt.mp (hb i)
    have h₂ := abs_lt.mp (hc i)
    cases hi : t i <;> simp [hi] at h₁ h₂ ⊢ <;> linarith
  · refine ⟨b, c, fun i ↦ ?_⟩
    have h₁ := abs_lt.mp (hb i)
    have h₂ := abs_lt.mp (hc i)
    cases hi : t i <;> simp [hi] at h₁ h₂ ⊢ <;> linarith

end TopologyByExample.Banach.CantorColour
