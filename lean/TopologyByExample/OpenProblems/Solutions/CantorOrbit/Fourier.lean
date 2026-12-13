/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CantorOrbit.Base

/-!
# Walsh coefficients of a finite antipodal orbit

Each nonconstant Walsh coefficient changes sign in the coordinates of its support.
If these coefficients have a common zero, Walsh inversion shows that the original function
is constant on the corresponding finite orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

private def sign : Bool → ℝ
  | false => 1
  | true => -1

private def character {n : ℕ} (s : Finset (Fin n)) (e : Fin n → Bool) : ℝ :=
  ∏ j ∈ s, sign (e j)

private def switchBit {n : ℕ} (j : Fin n) (e : Fin n → Bool) : Fin n → Bool :=
  Function.update e j (!e j)

private theorem switchBit_involutive {n : ℕ} (j : Fin n) :
    Function.Involutive (switchBit j) := by
  intro e
  funext i
  by_cases hi : i = j
  · subst i
    simp [switchBit]
  · simp [switchBit, Function.update_of_ne hi]

private theorem turn_switchBit_flip {n : ℕ} (j : Fin n) (e : Fin n → Bool) (x : Block n) :
    turn (switchBit j e) (flip j x) = turn e x := by
  funext i
  by_cases hi : i = j
  · subst i
    cases he : e j <;> simp [turn, switchBit, flip, he, antipode_antipode]
  · simp [turn, switchBit, flip, hi]

private theorem character_switchBit {n : ℕ} (s : Finset (Fin n)) (j : Fin n)
    (e : Fin n → Bool) :
    character s (switchBit j e) = (if j ∈ s then -1 else 1) * character s e := by
  by_cases h : j ∈ s
  · have hfactor (v : Fin n → Bool) :
        character s v = sign (v j) * character (s.erase j) v :=
      (Finset.mul_prod_erase s (fun i ↦ sign (v i)) h).symm
    have hrest : character (s.erase j) (switchBit j e) = character (s.erase j) e := by
      apply Finset.prod_congr rfl
      intro i hi
      simp [switchBit, Function.update_of_ne (Finset.ne_of_mem_erase hi)]
    rw [hfactor (switchBit j e), hfactor e, hrest]
    cases he : e j <;> simp [switchBit, sign, h, he]
  · rw [ite_eq_right h, one_mul]
    apply Finset.prod_congr rfl
    intro i hi
    have hij : i ≠ j := fun hij ↦ h (hij ▸ hi)
    simp [switchBit, Function.update_of_ne hij]

private theorem continuous_turn' {n : ℕ} (e : Fin n → Bool) : Continuous (turn e) := by
  have ha (d : ℕ) : Continuous (antipode : Sphere d → Sphere d) :=
    (continuous_neg.comp continuous_subtypeVal).subtype_mk _
  apply continuous_pi
  intro i
  cases he : e i
  · simpa [turn, he] using (continuous_apply i : Continuous fun x : Block n ↦ x i)
  · simpa [turn, he, Function.comp_def] using
      (ha _).comp (continuous_apply i : Continuous fun x : Block n ↦ x i)

private def walsh {n : ℕ} (u : Block n → ℝ) (s : Finset (Fin n)) (x : Block n) : ℝ :=
  ∑ e : Fin n → Bool, character s e * u (turn e x)

