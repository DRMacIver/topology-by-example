/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.Meet

/-!
# Joint certificates over a countable transitive model

A single condition forcing the entire list is equivalent to a
nonzero meet and to the existence of one realizing generic. Universal
satisfaction corresponds to the top Boolean value. Overlap of two
values is the criterion for realizing two lists with one witness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Joint

open ZFSet

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {p : ZFSet.{u}}
  {G : Set ZFSet.{u}} (rs ts : List (Request P))

theorem forced_iff_generics (hp : p ∈ P.P) :
    Forced rs p ↔ ∀ G, IsGeneric P G → p ∈ G → Holds rs G := by
  rw [forced_iff rs hp, ForcingPoset.le_iff_point]
  exact forall_congr' fun _ => forall_congr' fun hg =>
    imp_congr (hg.point_atCondition hp) (point_value rs hg)

theorem value_le_iff_generics :
    value rs ≤ value ts ↔ ∀ G, IsGeneric P G → Holds rs G → Holds ts G := by
  rw [ForcingPoset.le_iff_point]
  exact forall_congr' fun _ => forall_congr' fun hg =>
    imp_congr (point_value rs hg) (point_value ts hg)

/-- One filter satisfies the whole list precisely when one condition
forces the whole list. -/
theorem exists_generic_iff :
    (∃ G, IsGeneric P G ∧ Holds rs G) ↔ ∃ p, Forced rs p := by
  constructor
  · rintro ⟨G, hg, he⟩
    apply (value_ne_bot_iff rs).mp
    intro hb
    have ht := (point_value rs hg).mpr he
    rw [hb, map_bot] at ht
    exact ht
  · rintro ⟨p, hp⟩
    obtain ⟨G, hg, he⟩ := exists_generic M P hp.1
    exact ⟨G, hg, (forced_iff_generics rs hp.1).mp hp G hg he⟩

theorem value_ne_bot_iff_exists_generic :
    value rs ≠ ⊥ ↔ ∃ G, IsGeneric P G ∧ Holds rs G :=
  (value_ne_bot_iff rs).trans (exists_generic_iff rs).symm

theorem forall_generic_iff :
    (∀ G, IsGeneric P G → Holds rs G) ↔ Forced rs P.one := by
  rw [forced_iff_generics rs P.one_mem_P]
  exact ⟨fun h G hg _ => h G hg, fun h G hg => h G hg hg.one_mem⟩

theorem value_eq_top_iff_forall_generic :
    value rs = ⊤ ↔ ∀ G, IsGeneric P G → Holds rs G :=
  (value_eq_top_iff rs).trans (forall_generic_iff rs).symm

/-- The test for using one witness for two lists is overlap of the
two Boolean values. Testing each for nonzeroness alone is insufficient. -/
theorem overlap_iff :
    ¬ Disjoint (value rs) (value ts) ↔ ∃ G, IsGeneric P G ∧ Holds rs G ∧ Holds ts G := by
  rw [disjoint_iff, ← value_append, ← ne_eq, value_ne_bot_iff_exists_generic]
  exact exists_congr fun _ => and_congr_right fun _ => holds_append rs ts

end TopologyByExample.Forcing.Joint
