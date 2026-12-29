/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Group
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The central fibre in the braid presentation

The two generators can be recovered from a seventh root and a third root
of the same element. Thus this common power commutes with the whole group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

open TopologyByExample.GroupCert

/-- The first braid generator. -/
def a := braid.elem [0]

/-- The second braid generator. -/
def b := braid.elem [2]

/-- The element represented by the full twist. -/
def fibre := (a * b) ^ 3

theorem braid_relation : a * b * a = b * a * b := by
  have h : braid.elem (([0] ++ [2] ++ [0]) ++ invWord ([2] ++ [0] ++ [2])) = 1 :=
    PresentedGroup.one_of_mem ⟨_, List.mem_cons_self, rfl⟩
  rw [Pres.elem_append, Pres.elem_invWord, mul_inv_eq_one, Pres.elem_append,
    Pres.elem_append, Pres.elem_append, Pres.elem_append] at h
  exact h

theorem fibre_eq : fibre = a ^ 7 := by
  have h : braid.elem (powWord ([0] ++ [2]) 3 ++ invWord (powWord [0] 7)) = 1 :=
    PresentedGroup.one_of_mem ⟨_, List.mem_cons_of_mem _ (List.mem_singleton_self _), rfl⟩
  rw [Pres.elem_append, Pres.elem_invWord, mul_inv_eq_one, Pres.elem_powWord,
    Pres.elem_powWord, Pres.elem_append] at h
  exact h

theorem fibre_commute (g : braid.Group) : Commute fibre g := by
  have ha : Commute fibre a := fibre_eq.symm ▸ (Commute.refl a).pow_left 7
  have hb : Commute fibre b := by
    have h : Commute fibre (a * b) := (Commute.refl (a * b)).pow_left 3
    simpa using ha.inv_right.mul_right h
  have gen (s : Fin braid.gens) : Commute fibre (PresentedGroup.of s) := by
    change Fin 2 at s
    fin_cases s
    · exact (braid.elem_gen (show 0 < 2 by decide)) ▸ ha
    · exact (braid.elem_gen (show 1 < 2 by decide)) ▸ hb
  obtain ⟨w, rfl⟩ := braid.elem_surjective g
  refine braid.elem_induction (Q := Commute fibre) (Commute.one_right _)
    (fun l _ ih ↦ Commute.mul_right ?_ ih) w
  rcases braid.elem_letter l with ⟨s, h | h⟩ | h <;> rw [h]
  · exact gen s
  · exact (gen s).inv_right
  · exact Commute.one_right _

assert_standard_axioms fibre_commute

end TopologyByExample.FinitePoset.SmallOrders.Seifert
