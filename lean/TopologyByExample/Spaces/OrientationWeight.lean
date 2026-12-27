/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrientationLayers
public import TopologyByExample.Spaces.OrientationDegrees
public import TopologyByExample.Cardinals.ClosedPseudocharacterBounds
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Cardinals.SparseTwin002
import Mathlib.Tactic.TypeStar

/-!
# Cardinality and weight of the orientation space

Encode each finite term in prefix order. The basis of finite
prescriptions has cardinality at most that of the set of names.
Closed pseudocharacter gives the reverse bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.OrientationSpace

universe u

open Cardinals

variable {α : Type u}

local notation "V" => OrientationSpace α

private def code : V → List (Option α) → List (Option α)
  | plain a, r => some a :: r
  | step x y z, r => none :: code x (code y (code z r))

private theorem decode (x : V) : ∀ (y : V) (s t : List (Option α)),
    code x s = code y t → x = y ∧ s = t := by
  induction x with
  | plain a =>
    rintro (b | ⟨x, y, z⟩) s t h
    · simp only [code, List.cons.injEq, Option.some.injEq] at h
      exact ⟨congrArg plain h.1, h.2⟩
    simp [code] at h
  | step x y z ihx ihy ihz =>
    rintro (d | ⟨a, b, c⟩) s t h
    · simp [code] at h
    obtain ⟨ha, h₁⟩ := ihx a (code y (code z s)) (code b (code c t)) (List.cons.inj h).2
    obtain ⟨hb, h₂⟩ := ihy b (code z s) (code c t) h₁
    obtain ⟨hc, he⟩ := ihz c s t h₂
    exact ⟨by rw [ha, hb, hc], he⟩

variable [Infinite α]

/-- An infinite set of names has the same cardinality as the space. -/
theorem cardinality : #V = #α := by
  refine le_antisymm ?_ (mk_le_of_injective (f := plain) fun _ _ ↦ plain.inj)
  refine (mk_le_of_injective (f := fun x : V ↦ code x []) fun x y h ↦
    (decode x y [] [] h).1).trans_eq ?_
  rw [mk_list_eq_mk, mk_option, Cardinal.add_one_eq (aleph0_le_mk α)]

/-- The finite prescriptions constitute a basis of the required size. -/
theorem weight_le : weight V ≤ #α := by
  refine (weight_le_iff (aleph0_le_mk α)).mpr ⟨_, basis, mk_range_le.trans_eq ?_⟩
  rw [mk_finset_of_infinite, mk_prod, cardinality, lift_id, Cardinal.mul_eq_self (aleph0_le_mk α)]

/-- Closed pseudocharacter attains the size of the space. -/
theorem closedPseudocharacter_eq : closedPseudocharacter V = #α :=
  le_antisymm ((closedPseudocharacter_le_character _).trans
    ((character_le_weight _).trans weight_le)) mk_le_closedPseudocharacter

/-- The extent attains the size of the space. -/
theorem extent_eq : extent V = #α := by
  obtain ⟨hc, hd⟩ := plain_closed_discrete (α := α)
  refine le_antisymm ?_ (le_trans ?_ (mk_le_extent hc hd))
  · exact (extent_le_iff (aleph0_le_mk α)).mpr fun s _ _ ↦ (mk_set_le s).trans_eq cardinality
  exact mk_le_of_injective (f := fun a : α ↦ (⟨plain a, mem_range_self a⟩ : range plain))
    (fun _ _ h ↦ plain.inj (congrArg Subtype.val h))

end TopologyByExample.OrientationSpace
