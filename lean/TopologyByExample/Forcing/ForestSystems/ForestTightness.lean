/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.ForestPic
public import TopologyByExample.Forcing.ForestSystems.CopyStage
public import TopologyByExample.Forcing.ForestSystems.SystemTightness
public import TopologyByExample.Forcing.CompactLSpaces.LadderTightness
public import TopologyByExample.Forcing.BoundedQSet.Decide
public import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Preserving a fixed family of node systems at the forest stage

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R p q h E F a b x y : ZFSet.{u}} {j : ℕ}

open Approximation PartitionForcing.Different RowHitting

/-- All base ordinals of the original family are treated together. -/
@[expose] def TightAt (M : CTM.{u}) (S : ZFSet.{u}) (N : CTM.{u}) : Prop :=
  ∀ b ∈ aleph1In M.carrier, IsTight N.carrier (finSeqs ZFSet.omega)
    (objects M.carrier S b) (lefts M.carrier S b) (rights M.carrier S b)

/-- A successor step for the induction on the original node family. -/
@[expose] def KeepsNodes (M : CTM.{u}) (S : ZFSet.{u}) (N : CTM.{u})
    (Q : ForcingPoset N.carrier) : Prop :=
  M.carrier ⊆ N.carrier → aleph1In N.carrier = aleph1In M.carrier →
    TightAt M S N → ∀ G (hG : IsGeneric Q G), TightAt M S (N.extend _ hG)

variable {M N : CTM.{u}} {S : ZFSet.{u}}

theorem keepsNodes_of_tight (hs : IsSplittingNodes M.carrier S)
    {Q : ForcingPoset N.carrier} (h : KeepsTight N Q) : KeepsNodes M S N Q := by
  intro hMN h1 ht G hG b hb
  exact h _ _ _ _ _ ((isApprox hs.mem (TransitiveModel.trans aleph1In_mem hb)
    hs.coherent).mono hMN h1) (ht b hb) G hG

/-- The forest step is bounding, including in models with no Souslin trees. -/
theorem forest_givesBounding (N : CTM.{u}) : GivesBounding N (forestPoset N.carrier) := by
  by_cases hn : ∃ x, x ∈ forestNodes N.carrier
  · exact fun _ hG ↦ bounding_sysPoset isThinTree_forest hn hG
  · exact PartitionPromise.givesBounding_of_totallyProper (totallyProper_of_subsingleton
      fun p hp q hq ↦ (forest_single hn p hp).trans (forest_single hn q hq).symm)

/-- In an intermediate extension with the same first uncountable ordinal, the forest step
preserves the tight systems of the original splitting nodes. -/
theorem forest_keepsNodes (hs : IsSplittingNodes M.carrier S) (N : CTM.{u}) :
    KeepsNodes M S N (forestPoset N.carrier) := by
  by_cases hn : ∃ x, x ∈ forestNodes N.carrier
  · intro hMN h1 ht G hG b hb
    have hc := hs.copyData_of_extension hMN h1 isThinTree_forest ht
    have ha := hc.isTight_sysPoset hn (h1.symm ▸ hb) hG
    rwa [objects_congr h1, lefts_congr h1, rights_congr h1] at ha
  · exact keepsNodes_of_tight hs (keepsTight_of_finitelyDecisive
      (BoundedQSet.finitelyDecisive_of_single (forest_single hn)))

assert_standard_axioms forest_keepsNodes
assert_standard_axioms forest_givesBounding

end TopologyByExample.Forcing.CompactLSpaces
