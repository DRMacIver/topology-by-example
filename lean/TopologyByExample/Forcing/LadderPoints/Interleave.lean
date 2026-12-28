/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Interleave
public import TopologyByExample.Forcing.ConvergenceModels.Small
public import TopologyByExample.Forcing.LadderPoints.Copy
import TopologyByExample.Forcing.ConvergenceModels.Iterations
import TopologyByExample.Forcing.LadderRows.Ground

/-!
# Uniformising ladders alongside free sets and compact points

The five reserved stages of the point construction are unchanged. At task stages use a
small copy of the ladder forcing, and at free stages with empty bookkeeping value use
the chosen iterand. The ladder forcing is totally proper, so the only stages adding
reals are those of the chosen iterand. For the chain condition we use the stationary set
of heights disjoint from the indices of the ladders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect LadderPoset
open BoundedQSet (tasks_mem)
open RowHitting (TotallyProper)

variable {M : CTM.{u}} {B : FarRelationRows.Book M} {b : ZFSet.{u}} {hb : b ∈ M.carrier}
  {R : CSIterSpec M (aleph2In M.carrier)} {E L T : ZFSet.{u}} {S : System M.carrier E L}

/-- A property common to the chosen iterand and all totally proper orders holds throughout. -/
theorem supplies_ladderPoints {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (hR : Supplies R Φ) (ht : ∀ N Q, TotallyProper N.carrier Q → Φ N Q) :
    Supplies (interleave B hb S.smallSpec R) Φ :=
  supplies_interleave (S.smallSpec_total.mono ht) hR ht

/-- The restricted isomorphism condition yields CH at all proper initial stages. -/
theorem chStages_ladderMix (hCH : CHIn M.carrier) (hR : Supplies R fun N Q ↦ IsPicIn N.carrier Q)
    (hT : T ∈ M.carrier) (hs : IsStationaryIn M.carrier T) (hd : ∀ δ ∈ T, δ ∉ E) :
    CHStages (mix S.smallSpec R (tasks_mem hb)) := by
  have hp : Supplies (mix S.smallSpec R (tasks_mem hb)) (PicStep M T) :=
    supplies_mix _ (S.smallSpec_picStep hd) (picStep_of_isPicIn hR T)
  have ha : PicAt (mix S.smallSpec R (tasks_mem hb)) T ∅ :=
    ⟨fun β hβ K hK ↦ (hp.stage β hβ K hK).1, hT, hs, empty_mem _,
      fun β hβ K hK ↦ (hp.stage β hβ K hK).2⟩
  exact ha.chStages hCH

@[inherit_doc chStages_ladderMix]
theorem chStages_ladderPoints (hCH : CHIn M.carrier) (hR : Supplies R fun N Q ↦ IsPicIn N.carrier Q)
    (hT : T ∈ M.carrier) (hs : IsStationaryIn M.carrier T) (hd : ∀ δ ∈ T, δ ∉ E) :
    CHStages (interleave B hb S.smallSpec R) :=
  chStages_ladderMix (hb := hb) hCH
    (supplies_mix _ hR (isFiller_reserved isFiller_freeThirds).pic) hT hs hd

/-- The conditions of the entire iteration are small, so copies are available at its stages. -/
theorem small_ladderMix (hR : SmallNames R) (ha : CHStages (mix S.smallSpec R (tasks_mem hb))) :
    (full (mix S.smallSpec R (tasks_mem hb))).P ⊆ PartitionForcing.Small M.carrier := by
  have hC : SmallNames S.smallSpec :=
    .of_forall (FarRelationRows.copyChoice _).orders.names_small
  exact (hC.mix hR _).conditions_of_chStages ha _ (ZFSet.mem_insert _ _)

@[inherit_doc small_ladderMix]
theorem small_ladderPoints (hR : SmallNames R) (ha : CHStages (interleave B hb S.smallSpec R)) :
    (full (interleave B hb S.smallSpec R)).P ⊆ PartitionForcing.Small M.carrier :=
  small_ladderMix (hb := hb)
    (hR.mix (.of_forall (isFiller_reserved isFiller_freeThirds).small) _) ha

/-- The ladder forcing occurs cofinally often, with the same generic extensions as its copies. -/
theorem cofinally_uniformises_mix (hB : IsPointBook M b) (hGCH : GCHIn M.carrier)
    (ha : CHStages (mix S.smallSpec R (tasks_mem hb)))
    (hSm : (full (mix S.smallSpec R (tasks_mem hb))).P ⊆ PartitionForcing.Small M.carrier) :
    Cofinally (mix S.smallSpec R (tasks_mem hb)) fun N Q ↦
      aleph1In N.carrier = aleph1In M.carrier → UniformisesStep E L N Q := by
  intro α hα
  obtain ⟨β, hβ, ht, hαβ⟩ := hB.cofinal_tasks α hα
  exact ⟨β, hβ, hαβ, fun hβ _ hK _ ↦ S.uniformisesStep_of_smallSpec ha hGCH hSm
    (.mix_left (tasks_mem hb) ht) hβ hK⟩

@[inherit_doc cofinally_uniformises_mix]
theorem cofinally_uniformises (hB : IsPointBook M b) (hGCH : GCHIn M.carrier)
    (ha : CHStages (interleave B hb S.smallSpec R))
    (hSm : (full (interleave B hb S.smallSpec R)).P ⊆ PartitionForcing.Small M.carrier) :
    Cofinally (interleave B hb S.smallSpec R) fun N Q ↦
      aleph1In N.carrier = aleph1In M.carrier → UniformisesStep E L N Q :=
  cofinally_uniformises_mix (hb := hb) hB hGCH ha hSm

/-- **Combining uniformisation and point principles.** An iterand preserving indexed rows
gives splitting columns, as well as small category uniformity. It remains to determine the
other cardinal characteristics and any additional property `J` of the extension. -/
theorem exists_ladder_points (A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hpic : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q)
    (hsmall : ∀ M, SmallNames (A M)) (hreal : ∀ M, Supplies (A M) AddsReal)
    (hrow : ∀ M, Supplies (A M) fun N Q ↦ IndexedRows.RowPreserving N.carrier Q)
    {s t d c a p : Bool} {J : CTM.{u} → Prop}
    (hv : ∀ (M : CTM.{u}), CHIn M.carrier → ∀ (B : FarRelationRows.Book M)
      {b : ZFSet.{u}} (hb : b ∈ M.carrier), IsPointBook M b →
      (∀ β ∈ aleph2In M.carrier, β ∈ offsets M 5 ∨ β ∈ offsets M 6 → ZFSet.pair β ∅ ∈ b) →
      ∀ {E L : ZFSet.{u}} (S : System M.carrier E L),
        CHStages (interleave B hb S.smallSpec (A M)) →
      ∀ G (hG : IsGeneric (full (interleave B hb S.smallSpec (A M))) G),
        MeagreUniformityEqAleph1In (finalModel hG).carrier →
        InvariantValues (finalModel hG).carrier s t d c false a p ∧ J (finalModel hG)) :
    ∃ N : CTM.{u}, (UniverseProfile.withoutTree false s t d c false a p).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier ∧
        SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
          SplittingColumns.SplittingColumnsIn N.carrier ∧ J N ∧
            LadderUniformisationIn N.carrier := by
  obtain ⟨M, hL, hD, -⟩ := exists_ctm_diamondStat.{u}
  have hGCH := gchIn_of_satisfies_axL hL
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨B⟩ := FarRelationRows.exists_book M hD
  obtain ⟨b, hb, hB, hclear⟩ := exists_isPointBook_clear hGCH
  obtain ⟨E, L, l, T, S, hc, hl, he, ht, hs, hd⟩ :=
    LadderPoset.exists_ground (diamondIn_of_satisfies_axL hL)
  let I := interleave B hb S.smallSpec (A M)
  have ha : CHStages I := chStages_ladderPoints hCH (hpic M) ht hs hd
  have hSm := small_ladderPoints (hsmall M) ha
  have hr : Supplies I fun N Q ↦ IndexedRows.RowPreserving N.carrier Q :=
    supplies_ladderPoints (hrow M) (fun _ _ ↦ IndexedRows.rowPreserving_of_totallyProper)
  obtain ⟨G, hG, -⟩ := exists_generic M (full I) (full I).one_mem_P
  have hn := csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
    (fun γ hγ K hK ↦ RowHitting.RowPreserving.of_indexed (hr.stage γ hγ K hK))
    (ZFSet.mem_insert _ _) hG
  obtain ⟨hv, hJ⟩ := hv M hCH B hb hB hclear S ha G hG hn
  obtain ⟨h, h2, hpp, hfp, hsq⟩ := interleave_profile_of_chStages hB hGCH (empty_mem _) ha hSm
    (hr.mono fun _ _ h ↦ h.chains) (hreal M) hG hv
  exact ⟨_, h, h2, hpp, hfp, hsq, (SplittingColumns.splittingColumnsIn_iff h2).mpr
    ⟨power_of_small ha hGCH hSm hG h2, SplittingColumns.smallTestsIn_of_chStages ha hr.stage hG⟩,
    hJ, ladderUniformisationIn_last ha (cofinally_uniformises hB hGCH ha hSm) S.index_mem hl he
      hc hG⟩

end TopologyByExample.Forcing.CompactPoints
