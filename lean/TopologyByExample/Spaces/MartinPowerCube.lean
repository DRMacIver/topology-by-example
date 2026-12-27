/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerBinary
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence

/-!
# Countable dense homogeneity of the first uncountable Cantor cube

Martin's axiom supplies the matching homeomorphisms. Under CH
the obstruction for a power with continuum many coordinates applies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open Cardinal SetTheory SplitPower
open scoped Ordinal

private theorem omega_card : #OmegaOne = ℵ₁ := by
  change #(ω₁ : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

theorem cube_ma (hma : MartinsAxiomKappa ℵ₁) :
    CountableDenseHomogeneousSpace CantorCubeOmegaOne.Space :=
  binary_first omega_card hma

theorem cube_ch (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬CountableDenseHomogeneousSpace CantorCubeOmegaOne.Space :=
  continuum_not_cdh (X := Bool) (omega_card.trans hc.symm)

end TopologyByExample.MartinPower
