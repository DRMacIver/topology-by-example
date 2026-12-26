/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Semantics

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
  simp only [forced_iff rs hp, ForcingPoset.le_iff_point, forcing_simps]

theorem value_le_iff_generics :
    value rs ≤ value ts ↔ ∀ G, IsGeneric P G → Holds rs G → Holds ts G := by
  simp only [ForcingPoset.le_iff_point, forcing_simps]

/-- One filter satisfies the whole list precisely when one condition
forces the whole list. -/
theorem exists_generic_iff :
    (∃ G, IsGeneric P G ∧ Holds rs G) ↔ ∃ p, Forced rs p := by
  simp only [← value_ne_bot_iff, ForcingPoset.ne_bot_iff_point, forcing_simps, exists_prop]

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
