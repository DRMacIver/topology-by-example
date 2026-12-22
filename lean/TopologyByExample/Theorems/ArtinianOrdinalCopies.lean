/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinalModels
import TopologyByExample.Theorems.LocalProperties

/-!
# Distinguishing well-ordered components of one cardinality

The lower topology recovers the order type. Repeating a nonzero ordinal
in an ordered sum increases its order type but preserves its cofinality
and, for an infinite ordinal, also its cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ
open Ordinal hiding univ

namespace TopologyByExample.LowerOrdinal

universe u

/-- Homeomorphic lower ordinal spaces have the same order type. -/
theorem eq_of_homeomorph {a b : Ordinal.{u}} (e : LowerOrdinal a ≃ₜ LowerOrdinal b) :
    a = b := by
  have h : StrictMono e :=
    (Topology.IsLowerSet.monotone_iff_continuous.mpr e.continuous).strictMono_of_injective
      e.injective
  let g : LowerOrdinal a ≃o LowerOrdinal b := ⟨e.toEquiv, h.le_iff_le⟩
  exact (type_eq a).symm.trans ((Ordinal.type_eq.mpr ⟨g.toRelIsoLT⟩).trans (type_eq b))

/-- Repeating an infinite ordinal in an ordered sum gives a strictly
different component with the same cardinality and cofinality. -/
theorem repeat_order {a : Ordinal.{u}} (ha : ℵ₀ ≤ a.card) :
    a < a + a ∧ (a + a).card = a.card ∧ (a + a).cof = a.cof ∧
    ¬LocallyFiniteSpace (LowerOrdinal (a + a)) ∧
    (LocallyCountableSpace (LowerOrdinal (a + a)) ↔ a.card ≤ ℵ₀) ∧
    ∀ b : Ordinal.{u}, Nonempty (LowerOrdinal a ≃ₜ LowerOrdinal b) → a = b := by
  have hw : ω ≤ a := by rwa [← ord_aleph0, ord_le]
  have h := omega0_pos.trans_le hw
  have hh := lt_add_of_pos_right a h
  have hm : (a + a).card = a.card := by rw [card_add, Cardinal.add_eq_left ha le_rfl]
  refine ⟨hh, hm, Ordinal.cof_add _ h.ne', fun k ↦ (hw.trans_lt hh).not_ge
    ((locallyFinite_iff _).mp k), ⟨fun k ↦ ?_, fun k ↦ ?_⟩, fun _ e ↦ eq_of_homeomorph e.some⟩
  · have hl : a < ω₁ := hh.trans_le ((locallyCountable_iff _).mp k)
    rwa [← ord_aleph 1, lt_ord, lt_aleph_one_iff] at hl
  have : Countable (LowerOrdinal (a + a)) := mk_le_aleph0_iff.mp (by
    rw [cardinality, hm]
    exact k)
  exact LocallyCountableSpace.of_countable

end TopologyByExample.LowerOrdinal
