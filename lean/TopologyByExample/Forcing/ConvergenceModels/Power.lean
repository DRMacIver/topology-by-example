/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Iterations
public import TopologyByExample.Forcing.ConvergenceModels.OmegaHitting
public import TopologyByExample.Forcing.JointProfiles.Power
import TopologyByExample.Forcing.ConvergenceModels.LastStep
import TopologyByExample.Forcing.Laver.Splitting
import TopologyByExample.Forcing.MillerModels.CollapseModels
import TopologyByExample.Forcing.SouslinFree.Countable.Iterand

/-!
# Two uses of a row-preservation hypothesis

The preservation proof used to calculate splitting or category in an iteration also gives
small hitting families. In the indexed case it gives small tests for filters. These tests
yield splitting columns when the final step puts the power set of `ω₁` at the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation RowHitting

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- Keep the small hitting conclusion of the proof that the splitting number is small. -/
theorem ProperIteration.AllPic.splitting_and_hitting (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (LaverHitting.Successor.stage S hγ) K),
      RowPreservingFor (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) tailRows)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      AfterPower (M.extend _ hG) fun _ N ↦ SmallHittingIn N.carrier := by
  have hs := hAll.smallHittingIn hCH hrow hG
  exact ⟨hs.splittingNumberEqAleph1In, fun step hc ↦ (step.last.smallHittingIn_iff hc).mpr hs⟩

/-- Small hitting in both models, with splitting columns in the small-power model. -/
abbrev SplittingColumns.Hitting (power : Bool) (N : CTM.{u}) : Prop :=
  SmallHittingIn N.carrier ∧ (power = false → SplittingColumns.SplittingColumnsIn N.carrier)

/-- Indexed row preservation gives small uniformity and conclusions for both choices of power. -/
theorem ProperIteration.AllPic.uniformity_and_columns (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (LaverHitting.Successor.stage S hγ) K),
      IndexedRows.RowPreserving (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
      AfterPower (M.extend _ hG) SplittingColumns.Hitting := by
  have hr := fun γ hγ K hK ↦ RowPreserving.of_indexed (hrow γ hγ K hK)
  have hs := hAll.smallHittingIn hCH (fun γ hγ K hK ↦ hr γ hγ K hK _) hG
  have ht := SplittingColumns.smallTestsIn_iteration hAll hrow hCH hG
  exact ⟨csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2 hr
    (ZFSet.mem_insert _ _) hG,
    fun step hc ↦ ⟨(step.last.smallHittingIn_iff hc).mpr hs,
      fun hp ↦ step.last.splittingColumnsIn hc ht (step.small hc hp)⟩⟩

end TopologyByExample.Forcing

