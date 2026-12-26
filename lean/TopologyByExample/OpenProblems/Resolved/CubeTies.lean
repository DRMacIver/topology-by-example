/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeRows
import Mathlib.Data.Fintype.Pigeonhole

/-!
# Eliminating equality tests when the two coordinates coincide

At a row with a pair of equal real values we may repeat that value on
infinitely many further coordinates. Among them some two agree on all
the probes needed for continuity at the function retaining only endpoint
conditions. The homogeneous pattern lets us use this new pair in place
of the old one.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.Cube

variable {n : ℕ} {κ : Type} {T : Ext κ}

private theorem repeat_bits (P : Finset (Face κ)) (g : ℕ → κ) :
    ∃ a b : ℕ, 2 ≤ a ∧ a < b ∧ ∀ x ∈ P, bit x (g a) = bit x (g b) := by
  let p (a : ℕ) (x : P) := bit x.val (g (a + 2))
  obtain ⟨a, b, h, he⟩ := Finite.exists_ne_map_eq_of_infinite p
  rcases h.lt_or_gt with hab | hba
  · exact ⟨a + 2, b + 2, by omega, by omega, fun x hx ↦ congrFun he ⟨x, hx⟩⟩
  · exact ⟨b + 2, a + 2, by omega, by omega, fun x hx ↦ (congrFun he ⟨x, hx⟩).symm⟩

private theorem match_pair (P : Finset (Face κ)) (g : ℕ → κ) (c : Option Bool)
    (t : unitInterval) (ht : ∀ b, c = some b → t = corner b) (v : ℕ → unitInterval)
    (hv : ∀ k, v k = if k < 2 then corner (c.getD false) else t) :
    ∃ a b, a < b ∧ v a = t ∧ v b = t ∧
      ∀ x ∈ P, holds c (bit x (g a)) (bit x (g b)) ↔
        (c ≠ none → holds c (bit x (g 0)) (bit x (g 1))) := by
  cases c with
  | none =>
    obtain ⟨a, b, ha, hb, he⟩ := repeat_bits P g
    exact ⟨a, b, hb, by rw [hv, ite_eq_right (by omega)],
      by rw [hv, ite_eq_right (by omega)], fun x hx ↦ by simp [holds, he x hx]⟩
  | some c =>
    exact ⟨0, 1, zero_lt_one, by simp [hv, ht c rfl], by simp [hv, ht c rfl], by simp⟩

private theorem check_match (c : Fin n → Option Bool) (v w : Slots n → Bool)
    (h : ∀ i, holds (c i) (v (toLex (i, false))) (v (toLex (i, true))) ↔
        (c i ≠ none → holds (c i) (w (toLex (i, false))) (w (toLex (i, true))))) :
    check true c v = check false c w := by
  rw [Bool.eq_iff_iff, check_iff, check_iff]
  simp only [true_or, true_implies, Bool.false_eq_true, false_or, h]

/-- On tuples of tied values, these predicates have common value close to one. -/
public theorem Pattern.ties (H : Pattern (Slots n) Rows T)
    (c : Fin n → Option Bool) (t : Fin n → unitInterval)
    (ht : ∀ i b, c i = some b → t i = corner b) :
    |H.φ (check true c) (fun j ↦ t (ofLex j).1) - 1| < 3 / 8 := by
  classical
  let b (j : Slots n) := (c (ofLex j).1).getD false
  let a₀ := pair (n := n) (fun _ ↦ 0) (fun _ ↦ 1)
  let h := test (H.s ∘ a₀) (check false c)
  let v (i : Fin n) (k : ℕ) := if k < 2 then corner ((c i).getD false) else t i
  let V (j : Rows) := if hi : (ofLex j).1 < n then
    v ⟨(ofLex j).1, hi⟩ (ofLex j).2 else 0
  let y := paint H.s V
  let g (i : Fin n) (k : ℕ) := H.s (toLex (i.val, k))
  have hy (i : Fin n) (k : ℕ) : y (g i k) = v i k := by
    rw [show y (g i k) = V _ from paint_apply H.inj V (toLex (i.val, k))]
    exact dite_eq_left i.isLt
  have hz : ∀ i ∈ H.W, i ∉ range H.s → y i = 0 := fun _ _ hi ↦ paint_zero _ hi
  have hc : check false c b = true := by
    rw [check_iff]
    intro i hi
    change holds (c i) ((c i).getD false) ((c i).getD false)
    cases he : c i with
    | none => simp [he] at hi
    | some u => simp [holds]
  have hh : |(T.e h).val y - 1| < 1 / 8 := by
    have he := H.close a₀ (pair_mono (fun _ ↦ zero_lt_one)) (check false c)
      (corner ∘ b) y hz (by
        rintro ⟨i, z⟩
        cases z
        · change dist (y (g i 0)) (corner ((c i).getD false)) < H.δ
          simpa [hy, v] using H.pos
        · change dist (y (g i 1)) (corner ((c i).getD false)) < H.δ
          simpa [hy, v] using H.pos)
    rw [H.corner_value, ite_eq_left hc] at he
    exact he
  obtain ⟨P, hP⟩ := T.probes y h
  choose a d had ha hd he using fun i ↦ match_pair P (g i) (c i) (t i) (ht i) (v i)
    (fun _ ↦ rfl)
  let f := test (H.s ∘ pair a d) (check true c)
  have hf : |(T.e f).val y - (T.e h).val y| < 1 / 8 := by
    apply hP
    intro x hx
    have eq := check_match c (bit x ∘ (H.s ∘ pair a d)) (bit x ∘ (H.s ∘ a₀))
      (fun i ↦ he i x hx)
    simp only [f, h, test, eq]
  have hd' := H.close (pair a d) (pair_mono had) (check true c)
    (fun j ↦ t (ofLex j).1) y hz (by
      rintro ⟨i, z⟩
      cases z
      · change dist (y (g i (a i))) (t i) < H.δ
        rw [hy, ha, dist_self]
        exact H.pos
      · change dist (y (g i (d i))) (t i) < H.δ
        rw [hy, hd, dist_self]
        exact H.pos)
  rw [abs_lt] at hh hf hd' ⊢
  unfold f at hf
  constructor <;> linarith

end TopologyByExample.OpenProblems.Resolved.Cube
