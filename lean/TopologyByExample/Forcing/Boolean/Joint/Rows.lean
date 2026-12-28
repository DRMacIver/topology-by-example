/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.Recipe

/-!
# The Boolean partition into finite rows

Fix finitely many questions and vary their requested signs.
Each generic chooses an exact row. Distinct row values are disjoint,
and even with fixed background requirements their join is precisely
the value of the background. Empty rows have value zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Joint

open ZFSet

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {n : ℕ}
  (qs : Fin n → Request P) (b : Fin n → Bool) (rs : List (Request P)) {G : Set ZFSet.{u}}

/-- Retain each question's formula and environment and specify its
desired sign by the indicated bit. -/
def row : List (Request P) :=
  List.ofFn fun i => {qs i with sign := b i}

/-- Actual truth values on this filter, independent of requested signs. -/
def answers (G : Set ZFSet.{u}) : Fin n → Bool := by
  classical
  exact fun i => decide (Realize (genericExtension M.carrier P.P G)
    (qs i).formula (val G ∘ (qs i).env))

theorem answers_eq_true (i : Fin n) :
    answers qs G i = true ↔ Realize (genericExtension M.carrier P.P G)
      (qs i).formula (val G ∘ (qs i).env) := by
  classical
  exact decide_eq_true_iff

theorem holds_row_iff : Holds (row qs b) G ↔ answers qs G = b := by
  have he (i : Fin n) :
      ({qs i with sign := b i} : Request P).Holds G ↔ answers qs G i = b i := by
    cases b i <;> simp [Request.Holds, ← answers_eq_true qs i]
  constructor
  · intro h
    funext i
    exact (he i).mp (h _ (List.mem_ofFn.mpr ⟨i, rfl⟩))
  · intro h r hr
    obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hr
    exact (he i).mpr (congrFun h i)

theorem row_ne_bot_iff :
    value (row qs b ++ rs) ≠ ⊥ ↔
      ∃ G, IsGeneric P G ∧ answers qs G = b ∧ Holds rs G := by
  rw [value_ne_bot_iff_exists_generic]
  exact exists_congr fun _ => and_congr_right fun _ =>
    (holds_append _ _).trans (and_congr_left' (holds_row_iff qs b))

theorem rows_disjoint {a b : Fin n → Bool} (hne : a ≠ b) :
    Disjoint (value (row qs a ++ rs)) (value (row qs b ++ rs)) := by
  by_contra hn
  obtain ⟨G, _, ha, hb⟩ := (overlap_iff _ _).mp hn
  rw [holds_append, holds_row_iff] at ha hb
  exact hne (ha.1.symm.trans hb.1)

/-- The internal row values partition the background value, allowing
zero rows. Each generic meeting the background selects one row. -/
theorem rows_isLUB :
    IsLUB (Set.range fun b => value (row qs b ++ rs)) (value rs) := by
  constructor
  · rintro _ ⟨b, rfl⟩
    change value (row qs b ++ rs) ≤ value rs
    rw [value_append]
    exact inf_le_right
  · intro c hc
    apply ForcingPoset.le_iff_point.mpr
    intro G hg ht
    have ha : Holds (row qs (answers qs G) ++ rs) G :=
      (holds_append _ _).mpr ⟨(holds_row_iff _ _).mpr rfl, (point_value _ hg).mp ht⟩
    exact ForcingPoset.le_iff_point.mp (hc ⟨_, rfl⟩) G hg ((point_value _ hg).mpr ha)

/-- The same partition computes the ordinary external Boolean join. -/
theorem rows_iSup :
    (⨆ b, (value (row qs b ++ rs)).val) = (value rs).val := by
  have he := ForcingPoset.internal_isLUB_iff.mp (rows_isLUB qs rs)
  rw [← Set.range_comp] at he
  exact isLUB_iSup.unique he

/-- With strictness as the background, a row is nonzero exactly when
there is a one-step strict recipe for its endpoint. -/
theorem row_next_iff :
    M.Next (Endpoint (row qs b)) ↔ value (row qs b ++ [strict P]) ≠ ⊥ := by
  rw [next_iff, value_cons, value_append, value_singleton, inf_comm]

end TopologyByExample.Forcing.Joint
