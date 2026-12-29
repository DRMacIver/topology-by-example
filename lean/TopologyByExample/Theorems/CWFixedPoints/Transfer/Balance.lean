/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Pairs
public import Mathlib.Logic.Relation
import Mathlib.Algebra.Group.Subgroup.Finite
import Mathlib.Algebra.Module.BigOperators

/-!
# Balancing charges on a finite connected system

One relation permits integer transfers along directed links, the other
permits opposite signs assigned to two cells. These corrections form a
subgroup containing every difference of basis vectors along a link.
Connectivity therefore makes every assignment of total zero correctable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.FixedPointIndex

variable {ι : Type} [Fintype ι] [DecidableEq ι] (A B : ι → ι → Prop)
  (hB : ∀ i j, B i j → B j i)

private def corrections : AddSubgroup (ι → ℤ) where
  carrier := {d | ∃ (P : Pairs B) (F : ι → ι → ℤ), (∀ i j, F i j ≠ 0 → A i j) ∧
    ∀ i, d i = P.charge i + (∑ j, F j i) - (∑ j, F i j)}
  zero_mem' := by
    refine ⟨Pairs.empty B, 0, fun i j h ↦ (h rfl).elim, ?_⟩
    intro i
    simp [Pairs.empty_charge]
  add_mem' := by
    rintro d e ⟨P, F, hF, hd⟩ ⟨Q, G, hG, he⟩
    refine ⟨P.combine Q, F + G, ?_, ?_⟩
    · intro i j h
      by_cases hf : F i j = 0
      · exact hG i j (by simpa [hf] using h)
      exact hF i j hf
    intro i
    simp only [Pi.add_apply, Pairs.combine_charge, Finset.sum_add_distrib, hd, he]
    omega
  neg_mem' := by
    rintro d ⟨P, F, hF, hd⟩
    refine ⟨P.reverse hB, -F, ?_, ?_⟩
    · exact fun i j h ↦ hF i j (by simpa using h)
    intro i
    simp only [Pi.neg_apply, Pairs.reverse_charge, Finset.sum_neg_distrib, hd]
    omega

private theorem link_charge {i j : ι}
    (h : Relation.EqvGen (fun i j ↦ A i j ∨ B i j) i j) :
    unitCharge j - unitCharge i ∈ corrections A B hB := by
  induction h with
  | rel i j h =>
    rcases h with h | h
    · let F (a b : ι) : ℤ := if i = a then unitCharge j b else 0
      refine ⟨Pairs.empty B, F, ?_, ?_⟩
      · intro a b hab
        by_cases ha : i = a
        · subst a
          by_cases hb : j = b
          · exact hb ▸ h
          simp [F, unitCharge, hb] at hab
        simp [F, ha] at hab
      intro a
      simp [F, Pairs.empty_charge, unitCharge, Finset.sum_ite_irrel]
    refine ⟨Pairs.single (hB _ _ h), 0, fun a b hab ↦ (hab rfl).elim, ?_⟩
    intro a
    simp [Pairs.single_charge]
  | refl i => simp
  | symm i j _ ih =>
    simpa only [neg_sub] using (corrections A B hB).neg_mem ih
  | trans i j k _ _ ih ih' =>
    simpa only [sub_add_sub_cancel] using (corrections A B hB).add_mem ih' ih

include hB in
theorem balance (hc : ∀ i j, Relation.EqvGen (fun i j ↦ A i j ∨ B i j) i j)
    (d : ι → ℤ) (hd : ∑ i, d i = 0) :
    ∃ (P : Pairs B) (F : ι → ι → ℤ), (∀ i j, F i j ≠ 0 → A i j) ∧
      ∀ i, d i + P.charge i + (∑ j, F j i) - (∑ j, F i j) = 0 := by
  have hm : -d ∈ corrections A B hB := by
    cases isEmpty_or_nonempty ι with
    | inl h =>
      rw [show -d = 0 from funext fun i ↦ isEmptyElim i]
      exact (corrections A B hB).zero_mem
    | inr h =>
      obtain ⟨a⟩ := h
      have he : ∑ i, d i • (unitCharge a - unitCharge i) = -d := by
        simp_rw [smul_sub]
        rw [Finset.sum_sub_distrib, ← Finset.sum_smul, hd, zero_smul, zero_sub]
        congr 1
        funext j
        simp [Finset.sum_apply, unitCharge, mul_ite]
      rw [← he]
      exact (corrections A B hB).sum_mem fun i _ ↦
        (corrections A B hB).zsmul_mem (link_charge A B hB (hc i a)) _
  obtain ⟨P, F, hf, h⟩ := hm
  refine ⟨P, F, hf, fun i ↦ ?_⟩
  have hi := h i
  rw [Pi.neg_apply] at hi
  omega

end TopologyByExample.FixedPointIndex
