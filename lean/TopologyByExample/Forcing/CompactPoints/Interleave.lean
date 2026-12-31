/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.FreeThirds
public import TopologyByExample.Forcing.FarRelationRows.NoQSet
public import TopologyByExample.Forcing.FreePoints.SmallNames
public import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.SequentialModels.SizeBound
import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep

/-!
# Interleaving two cofinal iterands with compact point stages

One iterand occurs at task stages and the other at available stages. A totally
proper schedule takes care of free sequences, free sets of points, compact points
and Souslin trees. The two cofinal iterands determine the cardinal characteristics.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration BoundedQSet StageReflect FarQSetRows
open PartitionForcing PartitionForcing.SmallTrees
open FarRelationRows hiding withTree

variable {M : CTM.{u}} {b d : ZFSet.{u}} {B : FarRelationRows.Book M} {hb : b ∈ M.carrier}
  {C R : CSIterSpec M (aleph2In M.carrier)}

/-- The positions designated for tasks are cofinal. -/
theorem IsPointBook.cofinal_tasks (hB : IsPointBook M b) :
    ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, β ∈ tasks M b ∧ α ⊆ β := by
  intro α hα
  have hs : tag ∈ PartitionForcing.Small M.carrier :=
    small_trans (small_pair small_empty small_empty) (ZFSet.mem_pair.mpr (.inl rfl))
  obtain ⟨β, hβ, hαβ, _, hx⟩ := hB.late tag hs α hα
  exact ⟨β, hβ, (mem_tasks (isFunction_of_isFunc hB.func) hβ hx).mpr
    ⟨tag_ne_empty, ZFSet.mem_irrefl _⟩, hαβ⟩

/-- The properties supplied at task stages also occur cofinally. -/
theorem IsPointBook.cofinally_tasks {b : ZFSet.{u}} {B : FarRelationRows.Book M}
    {C R : CSIterSpec M (aleph2In M.carrier)}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (hB : IsPointBook M b) (hb : b ∈ M.carrier) (hC : Supplies C Φ) :
    Cofinally (interleave B hb C R) Φ := by
  intro α hα
  obtain ⟨β, hβ, ht, hαβ⟩ := hB.cofinal_tasks α hα
  exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ mix_of_mem (BoundedQSet.tasks_mem hb) hC hβ ht hK⟩

