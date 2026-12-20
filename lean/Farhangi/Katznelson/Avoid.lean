/-
Copyright (c) 2026 Sohail Farhangi, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Sohail Farhangi, Evgenii Pavlov

Adapted from Sohail Farhangi's Lean-Certificates, produced by OpenAI Codex.
Modified for Topology by Example by OpenAI Codex (GPT-6) under the direction
of Evgenii Pavlov. See README.md for the source revision and port details.
-/
module
public import Katznelson.Defs

/-! A union bound keeping all cardinality comparisons integral. -/
@[expose] public section
namespace Katznelson.FiniteRotation
open Finset

theorem avoid_all {A B : Type} [Fintype A] [Fintype B] [Nonempty B]
    (bad : A → Finset B) {K : ℕ} (hK : Fintype.card A ^ 2 < K)
    (hs : ∀ i, (bad i).card ^ 2 * K ≤ Fintype.card B ^ 2) :
    ∃ b : B, ∀ i, b ∉ bad i := by
  classical
  by_cases ha : Nonempty A
  case neg =>
    obtain ⟨b⟩ := (inferInstance : Nonempty B)
    exact ⟨b,fun i => (ha ⟨i⟩).elim⟩
  obtain ⟨i,_,hi⟩ := exists_max_image univ (fun i => (bad i).card) univ_nonempty
  by_contra! he
  have h : (univ : Finset B) ⊆ univ.biUnion bad := by
    intro b _
    obtain ⟨i,hi⟩ := he b
    exact mem_biUnion.mpr ⟨i,mem_univ _,hi⟩
  have ht := ((card_le_card h).trans card_biUnion_le).trans (sum_le_sum hi)
  simp only [card_univ,sum_const,nsmul_eq_mul] at ht
  have hp : 0 < (bad i).card := Nat.pos_of_mul_pos_left (Fintype.card_pos.trans_le ht)
  have hu := Nat.pow_le_pow_left ht 2
  rw [mul_pow,mul_comm] at hu
  exact (Nat.not_lt.mpr ((hs i).trans hu))
    (Nat.mul_lt_mul_of_pos_left hK (by positivity))

end Katznelson.FiniteRotation
end
