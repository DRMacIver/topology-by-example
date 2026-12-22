/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedHigman
import Mathlib.Data.Fintype.BigOperators

/-!
# Cardinality of the Higman order with repeated points

The 161 fibres have consecutive sizes from 2 to 162.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.MarkedHigman

open FinitePoset FinitePoset.HigmanAspherical

/-- Sum the multiplicities over the 161 points of the order. -/
theorem size : #Space = 13202 := by
  rw [Space, mk_fintype, Fintype.card_sigma]
  simp only [Fintype.card_fin]
  have h : (∑ x : hopCode.Space, (x.val + 2)) = ∑ i : Fin 161, (i.val + 2) :=
    (Code.equivFin (c := hopCode)).sum_comp (fun i ↦ i.val + 2)
  rw [h, show (∑ i : Fin 161, (i.val + 2)) = 13202 by decide +kernel, Nat.cast_ofNat]

end TopologyByExample.MarkedHigman
