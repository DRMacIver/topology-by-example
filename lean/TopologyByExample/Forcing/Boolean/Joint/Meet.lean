/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.Request

/-!
# The meet certificate for a finite list

A condition forces the list if its principal value lies below the
meet of the signed truth values. A generic gives all the requested
answers if its point hits the meet. The empty list has value top.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Joint

open ZFSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
  {p : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The conjunction is evaluated on the one indicated filter. -/
def Holds (rs : List (Request P)) (G : Set ZFSet.{u}) : Prop :=
  ∀ r ∈ rs, r.Holds G

/-- The same condition forces all the requested signs. Membership is
included to cover the empty list. -/
def Forced (rs : List (Request P)) (p : ZFSet.{u}) : Prop :=
  p ∈ P.P ∧ ∀ r ∈ rs, Forces P r.signed p r.env

/-- Meet of the signed truth values in the internal algebra. -/
def value : List (Request P) → P.completion
  | [] => ⊤
  | r :: rs => r.value ⊓ value rs

variable (r : Request P) (rs ts : List (Request P))

@[simp]
theorem holds_nil : Holds ([] : List (Request P)) G := by simp [Holds]

@[simp]
theorem holds_cons : Holds (r :: rs) G ↔ r.Holds G ∧ Holds rs G := by simp [Holds]

@[simp]
theorem holds_append : Holds (rs ++ ts) G ↔ Holds rs G ∧ Holds ts G := by
  simp [Holds, or_imp, forall_and]

@[simp]
theorem value_nil : value ([] : List (Request P)) = ⊤ := rfl

@[simp]
theorem value_cons : value (r :: rs) = r.value ⊓ value rs := rfl

theorem value_singleton : value [r] = r.value := by simp

theorem value_append : value (rs ++ ts) = value rs ⊓ value ts := by
  induction rs with
  | nil => simp
  | cons r rs ih => simp [ih, inf_assoc]

theorem value_flip_pair : value [r, r.flip] = ⊥ := by
  rw [value_cons, value_singleton, Request.flip_value, inf_compl_eq_bot]

theorem le_value_iff (a : P.completion) : a ≤ value rs ↔ ∀ r ∈ rs, a ≤ r.value := by
  induction rs with
  | nil => simp
  | cons _ _ ih => simp only [value_cons, le_inf_iff, ih, List.forall_mem_cons]

theorem point_value (hg : IsGeneric P G) : hg.point (value rs) ↔ Holds rs G := by
  induction rs with
  | nil => rw [value_nil, map_top]; exact iff_of_true trivial holds_nil
  | cons r rs ih =>
    rw [value_cons, holds_cons, map_inf]
    exact and_congr (r.point_value hg) ih

theorem forced_iff (hp : p ∈ P.P) : Forced rs p ↔ P.atCondition hp ≤ value rs := by
  rw [Forced, and_iff_right hp, le_value_iff]
  exact forall_congr' fun r => forall_congr' fun _ => (r.le_value_iff hp).symm

theorem value_eq_top_iff : value rs = ⊤ ↔ Forced rs P.one := by
  rw [eq_top_iff, le_value_iff, Forced, and_iff_right P.one_mem_P]
  exact forall_congr' fun r => forall_congr' fun _ =>
    (eq_top_iff.symm.trans (P.truthValue_eq_top_iff r.signed r.mem))

theorem value_ne_bot_iff : value rs ≠ ⊥ ↔ ∃ p, Forced rs p := by
  constructor
  · intro h
    have he : (value rs).val ≠ ⊥ := fun h' => h (Subtype.ext h')
    obtain ⟨p, hp⟩ := RO.ne_bot_iff.mp he
    exact ⟨_, (forced_iff rs (OrderDual.ofDual p).property).mpr
      (RO.principal_le_iff.mpr hp)⟩
  · rintro ⟨p, hp⟩ he
    have ha := (forced_iff rs hp.1).mp hp
    rw [he] at ha
    exact RO.principal_ne_bot (P.cond p hp.1) (bot_unique ha)

end TopologyByExample.Forcing.Joint

namespace TopologyByExample.Forcing.CTM

/-- Recognise a goal by a single finite list of signed requests on each forcing. -/
def ByRequests (M : CTM.{u}) (φ : CTM.{u} → Prop) : Prop :=
  ∀ P : ForcingPoset M.carrier, ∃ rs : List (Joint.Request P),
    ∀ G (hg : IsGeneric P G), Joint.Holds rs G ↔ φ (M.extend P hg)

end TopologyByExample.Forcing.CTM
