/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Slots.Record

/-!
# Choosing the ground family with extra digits

A real records the votes for our slalom. Its digits can be chosen after the random
point because the cover of the slender tests still leaves some digit free. The extra
real is fresh even when the same digits are chosen twice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MeasuredModel.Slots

open RandomGuess TransitiveModel CreatureQSet MeasuredQSet PartitionTight Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {G Z F S T U : Set ℕ}

private theorem exists_real (hG : G ∈ reals V) (hF : F ∈ reals V)
    (hf : ∀ q, Few (row F q) (capacity q)) :
    ∃ Z ∈ reals V, Fresh G Z ∧ (∀ q, ∃ r, Reports Z q r) ∧
      ∀ q v, v ∈ row F q → Covered Z (q, v) := by
  have hA := arithClosed_reals (V := V)
  have hp := Primrec₂.natPair
  obtain ⟨d, hd, he⟩ := exists_fun hA
    (R := fun q r ↦ r < radix q ∧ ∀ i ≤ q, ∀ v ∈ row F q, ¬ digit q v i = r)
    (by
      simp only [row, Set.mem_ofPred_eq, digit]
      arith hA [ar_mem hF, hp, primrec_radix, Primrec.nat_div, Num.primrec_pow, Primrec.nat_mod])
    (fun q ↦ exists_digit (few_iff.mp (hf q)))
  let Z := {n : ℕ | (n.unpair.1 = 0 ∧ d n.unpair.2.unpair.1 = n.unpair.2.unpair.2) ∨
    (n.unpair.1 = 1 ∧ n ∉ row (row G n.unpair.2) 3)}
  have hZ : Z ∈ reals V := by
    obtain ⟨D, hD, h⟩ : ∃ D : ℕ × ℕ → Prop, Ar (reals V) D ∧ ∀ q r, d q = r ↔ D (q, r) :=
      ⟨_, hd, fun _ _ ↦ Iff.rfl⟩
    refine mem_of_ar ?_
    simp only [Z, Set.mem_ofPred_eq, row, h]
    arith hA [Primrec.unpair, hp, hD, ar_mem hG]
  have hr (q : ℕ) : Reports Z q (d q) := by
    refine ⟨(he q).1, fun r ↦ ?_⟩
    simp [row, Z, eq_comm (a := r)]
  refine ⟨Z, hZ, fun n ↦ by simp [Z], fun q ↦ ⟨_, hr q⟩, fun q v hv ↦ ?_⟩
  exact (covered_iff (hr q)).mpr
    (mem_slit (he q).1 (fun i hi ↦ (he q).2 i hi v hv) (slot_le _ _))

/-- There is a complete record for every input, including arbitrary reals as well as
genuine earlier records. -/
theorem exists_record (hG : G ∈ reals V) : ∃ U ∈ reals V, Record G U := by
  obtain ⟨y, hy, hyG, F, hF, hf, hc⟩ :=
    exists_cover hG primrec_capacity eventually_le_capacity
  obtain ⟨Z, hZ, hz, hr, hsub⟩ := exists_real hG hF hf
  let S := {n : ℕ | Covered Z n.unpair}
  have hi : UAr V fun _ U n ↦ n ∈ U := UAr.mem_right .id
  have hS : S ∈ reals V := mem_of_ar
    (((uar_covered (Y := id) hi).specialize hG hZ).comp arithClosed_reals Primrec.unpair)
  have he (q v : ℕ) : v ∈ row S q ↔ Covered Z (q, v) := by simp [row, S]
  obtain ⟨U, hU, h, h₁, h₃, hw⟩ := exists_stageData hG hy hyG hS hZ
    (fun n e ht ↦ (hc n e ht).imp fun m hm q hq v hv ↦
      (he q v).mpr (hsub q v (hm q hq hv)))
    ((uar_fits (Y := id) hi).specialize hG hZ) (many_fitting G Z)
  refine ⟨U, hU, h, h₃ ▸ hz, h₃ ▸ hr, ?_, h₃ ▸ hw⟩
  rw [h₃]
  simpa only [slalom, h₁] using he

end TopologyByExample.Forcing.MeasuredModel.Slots
