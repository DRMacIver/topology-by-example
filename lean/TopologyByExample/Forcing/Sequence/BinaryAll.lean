/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Continuum
public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.TowerLength
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.BoundingNumber
public import TopologyByExample.Forcing.Cohen.Precaliber
public import TopologyByExample.Forcing.Cohen.Profiles
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.Logic.CountableModels
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.LadderChain
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.Preservation.PowerBounds
public import TopologyByExample.Forcing.Sentences.BlocksReals
import Mathlib.Tactic.TypeStar
import TopologyByExample.Forcing.Cohen.Gaps

/-!
# The set of finite binary sequences

The finite binary sequences form a countable set in the model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section BinaryFinSeqs

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- All finite binary sequences `2^{<ω} = finSeqs (zfNat 2)`. -/
def rndBinSeqs : ZFSet.{u} :=
  finSeqs (zfNat.{u} 2)

theorem rndBinSeqs_mem : rndBinSeqs.{u} ∈ M :=
  finSeqs_mem_of_mem (M := M)
    (TransitiveModel.trans (M := M) TransitiveModel.omega_mem (zfNat_mem_omega 2))

/-- `rndBinSeqs` is countable in `M`. -/
theorem isCountableIn_rndBinSeqs : IsCountableIn M (rndBinSeqs.{u}) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFW : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  refine isCountableIn_of_subset rndBinSeqs_mem hFW (fun s hs => ?_)
    (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hFW)
  obtain ⟨n, hn, hF⟩ := mem_finSeqs.mp hs
  refine mem_finSeqs.mpr ⟨n, hn, ⟨fun p hp => ?_, hF.2⟩⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨hx, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hy⟩

end BinaryFinSeqs

end TopologyByExample.Forcing
