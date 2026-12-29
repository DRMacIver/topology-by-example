/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteUnion
public import TopologyByExample.Forcing.MeasuredModel.Slots.Numbers

/-!
# Independent requirements on digits

A value with prescribed low digits is free to have any higher part. In the other direction,
projecting a small set of values to all slots still leaves some digit unused.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.MeasuredModel.Slots

open CreatureQSet MeasuredQSet PartitionTight Filter

/-- The digit in slot `i` of the value `v` at place `q`. -/
def digit (q v i : ℕ) : ℕ := v / radix q ^ i % radix q

theorem digit_lt (q v i : ℕ) : digit q v i < radix q := Nat.mod_lt _ (radix_pos _)

theorem primrec_digit : Primrec fun p : ℕ × ℕ × ℕ ↦ digit p.1 p.2.1 p.2.2 :=
  Primrec.nat_mod.comp (Primrec.nat_div.comp (Primrec.fst.comp .snd)
    (Num.primrec_pow.comp (primrec_radix.comp .fst) (Primrec.snd.comp .snd)))
    (primrec_radix.comp .fst)

/-- A value carries a tag when it has the corresponding digit in the indicated slot. -/
def Carries (q v t : ℕ) : Prop := ∃ i ≤ q, t = radix q * i + digit q v i

variable {q i r v : ℕ}

theorem carries_iff (hi : i ≤ q) (hr : r < radix q) :
    Carries q v (radix q * i + r) ↔ digit q v i = r := by
  refine ⟨?_, fun h ↦ ⟨i, hi, by rw [h]⟩⟩
  rintro ⟨j, _, he⟩
  have hj := congrArg (· / radix q) he
  simp only [Nat.mul_add_div (radix_pos q), Nat.div_eq_of_lt hr, Nat.div_eq_of_lt (digit_lt ..),
    add_zero] at hj
  subst j
  exact (Nat.add_left_cancel he).symm

/-- The tag itself also escapes, so a heavy tag is tested as an ordinary value. -/
def slit (q t : ℕ) : Set ℕ := {v | ¬ (t = v ∨ Carries q v t)}

/-- The complement of the values carrying any one prescribed tag is a tagged slalom. -/
theorem tagged (t : ℕ → ℕ) : Tagged fun q ↦ slit q (t q) := by
  have hn : Narrow fun q ↦ q + 2 := (narrow_two_pow 1).mono (.of_forall fun q ↦ by
    rw [pow_one]
    exact Nat.lt_two_pow_self.le)
  refine ⟨fun q v u ↦ u = v ∨ Carries q v u, _, t, fun 𝒩 h𝒩 ↦ ?_, hn,
    fun q ↦ by simp [slit], fun q v hv ↦ ⟨?_, ?_, not_not⟩⟩
  · simp only [Carries, digit]
    arith h𝒩 [primrec_radix, Primrec.nat_mul, Primrec.nat_div, Primrec.nat_mod, Num.primrec_pow]
  · rintro _ (rfl | ⟨i, hi, rfl⟩)
    · exact hv
    refine lt_of_lt_of_le ?_ (tag_bound q)
    calc
      _ < radix q * i + radix q := Nat.add_lt_add_left (digit_lt ..) _
      _ = (i + 1) * radix q := by rw [Nat.succ_mul, mul_comm i]
      _ ≤ _ := Nat.mul_le_mul_right _ (Nat.succ_le_succ hi)
  · have h : {u | u = v ∨ Carries q v u} ⊆
        (fun i ↦ radix q * i + digit q v i) '' {i | i < q + 1} ∪ {v} := by
      rintro u (rfl | ⟨i, hi, he⟩)
      · exact .inr rfl
      · exact .inl ⟨i, Nat.lt_succ_of_le hi, he.symm⟩
    refine (Set.encard_le_encard h).trans ((Set.encard_union_le _ _).trans ?_)
    rw [Set.encard_singleton, Nat.cast_add_one]
    exact add_le_add
      ((Set.encard_image_le _ _).trans_eq (Set.Nat.encard_range _)) le_rfl