private theorem continuous_walsh {n : ℕ} {u : Block n → ℝ} (hu : Continuous u)
    (s : Finset (Fin n)) : Continuous (walsh u s) :=
  continuous_finsetSum _ fun e _ ↦ continuous_const.mul (hu.comp (continuous_turn' e))

private theorem walsh_flip {n : ℕ} (u : Block n → ℝ) (s : Finset (Fin n)) (j : Fin n)
    (x : Block n) :
    walsh u s (flip j x) = if j ∈ s then -walsh u s x else walsh u s x := by
  unfold walsh
  calc
    _ = ∑ e : Fin n → Bool,
        character s (switchBit j e) * u (turn (switchBit j e) (flip j x)) :=
      ((switchBit_involutive j).bijective.sum_comp
        (fun e ↦ character s e * u (turn e (flip j x)))).symm
    _ = ∑ e : Fin n → Bool, (if j ∈ s then -1 else 1) * (character s e * u (turn e x)) := by
      apply Finset.sum_congr rfl
      intro e _
      rw [turn_switchBit_flip, character_switchBit, mul_assoc]
    _ = _ := by
      rw [← Finset.mul_sum]
      split <;> simp_all

private theorem character_mul {n : ℕ} (s : Finset (Fin n)) (e t : Fin n → Bool) :
    character s e * character s t = character s (fun j ↦ e j ^^ t j) := by
  unfold character
  rw [← Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro j _
  cases he : e j <;> cases ht : t j <;> simp [sign, he, ht]

private theorem orthogonality {n : ℕ} (e t : Fin n → Bool) :
    (∑ s : Finset (Fin n), character s e * character s t) =
      if e = t then (2 : ℝ) ^ n else 0 := by
  classical
  have hpow : (Finset.univ : Finset (Fin n)).powerset = Finset.univ := by ext; simp
  simp_rw [character_mul]
  have hexpand := (Finset.prod_one_add (f := fun j : Fin n ↦ sign (e j ^^ t j)) Finset.univ)
  rw [hpow] at hexpand
  change (∑ s : Finset (Fin n), ∏ j ∈ s, sign (e j ^^ t j)) = _
  rw [← hexpand]
  by_cases he : e = t
  · subst t
    norm_num [sign]
  · rw [ite_eq_right he]
    obtain ⟨j, hj⟩ : ∃ j, e j ≠ t j := by
      by_contra! hn
      exact he (funext hn)
    apply Finset.prod_eq_zero (Finset.mem_univ j)
    cases hep : e j <;> cases htp : t j <;> simp_all [sign]

private theorem walsh_inversion {n : ℕ} (u : Block n → ℝ) (x : Block n) (e : Fin n → Bool) :
    (∑ s : Finset (Fin n), character s e * walsh u s x) = (2 : ℝ) ^ n * u (turn e x) := by
  calc
    _ = ∑ s : Finset (Fin n), ∑ t : Fin n → Bool,
        (character s e * character s t) * u (turn t x) := by
      simp only [walsh, Finset.mul_sum, mul_assoc]
    _ = ∑ t : Fin n → Bool, (∑ s : Finset (Fin n), character s e * character s t) *
        u (turn t x) := by
      rw [Finset.sum_comm]
      simp only [Finset.sum_mul]
    _ = _ := by
      simp_rw [orthogonality]
      rw [Finset.sum_eq_single e]
      · simp
      · intro t _ ht
        simp [ht.symm]
      · simp

/-- A simultaneous zero of the nontrivial coefficients gives a monochromatic orbit. -/
theorem finite_of_zero (h : CommonZero) : FiniteOrbitProperty := by
  intro n u hu
  obtain ⟨x, hx⟩ := h n (fun s ↦ walsh u s.val)
    (fun s ↦ continuous_walsh hu s.val) (fun s ↦ walsh_flip u s.val)
  have hconstant (e : Fin n → Bool) : (2 : ℝ) ^ n * u (turn e x) = walsh u ∅ x := by
    rw [← walsh_inversion u x e, Finset.sum_eq_single ∅]
    · simp [character]
    · intro s _ hs
      rw [show walsh u s x = 0 from hx ⟨s, Finset.ne_empty_iff_nonempty.mp hs⟩, mul_zero]
    · simp
  have hid : turn (fun _ : Fin n ↦ false) x = x := by funext j; simp [turn]
  have hn : (2 : ℝ) ^ n ≠ 0 := pow_ne_zero n (by norm_num)
  refine ⟨x, fun e ↦ mul_left_cancel₀ hn ?_⟩
  simpa only [hid] using (hconstant e).trans (hconstant (fun _ ↦ false)).symm

end TopologyByExample.OpenProblems.Solutions.CantorOrbit
