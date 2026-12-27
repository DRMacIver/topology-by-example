/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemSquareSet
public import TopologyByExample.Spaces.LadderSystemSquareInduction
public import TopologyByExample.Spaces.LadderSystemPressingDown

/-!
# Stationary ladder spaces and reflection

A square sequence gives a stationary set of tips on which arbitrary
ladders work. Every subspace of size at most ℵ₁ has a point-countable
basis, although the entire space has none.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems

open Set Cardinal Order DowkerAlephTwo SquareSequence TopologicalSpace

theorem square_ladders (h : SquareOmegaOne) :
    ∃ S ⊆ limits Omega2, IsStationary S ∧
      ∀ (L : Ladders S) (T : Type) (tag : ℕ → T), L.SeparatesInitial tag := by
  obtain ⟨C, hC⟩ := h
  obtain ⟨S, hs, ht, ha⟩ := Square.stationary_sparse hC
  exact ⟨S, hs, ht, fun L _ tag ↦ Square.separates_initial L tag hC ha⟩

theorem square_reflection_failure (h : SquareOmegaOne) :
    ∃ (S : Set Omega2) (L : Ladders S),
      (L.system id).Graded ∧ IsStationary S ∧ L.SeparatesInitial id ∧
      (L.system id).SmallCuts ℵ₁ ∧ ¬ HasPointCountableBase (L.system id).Space := by
  obtain ⟨S, hs, ht, ha⟩ := square_ladders h
  let L := chooseLadders hs
  have hb := ha L ℕ id
  exact ⟨S, L, L.graded, ht, hb, hb.smallCuts (by rw [cof_omega2]; exact lt_succ _),
    L.not_pointCountable id aleph0_lt_cof_omega2 ht⟩

theorem first_limits_stationary : IsStationary (limits Omega1) := by
  have : Nonempty Omega1 := Cardinal.nonempty_ord_toType isRegular_aleph_one.ne_zero
  have hc : Order.cof Omega1 = ℵ₁ := (Ordinal.cof_toType _).trans isRegular_aleph_one.cof_ord
  exact limits_stationary (aleph0_lt_aleph_one.trans_eq hc.symm)

theorem first_not_pointCountable {T : Type} (L : Ladders (limits Omega1)) (tag : ℕ → T) :
    ¬ HasPointCountableBase (L.system tag).Space := by
  have hc : Order.cof Omega1 = ℵ₁ := (Ordinal.cof_toType _).trans isRegular_aleph_one.cof_ord
  have : IsRegularCardinalOrder Omega1 :=
    ⟨by rw [hc, Ordinal.type_toType]⟩
  exact L.not_pointCountable tag (aleph0_lt_aleph_one.trans_eq hc.symm)
    first_limits_stationary

end TopologyByExample.LadderSystems
