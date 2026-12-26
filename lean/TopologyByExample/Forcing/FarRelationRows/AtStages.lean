/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.PartitionQSet.Partition
public import TopologyByExample.Forcing.ProperPreservation.Model
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.UnseparatedSteps.Iterate
public import TopologyByExample.Forcing.FarRelationRows.CopyRows
public import TopologyByExample.Forcing.FarRelationRows.CopyLines
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.SequentialModels.SizeBound

/-!
# Iterations with free sequences whose iterands have a given property

Let `Φ` be a property of posets which holds for all totally proper posets, and let all copies of the
iterands of `A` have it. Then all iterands of `withFree B (withTree B A)` have it
(`atStages_withTree`). This applies to row preservation, to the Laver property and to the
preservation of lines.

`exists_freeSequences_profile` gives a model for each iterand which adds reals, satisfies the
isomorphism condition, has small conditions and only row preserving copies. In this model every
splitting relation of being far has a free sequence of length `ω₁`, every increasing `ω₁`-tower has
two classes of steps which no set separates, there are no Souslin trees and no uncountable `Q`-sets,
and `𝔠 = 2^ℵ₁ = ℵ₂` and `𝔰 = 𝔟 = non(ℳ) = ℵ₁`. The remaining invariants depend on the iterand.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration StageReflect NamedOrder SymmetricSystems
open RowHitting (TotallyProper)