/-- A property preserved by the two iterands and totally proper forcings holds throughout. -/
theorem supplies_interleave {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (hC : Supplies C Φ) (hR : Supplies R Φ)
    (hT : ∀ N Q, RowHitting.TotallyProper N.carrier Q → Φ N Q) :
    Supplies (interleave B hb C R) Φ :=
  supplies_mix _ hC (supplies_mix _ hR ((isFiller_reserved isFiller_freeThirds).total.mono hT))

/-- Hypotheses on an iterand in the model without Q-sets. -/
structure PreservesChains (d : ZFSet.{u}) (S : CSIterSpec M (aleph2In M.carrier)) : Prop where
  /-- The isomorphism condition. -/
  pic : Supplies S fun N Q ↦ IsPicIn N.carrier Q
  /-- Small names for conditions. -/
  small : SmallNames S
  /-- Preservation for chains with auxiliary parameter `d`. -/
  chains : Supplies S fun N Q ↦ IndexedRows.ChainPreserving N.carrier Q d

/-- The full schedule obeys the same conditions as its two free iterands. -/
theorem PreservesChains.interleave (hC : PreservesChains d C) (hR : PreservesChains d R) :
    PreservesChains d (CompactPoints.interleave B hb C R) where
  pic := supplies_mix _ hC.pic (supplies_mix _ hR.pic (isFiller_reserved isFiller_freeThirds).pic)
  small := hC.small.mix
    (hR.small.mix (.of_forall (isFiller_reserved isFiller_freeThirds).small) _) _
  chains := supplies_interleave hC.chains hR.chains
    (fun _ _ h ↦ (IndexedRows.rowPreserving_of_totallyProper h).chains)

/-- Over GCH, small conditions and the `ℵ₂` chain condition imply that the power set
of `ω₁` is no larger than the continuum once `𝔠 = ℵ₂`. -/
theorem power_of_small {S : CSIterSpec M (aleph2In M.carrier)} (hAll : CHStages S)
    (hGCH : GCHIn M.carrier) (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G)
    (hc : ContinuumEqAleph2In (finalModel hG).carrier) :
    PowerAleph1EqContinuumIn (finalModel hG).carrier :=
  hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
    (powersetIn_aleph1_le_of_size M _ hGCH (hAll.isProper_stage (ZFSet.mem_insert _ _))
      hAll.aleph2CC (hasInjectionIn_trans (ForcingPoset.P_mem _)
        small_mem aleph2In_mem (hasInjectionIn_of_subset (ForcingPoset.P_mem _) hSm)
          (small_card hGCH)) hG) hc.1

/-- Models with free sets, compact points, free sequences and no Q-set. -/
theorem interleave_profile_of_chStages (hB : IsPointBook M b) (hGCH : GCHIn M.carrier)
    (hd : d ∈ M.carrier) (hAll : CHStages (interleave B hb C R))
    (hSm : (full (interleave B hb C R)).P ⊆ PartitionForcing.Small M.carrier)
    (hChains : Supplies (interleave B hb C R) fun N Q ↦ IndexedRows.ChainPreserving N.carrier Q d)
    (hr : Supplies R AddsReal)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (interleave B hb C R)) G) {s b' t c n a P : Bool}
    (hv : InvariantValues (finalModel hG).carrier s b' t c n a P) :
    (UniverseProfile.withoutTree false s b' t c n a P).Holds (finalModel hG).carrier ∧
      ContinuumEqAleph2In (finalModel hG).carrier ∧
        PointFamiliesFreeIn (finalModel hG).carrier ∧
          SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
            SeqCompactPointsFullIn (finalModel hG).carrier := by
  have hc := hAll.continuumEqAleph2In hG (hB.cofinally_available hb hr)
  have hQ := not_existsQSetIn_of_chStages hAll hd hChains.stage hG
  obtain ⟨hT, hPP, hFP, hSQ⟩ := points_of_freeThirds hB hGCH hAll hSm hG
  exact ⟨hv.holds_withoutTree (continuumEqAleph2In_implies_not_chIn hc)
    (iff_of_false Bool.false_ne_true (not_not_intro (power_of_small hAll hGCH hSm hG hc))) hT hQ,
    hc, hPP, hFP, hSQ⟩

@[inherit_doc interleave_profile_of_chStages]
theorem interleave_profile (hB : IsPointBook M b) (hGCH : GCHIn M.carrier) (hd : d ∈ M.carrier)
    (hC : PreservesChains d C) (hR : PreservesChains d R) (hr : Supplies R AddsReal)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (interleave B hb C R)) G) {s b' t c n a P : Bool}
    (hv : InvariantValues (finalModel hG).carrier s b' t c n a P) :
    (UniverseProfile.withoutTree false s b' t c n a P).Holds (finalModel hG).carrier ∧
      ContinuumEqAleph2In (finalModel hG).carrier ∧
        PointFamiliesFreeIn (finalModel hG).carrier ∧
          SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
            SeqCompactPointsFullIn (finalModel hG).carrier := by
  have hS := hC.interleave (B := B) (hb := hb) hR
  have hAll : AllPic (interleave B hb C R) := hS.pic.stage
  have hStages := hAll.chStages (gchIn_implies_chIn hGCH)
  exact interleave_profile_of_chStages hB hGCH hd hStages
    (hS.small.conditions_of_chStages hStages _ (ZFSet.mem_insert _ _)) hS.chains hr hG hv

end TopologyByExample.Forcing.CompactPoints
