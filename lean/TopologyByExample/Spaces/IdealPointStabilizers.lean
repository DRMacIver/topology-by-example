/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointActions
public import TopologyByExample.Theorems.OmegaLindelofPowers

/-!
# Point stabilizers, translations and finite-power covers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

namespace System

variable {D Y : Type} [TopologicalSpace Y] (I : System D)

variable [Nontrivial Y] [AddGroup Y] [IsTopologicalAddGroup Y]

/-- Translation by a nonzero constant moves every function. -/
theorem function_no_fixed : ¬HomeomorphismFixedPointProperty (I.Functions Y) := by
  obtain ⟨a, ha⟩ := exists_ne (0 : Y)
  let z : I.subgroup Y := ⟨fun _ ↦ a, continuous_const⟩
  change ¬HomeomorphismFixedPointProperty (I.subgroup Y)
  intro h
  obtain ⟨x, hx⟩ := h.out (Homeomorph.addRight z)
  exact ha (congrArg (fun y : I.subgroup Y ↦ y.val I.star)
    (add_eq_left.mp (show (x : I.subgroup Y) + z = x from hx)))

/-- Reindexing fixes zero. Conjugate by a translation to fix any
prescribed function instead. -/
theorem function_stabilizers [Infinite D] :
    ∀ x : I.Functions Y, ∃ f : I.Functions Y ≃ₜ I.Functions Y,
      f x = x ∧ f ≠ Homeomorph.refl _ := by
  classical
  change ∀ x : I.subgroup Y, ∃ f : I.subgroup Y ≃ₜ I.subgroup Y, f x = x ∧ f ≠ Homeomorph.refl _
  obtain ⟨B, hb, j, h⟩ := I.actions Y
  have := hb.to_subtype
  obtain ⟨a, b, hn⟩ := exists_pair_ne B
  obtain ⟨e, he⟩ := h (Equiv.swap a b)
  intro x
  let g := Homeomorph.addRight (x : I.subgroup Y)
  let f : I.subgroup Y ≃ₜ I.subgroup Y := I.reindex e
  refine ⟨g.symm.trans (f.trans g), ?_, fun hf ↦ hn ?_⟩
  · have h0 : f 0 = 0 := rfl
    change g (f (g.symm x)) = x
    have hg : g 0 = x := zero_add _
    rw [show g.symm x = 0 from g.symm_apply_eq.mpr hg.symm, h0, hg]
  apply j.injective
  have hmove : f (j a) = j b := by
    have h := he a
    rw [Equiv.swap_apply_left] at h
    exact h
  have hp := DFunLike.congr_fun hf (g (j a))
  change g (f (g.symm (g (j a)))) = g (j a) at hp
  have hstart : f (g.symm (g (j a))) = j b :=
    (congrArg f (g.symm_apply_apply _)).trans hmove
  exact (g.injective hp).symm.trans hstart

omit [Nontrivial Y] [AddGroup Y] [IsTopologicalAddGroup Y] in
theorem function_omega [SecondCountableTopology Y] (hl : LindelofSpace I.bits) :
    CoverGames.CountableSubcover .omega (I.Functions Y) :=
  CoverGames.countableSubcover_omega_iff_lindelof_fin.mpr fun n ↦ I.lindelof_power Y (Fin n) hl

end System

end TopologyByExample.IdealPoint