variable {M : CTM.{u}} {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- All copies of the poset have the property. -/
def CopiesHave (Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop) (N : CTM.{u})
    (Q : ForcingPoset N.carrier) : Prop :=
  ∀ R π, IsCopy R Q π → Φ N R

/-- **Properties of small copies.** -/
theorem supplies_copy_of {A : CSIterSpec M (aleph2In M.carrier)}
    (h : ∀ N Q, TotallyProper N.carrier Q → Φ N Q)
    (hA : Supplies A fun N Q ↦ TotallyProper N.carrier Q ∨ CopiesHave Φ N Q) :
    Supplies (copyChoice A).orders.spec Φ := by
  refine supplies_of_form _ fun β hβ P ho G hG r hX hr hor hf ↦ ?_
  rcases hf with hf | hf
  · obtain ⟨Q, -, h₁, h₂, h₃⟩ := A.stage_forced β hβ P ho
    rw [copy_form_iff hβ P ho hG Q h₁ h₂] at hf
    obtain ⟨⟨π, C⟩, -, ht⟩ := (copyF_iff hX hr hor _).mp hf
    rcases hA β hβ P ho Q h₁ h₂ h₃ G hG with hQ | hQ
    · exact h _ _ (ht hQ)
    · exact hQ _ _ C
  · exact h _ _ (totallyProper_trivial hf)

variable (B : Book M) {A : CSIterSpec M (aleph2In M.carrier)}

/-- The copies of the iterands of `withTree B A` have a property if those of `A` do. -/
theorem supplies_copy_withTree (h : ∀ N Q, TotallyProper N.carrier Q → Φ N Q)
    (hA : Supplies A (CopiesHave Φ)) : Supplies (copyChoice (withTree B A)).orders.spec Φ :=
  supplies_copy_of h (supplies_mix _ ((supplies_guess_isPicIn _ B).mono fun _ _ h ↦ .inl h.2)
    (hA.mono fun _ _ h ↦ .inr h))

/-- **All iterands of the iteration have a property** if it holds for all totally proper posets and
for all copies of the iterands of `A`. -/
theorem atStages_withTree (h : ∀ N Q, TotallyProper N.carrier Q → Φ N Q)
    (hA : Supplies A (CopiesHave Φ)) (γ : ZFSet.{u}) (hγ : γ ∈ aleph2In M.carrier)
    (K : Set ZFSet.{u})
    (hK : IsGeneric (csIterPoset M (withFree B (withTree B A)) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (withFree B (withTree B A)) hγ).eval hK) := by
  by_cases h1 : γ ∈ limits M
  · exact stage_limit (Φ := Φ) hγ hK (supplies_inf_totallyProper.mono fun N Q ↦ h N Q) h1
  by_cases h2 : γ ∈ nexts M
  · exact h _ _ (withFree_totallyProper hγ hK h1 h2)
  · exact stage_rest (Φ := Φ) hγ hK (supplies_copy_withTree B h hA) h1 h2

/-! ### The Laver property -/

/-- The Laver property depends only on the generic extensions, so it passes to copies. -/
theorem copiesHave_laver {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : ProperPreservation.HasLaverProperty Q) :
    CopiesHave (fun _ Q ↦ ProperPreservation.HasLaverProperty Q) N Q := by
  intro R π C H hH
  obtain ⟨H', hH', he⟩ := C.exists_extend hH
  have h := hQ H' hH'
  change ProperPreservation.Localizes _ _ (N.extend Q hH').carrier at h
  rw [he] at h
  exact h

/-- **A small meagre cover.** If the iterands of `A` have the Laver property, then `cov(ℳ) = ℵ₁` in
the last model. -/
theorem meagreCoveringEqAleph1In_withTree (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hL : Supplies A fun _ Q ↦ ProperPreservation.HasLaverProperty Q) {G : Set ZFSet.{u}}
    (hG : IsGeneric (full (withFree B (withTree B A))) G) :
    MeagreCoveringEqAleph1In (finalModel hG).carrier :=
  ProperPreservation.AllLaver.meagreCoveringEqAleph1In
    (atStages_withTree B (Φ := fun _ Q ↦ ProperPreservation.HasLaverProperty Q)
      (fun _ _ ↦ ProperPreservation.hasLaverProperty_of_totallyProper)
      (hL.mono fun _ _ ↦ copiesHave_laver))
    (allPic_withFree B (supplies_withTree_isPicIn (B := B) hA)).proper hCH hG

/-! ### Partitions into closed sets -/

/-- **A partition into `ℵ₁` closed sets.** If all copies of the iterands of `A` preserve the lines
of a partition in the ground model, then there is a partition of Cantor space into `ℵ₁` closed sets
in the last model. -/
theorem closedPartitionIn_withTree (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    {C D A' e X : ZFSet.{u}} (hL : PartitionQSet.Lines M.carrier C D A' e X)
    (hAl : Supplies A (CopiesHave fun N Q ↦
      PartitionTight.PreservesLines N.carrier Q C (PartitionTight.Index M.carrier) D X))
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (withFree B (withTree B A))) G) :
    ClosedPartitionIn (finalModel hG).carrier :=
  hL.closedPartitionIn (allPic_withFree B (supplies_withTree_isPicIn (B := B) hA)).proper
    (atStages_withTree B (Φ := fun N Q ↦
      PartitionTight.PreservesLines N.carrier Q C (PartitionTight.Index M.carrier) D X)
        (fun _ _ ↦ PartitionTight.preservesLines_of_totallyProper) hAl) hG

/-! ### The common part of the models -/

/-- **Models with free sequences for row preserving iterands.** Let `A` be an iterand over a model
of GCH with a book. Suppose that it adds reals, satisfies the isomorphism condition and has small
conditions, and that all its copies are row preserving. Suppose that `non(ℳ) = ℵ₁` implies in the
last model the values `d`, `c` and `P` for `𝔡 > ℵ₁`, `cov(ℳ) > ℵ₁` and for the existence of a
partition of Cantor space into `ℵ₁` closed sets. Then the last model has the corresponding profile
without Souslin trees and `Q`-sets, `2^ℵ₁ = 𝔠 = ℵ₂`, all splitting relations of being far have free
sequences of length `ω₁`, and all increasing `ω₁`-towers have two classes of steps which no set
separates. -/
theorem freeSequences_profile (hGCH : GCHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hs : Supplies A fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier)
    (hr : Supplies A AddsReal)
    (hrow : Supplies A (CopiesHave fun N Q ↦ IndexedRows.RowPreserving N.carrier Q))
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (withFree B (withTree B A))) G) {d c P : Bool}
    (hv : MeagreUniformityEqAleph1In (finalModel hG).carrier →
      InvariantValues (finalModel hG).carrier true false d c false false P) :
    (UniverseProfile.withoutTree false true false d c false false P).Holds
        (finalModel hG).carrier ∧
      ContinuumEqAleph2In (finalModel hG).carrier ∧
        SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
          UnseparatedStepsIn (finalModel hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hA' := supplies_withTree_isPicIn (B := B) hA
  have hAll := allPic_withFree B hA'
  have htp (N : CTM.{u}) (Q : ForcingPoset N.carrier) (h : TotallyProper N.carrier Q) :
      IndexedRows.RowPreserving N.carrier Q := IndexedRows.rowPreserving_of_totallyProper h
  have hrows := atStages_withTree B (Φ := fun N Q ↦ IndexedRows.RowPreserving N.carrier Q) htp hrow
  have hc := hAll.continuumEqAleph2In hCH hG
    (cofinally_withTree hA hGCH hs hr passesToCopies_addsReal)
  have hn : MeagreUniformityEqAleph1In (finalModel hG).carrier :=
    csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
      (fun γ hγ K hK ↦ RowHitting.RowPreserving.of_indexed (hrows γ hγ K hK))
      (ZFSet.mem_insert _ _) hG
  have hQ : ¬ ExistsQSetIn (finalModel hG).carrier :=
    not_existsQSetIn_withFree B hCH hA' (supplies_copy_withTree B
      (Φ := fun N Q ↦ IndexedRows.RowPreserving N.carrier Q) htp hrow) hG
  have hp : PowerAleph1EqContinuumIn (finalModel hG).carrier :=
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      (powersetIn_aleph1_le_of_size M _ hGCH (hAll.isProper_stage (ZFSet.mem_insert _ _))
        (hAll.aleph2CC hCH) (hasInjectionIn_trans (ForcingPoset.P_mem _)
          PartitionForcing.small_mem aleph2In_mem (hasInjectionIn_of_subset
            (ForcingPoset.P_mem _) (small_withFree B hA' hGCH)) (PartitionForcing.small_card hGCH))
        hG) hc.1
  obtain ⟨p, hpM, hp'⟩ := FarQSetRows.exists_isCoding M.carrier
  exact ⟨UniverseProfile.holds_withoutTree ((hv hn).cell_withoutTree false hc
      (iff_of_false Bool.false_ne_true (not_not_intro hp))) (noSouslinTree_withTree hA hGCH hG) hQ,
    hc, splittingFarHasFreeSequenceIn_withFree B hA' hGCH hG,
    FarQSetRows.unseparatedStepsIn_finalModel hAll hCH hpM hp' (fun γ hγ K hK ↦
      RowHitting.RowPreserving.of_indexed (hrows γ hγ K hK) _) hG⟩

end TopologyByExample.Forcing.FarRelationRows
