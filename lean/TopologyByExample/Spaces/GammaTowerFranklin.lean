/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerQSet
public import TopologyByExample.Spaces.FranklinRajagopalanSums

/-!
# A necessary condition for complete normality of tower spaces

The successor indices in the initial part yield an uncountable Q-set
if the initial part, its sum with the integers or the whole space is
completely normal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers

open Set Cardinal Order FranklinRajagopalanInitial

theorem initial_largeQ (h : CompletelyNormalSpace FranklinRajagopalanInitial) : LargeQ := by
  have hd := discreteTopology_range_indexPoint_succ
  obtain ⟨T, ht, he⟩ := qSet (isDiscrete_iff_discreteTopology.mpr hd)
  refine ⟨T, fun hc ↦ ?_, ht⟩
  have hu := (isClosedEmbedding_indexPoint.injective.comp
    (succ_strictMono (α := OmegaOne)).injective)
  have hh : #(range fun i : OmegaOne ↦ indexPoint (succ i)) = ℵ₁ := by
    rw [mk_range_eq (fun i : OmegaOne ↦ indexPoint (succ i)) hu, OmegaOne,
      mk_toType, Ordinal.card_omega]
  exact aleph0_lt_aleph_one.not_ge ((he.trans hh).ge.trans hc.le_aleph0)

theorem whole_largeQ (h : CompletelyNormalSpace FranklinRajagopalan) : LargeQ :=
  initial_largeQ (completelyNormalSpace_of_completelyNormalSpace h)

theorem sum_largeQ (h : CompletelyNormalSpace (FranklinRajagopalanInitial ⊕ ℕ)) : LargeQ :=
  initial_largeQ (completelyNormalSpace_sum_nat_iff.mp h)

end TopologyByExample.GammaTowers
