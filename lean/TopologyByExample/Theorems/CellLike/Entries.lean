/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.WordBoundary
public import TopologyByExample.Theorems.CellLike.Rows

/-!
# Base and fibre degrees in the transgression matching

Moving a fibre generator raises total degree by one, and weight by its
base degree. At the selected index this gives the correct bidegree of
the leading differential.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {B E X : SSet.{0}} {f : E ⟶ B} {C : Charts f X}
  {I J K : Type*} [LinearOrder K]

namespace Transgressive

variable (T : Transgressive C K) (U : Family B J) (V : Family X I) {k l : K}
  {z : Row J K I}

theorem move_wt (z : Row J K I) (k : K) :
    (T.extended U).deg (z.move k).1 = (T.extended U).deg z.1 + T.base.deg k := by
  rw [Family.times_deg, Row.move, Family.times_deg]
  dsimp only
  rw [Family.powers_deg_cons, add_comm (T.base.deg k), add_assoc]

theorem move_val (z : Row J K I) (k : K) :
    (T.extended U).val (z.move k).1 = (T.extended U).val z.1 * cl (T.a k) := by
  rw [Family.times_val, Row.move, Family.times_val]
  dsimp only
  rw [Family.powers_val_cons, mul_comm (T.base.val k), ← mul_assoc]
  simp only [base]

theorem move_deg (hk : k ∈ z.2.1) :
    (T.extended U).deg (z.move k).1 + (T.attached V).deg (z.move k).2 =
      (T.extended U).deg z.1 + (T.attached V).deg z.2 + 1 := by
  rw [T.move_wt, Family.times_deg T.fibre.simple, Family.times_deg T.fibre.simple,
    T.fibre.simple_deg_erase hk]
  change _ + (T.deg k + 1) + (T.fibre.simple.deg (z.2.1.erase k) + V.deg z.2.2) =
    _ + (T.deg k + _ + _) + 1
  omega

theorem move_same (hk : k ∈ z.2.1) (hl : l ∈ z.2.1) (he : T.base.deg k = T.base.deg l) :
    (T.extended U).deg (z.move k).1 = (T.extended U).deg (z.move l).1 ∧
    (T.attached V).deg (z.move k).2 = (T.attached V).deg (z.move l).2 := by
  have h₁ := T.move_deg U V hk
  have h₂ := T.move_deg U V hl
  rw [T.move_wt, T.move_wt]
  rw [T.move_wt] at h₁ h₂
  omega

/-- Pairing at the least index present in the base powers or fibre factors. -/
def matching : Matching (T.extended U) (T.attached V) where
  source := Row.Source
  dest := Row.dest
  inj _ _ := Row.dest_inj
  target _ := Row.dest_not_source
  degree z hz := by
    obtain ⟨k, hk⟩ := hz
    rw [hk.dest_eq]
    exact T.move_deg U V hk.1
  jump z hz := by
    obtain ⟨k, hk⟩ := hz
    rw [hk.dest_eq, T.move_wt]
    exact Nat.add_le_add_left (T.two_le k) _

theorem free_iff : (T.matching U V).Free z ↔ z.1.2 = 0 ∧ z.2.1 = ∅ :=
  Row.free_iff

variable {V} (L : Lifts C V)

/-- Product representing a row of the calculation. -/
abbrev entry := (T.lifts L).product (T.extended U)

theorem d_entry (z : Row J K I) :
    d (T.entry U L z) = cup (pull f ((T.extended U).val z.1).val)
      (d (word T.b (L.b z.2.2) z.2.1)) :=
  (T.lifts L).d_product _ z

theorem d_entry_free (hL : L.Closed) (hz : (T.matching U V).Free z) :
    d (T.entry U L z) = 0 := by
  rw [T.d_entry, (T.free_iff U V).mp hz |>.2, word_empty, hL, map_zero]

theorem d_entry_weight (hL : L.Closed) (hT : Monotone T.deg) (hz : Row.Select z k) :
    W f ((T.extended U).deg (z.move k).1) (d (T.entry U L z)) := by
  rw [T.move_wt, T.d_entry]
  exact (weight_pull f ((T.extended U).pure z.1) (H.normal _)).on_cup
    (T.leading_weight L hL z.2 fun j hj ↦
      Nat.succ_le_succ (hT (hz.2 j (Row.mem_support.mpr (.inr hj)))))

end Transgressive

end TopologyByExample.CellLike