/-- If a digit is missing throughout the word then the corresponding tag is missing too.
Equality with the tag is impossible by inspecting slot zero. -/
theorem mem_slit (hr : r < radix q) (h : ∀ j ≤ q, digit q v j ≠ r) (hi : i ≤ q) :
    v ∈ slit q (radix q * i + r) := by
  rintro (rfl | hc)
  · apply h 0 (Nat.zero_le _)
    simp [digit, Nat.mod_eq_of_lt hr]
  · exact h i hi ((carries_iff hi hr).mp hc)

/-- Simultaneous avoidance of all the projections. -/
theorem exists_digit {S : Set ℕ} (h : S.encard ≤ capacity q) :
    ∃ r < radix q, ∀ i ≤ q, ∀ v ∈ S, digit q v i ≠ r := by
  by_contra! hc
  have hs : {r | r < radix q} ⊆ ⋃ i ∈ {i | i < q + 1}, (fun v ↦ digit q v i) '' S := by
    intro r hr
    obtain ⟨i, hi, v, hv, he⟩ := hc r hr
    exact Set.mem_iUnion₂.mpr ⟨i, Nat.lt_succ_of_le hi, v, hv, he⟩
  have hl := (Set.encard_le_encard hs).trans (encard_biUnion_le_mul (Set.Nat.encard_range _).le
    fun _ _ ↦ (Set.encard_image_le _ _).trans h)
  rw [Set.Nat.encard_range, Nat.cast_le] at hl
  exact (capacity_lt q).not_ge hl

private theorem exists_word {b : ℕ} (hb : 0 < b) (z n : ℕ) (d : ℕ → ℕ) (hd : ∀ i, d i < b) :
    ∃ v, v / b ^ n = z ∧ ∀ i < n, v / b ^ i % b = d i := by
  induction n generalizing d with
  | zero => exact ⟨z, by simp⟩
  | succ n ih =>
    obtain ⟨w, hw, hw'⟩ := ih (fun i ↦ d (i + 1)) fun i ↦ hd _
    have he : (b * w + d 0) / b = w := by rw [Nat.mul_add_div hb, Nat.div_eq_of_lt (hd 0), add_zero]
    refine ⟨b * w + d 0, ?_, ?_⟩
    · rw [pow_succ', ← Nat.div_div_eq_div_mul, he, hw]
    rintro (_ | i) hi
    · simp [Nat.mod_eq_of_lt (hd 0)]
    · rw [pow_succ', ← Nat.div_div_eq_div_mul, he]
      exact hw' i (Nat.lt_of_succ_lt_succ hi)

/-- Many values satisfy any fixed assignment to the reserved digits. -/
theorem many_values (q : ℕ) (d : ℕ → ℕ) (hd : ∀ i, d i < radix q) :
    ↑((q + 1) * Num.s q + 1 : ℕ) ≤
      {v | v < Num.P q ∧ ∀ i < q + 2, digit q v i = d i}.encard := by
  let S := {v | v < Num.P q ∧ ∀ i < q + 2, digit q v i = d i}
  have h : {z | z < (q + 1) * Num.s q + 1} ⊆ (fun v ↦ v / radix q ^ (q + 2)) '' S := by
    intro z hz
    obtain ⟨v, hv, hd'⟩ := exists_word (radix_pos q) z (q + 2) d hd
    have h1 := (Nat.div_lt_iff_lt_mul (Nat.pow_pos (radix_pos q))).mp
      (hv.trans_lt (show z < _ from hz))
    exact ⟨v, ⟨h1.trans_le (room q), hd'⟩, hv⟩
  exact (Set.Nat.encard_range _).symm.le.trans
    ((Set.encard_le_encard h).trans (Set.encard_image_le _ _))

end TopologyByExample.Forcing.MeasuredModel.Slots
