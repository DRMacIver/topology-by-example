/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Inputs

/-!
# A club closed under decoding small sets of values

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Cardinal Order Record Expr CantorColouring

variable {μ : Cardinal.{0}}

theorem higher {L : Type} [LinearOrder L] [NoMaxOrder L] [Nonempty L] (x : Record L) :
    ∃ i, x < mark i := by
  induction x using cases_record with
  | hb => exact ⟨Classical.arbitrary _, base_lt_mark _ _⟩
  | hm b k l hb =>
    obtain ⟨i, hi⟩ := exists_gt b
    exact ⟨_, lt_mark_iff.mpr (WithBot.coe_lt_coe.mpr hi)⟩

theorem inner_bound {L : Type} [LinearOrder L] {a d : L} (h : ℵ₀ < cof (Iio a))
    (hd : d < a) {x : Record L} (hx : x < mark a) :
    ∃ i < a, d ≤ i ∧ x < mark i := by
  induction x using cases_record with
  | hb => exact ⟨d, hd, le_rfl, base_lt_mark _ _⟩
  | hm b k l hb =>
    have hlt : b < a := WithBot.coe_lt_coe.mp (lt_mark_iff.mp hx)
    obtain ⟨i, hi, hia, _⟩ := countable_bound h (max_lt hd hlt) (empty_subset _) countable_empty
    exact ⟨i, hia, (le_max_left _ _).trans hi.le,
      lt_mark_iff.mpr (WithBot.coe_lt_coe.mpr ((le_max_right _ _).trans_lt hi))⟩

variable {m : Idx (succ μ)} {f : Table (Idx (succ μ))}

theorem Index.club (I : Index f m) (h : 𝔠 ≤ μ)
    (F : Set (Idx (succ μ)) → Idx (succ μ)) (V : ℕ → Set (List (Record (Idx (succ μ))))) :
    ∃ C, IsClub C ∧ ∀ a ∈ C, ℵ₀ < cof (Iio a) →
      (∃ i, m < i ∧ i < a) ∧ I.ClosedAt a ∧ I.Controls F V a := by
  let L := Idx (succ μ)
  have hl := aleph0_le_continuum.trans h
  have : NoMaxOrder L := Cardinal.noMaxOrder (hl.trans (le_succ _))
  have : Nonempty L := ⟨m⟩
  choose r hr using fun i ↦ higher (I.code i)
  let A (i : L) := Iic i × Iio (mark i) × ℕ × ℕ
  have hs (i) : #(A i) < cof L := by
    rw [cof_next hl, lt_succ_iff]
    simp only [A, mk_prod, lift_id, mk_nat]
    exact mul_le_of_le hl (mk_cut_next hl i)
      (mul_le_of_le hl (record_bound_next h i) (mul_le_of_le hl hl hl))
  let U (i) (z : A i) := F (I.smallSet V z.1.val z.2.1.val z.2.2.1 z.2.2.2)
  choose g hg using fun i ↦ above (hs i) (U i)
  obtain ⟨i, hi⟩ := exists_gt m
  have hc := (club_closed hl (fun i ↦ max (r i) (g i))).inter_Ioi i
  refine ⟨_, hc, fun a ha hn ↦ ⟨⟨i, hi, ha.2⟩, ?_, ?_⟩⟩
  · intro d hd
    exact (hr d).trans (mark_lt_mark.mpr ((le_max_left _ _).trans_lt (ha.1 d hd)))
  intro d hd t ht n k
  obtain ⟨j, hj, he, hu⟩ := inner_bound hn hd ht
  exact (hg j (⟨d, he⟩, ⟨t, hu⟩, n, k)).trans ((le_max_right _ _).trans_lt (ha.1 j hj))

end TopologyByExample.Approachability
