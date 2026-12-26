/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.LaverAlternation.Iteration
public import TopologyByExample.Forcing.MeasuredModel.Rows
public import TopologyByExample.Forcing.FilterLaver.SoleIterand
import TopologyByExample.Forcing.BoundedQSet.NoSouslin
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.CreatureTower.Covering
import TopologyByExample.Forcing.LaverAlternation.Souslin
import TopologyByExample.Forcing.MeasuredModel.Param
import TopologyByExample.Forcing.PartitionQSet.Trees
import TopologyByExample.Forcing.SuppliedRates.Base
import TopologyByExample.Forcing.SuppliedRates.Splitting
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.FilterLaver.SoleOneStep
import TopologyByExample.Forcing.FreePoints.LargeStages
import all TopologyByExample.Forcing.JointProfiles.CreatureQSets
import all TopologyByExample.Forcing.LaverAlternation.Iteration
import all TopologyByExample.Forcing.MeasuredModel.Final
import all TopologyByExample.Forcing.MeasuredModel.Rows

/-!
# Filled sequential families with a `Q`-set, Borel's conjecture and small splitting number

We iterate the splitting posets with measured creatures, the forcings which fill sequential families
and Laver forcing. All iterands have the one-step properties for tests with values and for points.
So in the last model `𝔰 = cov(ℳ) = ℵ₁`, Borel's conjecture holds, there is an uncountable `Q`-set,
and every sequential family of `ℵ₁` sets of natural numbers has an infinite pseudo-intersection.
Souslin trees can exist or not.

The proof of the profile follows the one in `Forcing/MeasuredModel/Rows.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

namespace MeasuredModel

open TransitiveModel PPointLimit PartitionTight PartitionForcing RandomGuess FilterLaver.Iteration
open CreatureModel CreatureTower LaverAlternation ProperPreservation ProperIteration MeasuredQSet
open RowHitting BoundedQSet
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} {F : SplittingPoset M} {S : CSIterSpec M (aleph2In M.carrier)}
  {G : Set ZFSet.{u}} {U : ZFSet.{u} → Set ℕ} {D : Params M.carrier} {J : ZFSet.{u}}

attribute [local irreducible] OneStepR

/-- The iterand is one of the forcings which fill families. -/
def IsSole (N : CTM.{u}) (hJ : J ∈ N.carrier) (hJc : IsCoding J) (Q : ForcingPoset N.carrier) :
    Prop :=
  ∃ (o v : ZFSet.{u}) (ho : o ∈ N.carrier) (hne : o.Nonempty) (hv : v ∈ N.carrier),
    Q = solePoset N.carrier hJ hJc ho hne hv

/-- **The splitting number and Borel's conjecture after an alternation with filling.** Suppose that
each iterand is one of the iterands of the alternation or fills a family, that the names of the
conditions are small, and that Laver forcing is used arbitrarily late. Then `𝔰 = ℵ₁` and Borel's
conjecture hold in the last model. -/
theorem splitting_and_borel_of_sole (hK : SplittingKeeps.{u}) (hCH : CHIn M.carrier)
    (hD : IsMeasured M U D) {s : ZFSet.{u}} {hs : Width M.carrier Num.s' s}
    (hF : F.E = fullDescribed D hs) (hAll : AllPic S) (hJ : J ∈ M.carrier) (hJc : IsCoding J)
    (hB : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
      P.P ⊆ PartitionForcing.Small M.carrier →
        S.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier)
    (hstage : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
        IsIterand F (M.extend _ hK) (subset_genericExtension _ hK.one_mem)
          ((csIterStageQ M S hγ).eval hK) ∨
        IsSole (M.extend _ hK) (subset_genericExtension _ hK.one_mem hJ) hJc
          ((csIterStageQ M S hγ).eval hK))
    (hlaver : LaverStages S) (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧ BorelIn (M.extend _ hG).carrier := by
  have hprop := hAll.proper
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  obtain ⟨l, hl, -, h1, -, hreg, hpow⟩ :=
    SuppliedRates.exists_large_stages S (hAll.aleph2CC hCH) hB (empty_mem _)
  obtain ⟨z₁, hz₁, h₁⟩ := exists_values_step (hK.values M U D hD) hD.base hF
  obtain ⟨z₂, hz₂, h₂⟩ := exists_points_step (hK.points M U D hD) hF
  have h1K {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      {K : Set ZFSet.{u}} (hK : IsGeneric (csIterPoset M S hβ) K) :
      aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    PartitionForcing.iter_aleph1 hprop hβ hK
  obtain ⟨ι, r, hB⟩ := hD.base
  obtain ⟨z₃, hz₃, h₃⟩ := exists_oneStepR_solePoset hB hJ hJc
  constructor
  · refine SuppliedRates.splittingNumberEqAleph1In_of_suppliedR hB
      (subset_genericExtension _ hG.one_mem) (h1K hκ hG)
      (SuppliedRates.suppliedR_base hB hprop (TransitiveModel.pair_mem hz₁ hz₃) hl hreg
        (fun γ hγ K hK δ hδ ↦ ?_) hκ hG)
    have hr := hreg γ (ZFSet.mem_insert_of_mem _ hγ) K hK
    have h1' : aleph1In (M.extend _ hK).carrier ∈ l := h1K _ hK ▸ h1
    have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    rcases hstage γ hγ K hK with hQ | ⟨o, v, ho, hne, hv, hQ⟩
    · exact oneStepR_mono (h₁ _ _ (h1K _ hK) δ hδ l hl hr h1' _ hQ (hpow γ hγ K hK)) fst_mem
    · rw [hQ]
      exact oneStepR_mono (h₃ _ hMN (h1K _ hK) δ hδ l (hMN hl) hr h1' ho hne hv) snd_mem
  · refine borelIn_of_laverStages hAll hlaver hCH
      (TransitiveModel.pair_mem hz₂ PointKept.inclusions_mem) hl (fun γ hγ _ K hK ↦ ?_) hG
    have hr := hreg γ (ZFSet.mem_insert_of_mem _ hγ) K hK
    have h1' : aleph1In (M.extend _ hK).carrier ∈ l := h1K _ hK ▸ h1
    have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    refine ⟨hr, h1', fun k y hk hy ↦ ?_⟩
    rcases hstage γ hγ K hK with hQ | ⟨o, v, ho, hne, hv, hQ⟩
    · exact oneStepR_mono (h₂ _ _ (h1K _ hK) l hl hr h1' _ hQ (hprop γ hγ K hK)
        (hpow γ hγ K hK) k y hk hy) fst_mem
    · have hpr := hprop γ hγ K hK
      rw [hQ] at hpr ⊢
      exact oneStepR_point_pair (hasLaverProperty_solePoset _ _ hJc ho hne hv) hpr hy
        (hMN hl) hr h1'

end MeasuredModel

namespace FilterLaver.Iteration

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different MeasuredModel
open CreatureModel ProperPreservation LaverAlternation RowHitting UniverseProfile MillerReflect
open TrivialAutomorphisms OCAZFC
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding

section Rows

variable {M : CTM.{u}} {F : SplittingPoset M} {U : ZFSet.{u} → Set ℕ} {D : Params M.carrier}
  {J b c k : ZFSet.{u}}

/-- The properties of the last model. The iteration `R` agrees with the alternation of filling and
Laver forcing at the stages without a task. -/
private theorem last_model_sole (sh : Bool) (hGCH : GCHIn M.carrier) (hD : IsMeasured M U D)
    {s : ZFSet.{u}} {hs : Width M.carrier Num.s' s} (hF : F.E = fullDescribed D hs)
    (hJ : J ∈ M.carrier) (hJc : IsCoding J) (hc : c ∈ M.carrier)
    (hcs : ∀ F ∈ PartitionForcing.Small M.carrier, ∀ P, ClosureTest M.carrier P →
      ∃ α ∈ aleph2In M.carrier, CountablyBounded M.carrier α ∧ ClosedFor P α ∧
        entry c α = F)
    (hne : (aleph1In M.carrier).Nonempty) (hb : b ∈ M.carrier) (hB : IsBookkeeping M b)
    (hfree : SplitsFreeStages M b) {R : CSIterSpec M (aleph2In M.carrier)}
    (hT : F.IsLocalizing R)
    (hR : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b →
      SameStage R (alternate (soleSpec aleph1In_mem hne hJ hJc hc) (laverIterSpec M)) β)
    (hI : Supplies R fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier,
      IsIterand F N hN Q ∨ IsSole N (hN hJ) hJc Q)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (F.withSplitting hb R) (ZFSet.mem_insert _ _)) G)
    (hsh : sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) :
    (withQSet true true true false true true false sh).Holds (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
        SequentialFamiliesFilledIn (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hcof (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (h : ZFSet.pair β ∅ ∈ b) :=
    (sameStage_withSplitting (F := F) hb hB hβ h).trans (hR β hβ h)
  have hAll := hT.allPic hb
  have hL := (hfree.cofinally hcof).2 _ supplies_laver
  obtain ⟨hs, hBo⟩ := splitting_and_borel_of_sole splittingKeeps hCH hD hF hAll hJ hJc
    (fun γ P hcc hs ↦ by
      by_cases h : γ ∈ tasks M b
      · simp only [SplittingPoset.withSplitting, mix, ite_eq_left h]
        exact F.E.names_small hcc hs F.small F.size
      · simp only [SplittingPoset.withSplitting, mix, ite_eq_right h]
        exact hT.small γ P hcc hs)
    (fun γ hγ K hK ↦ F.withSplitting_stage hb (F.E.supplies_spec hb
      fun N hN _ _ hd hg _ ↦ .inl (.split hd hg rfl)) hI hγ hK _)
    (fun α hα ↦ (hL α hα).imp fun _ ⟨hβ, hαβ, h⟩ ↦ ⟨hβ, hαβ, h hβ⟩) hG
  have hbd := hAll.not_bounding hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, h⟩ := hL α hα
    exact ⟨β, hβ, hαβ, fun hβ K hK ↦ h hβ K hK ▸ addsDominating_laver⟩
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbd
  obtain ⟨hQ, hcov, hcc, hp⟩ := hT.last_model_of_not_ch hb hGCH hB.1 hB.2 hG fun h ↦
    hn (exists_notMeagre h)
  have h0 := continuumEqAleph2In_implies_not_chIn hcc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨holds_withQSet ?_ hsh hQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov), hcc,
    sequentialFamiliesFilledIn_sole hJ hJc hc hAll hCH hne hcs (fun α hα hcb ↦ ?_)
      (hT.small_conditions hb hCH) hG⟩
  · constructor <;> simp [withQSet, withTree, *]
  · have he : α ∈ evens (aleph2In M.carrier) := mem_evens_of_isLimitOrdinal hα
      (isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hα) (trans aleph2In_mem hα) hcb)
    exact (hcof α hα (hfree.even α he hα)).trans (.mix_left _ he)

end Rows

/-- The two rows. The argument says whether there are no Souslin trees. -/
private theorem realised_sole (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true true true false true true false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SequentialFamiliesFilledIn N.carrier := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false := ⟨hD, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨U, D, F, s, hs, hD, hF⟩ := exists_isMeasured hCH
  obtain ⟨c, hc, -, hcs⟩ := exists_stationary_book hGCH (diamondStatIn_of_satisfies_axL hL)
  obtain ⟨J, hJ, hJc⟩ := exists_isCoding M.carrier
  obtain ⟨b, hb, hB, hfree⟩ := exists_splitsFreeStages hGCH
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hne : (aleph1In M.carrier).Nonempty :=
    ⟨∅, omega_subset_alephNatIn 1 ZFSet.omega_zero⟩
  have hA := isLocalizing_alternate (isLocalizing_soleSpec aleph1In_mem hne hJ hJc hc F)
    (isLocalizing_laver F)
  have hI : Supplies (alternate (soleSpec aleph1In_mem hne hJ hJc hc) (laverIterSpec M))
      fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier, IsIterand F N hN Q ∨ IsSole N (hN hJ) hJc Q :=
    CreatureTower.supplies_mix _ (Described.supplies_spec _ _ fun N hN _ _ hd hg _ ↦
      .inr ⟨_, _, hN aleph1In_mem, hne, famOf_mem (hN aleph1In_mem) hd hg, rfl⟩)
        (supplies_laver.mono fun _ _ h _ ↦ .inl (.laver h))
  cases sh with
  | false =>
    obtain ⟨G, hG, -⟩ := Forcing.exists_generic M (csIterPoset M (F.withSplitting hb _)
      (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
    exact ⟨_, last_model_sole false hGCH hD hF hJ hJc hc hcs hne hb hB hfree hA
      (fun _ _ _ ↦ ⟨rfl, rfl, rfl⟩) hI hG (iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_withSplitting hb hM hA (CreatureTower.supplies_mix _
          (supplies_soleSpec_souslin aleph1In_mem hne hJ hJc hc)
            (supplies_laver.mono fun N _ h ↦ h ▸ preservesSouslin_laver N)) hG)))⟩
  | true =>
    have hT := isLocalizing_withTrees hb hk hA
    obtain ⟨G, hG, -⟩ := Forcing.exists_generic M (csIterPoset M (F.withSplitting hb _)
      (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
    refine ⟨_, last_model_sole true hGCH hD hF hJ hJc hc hcs hne hb hB hfree hT
      (fun β hβ h ↦ sameStage_withTrees hb hk hB hβ h) ?_ hG (iff_of_true rfl
        (no_souslinTree_withTrees hb hk hT hkf hCH hB hG))⟩
    refine supplies_withTrees hb hk ((treeData M hk).supplies_spec hb fun N hN c g hc hg _ ↦ ?_) hI
    by_cases h : IsTask N.carrier (aleph1In M.carrier)
        (treeOf N.carrier (digits M.carrier) (aleph1In M.carrier) k c g)
    · exact .inl (.tree (treeOf_mem (hN digits_mem) (hN aleph1In_mem) (hN hk) hc hg) h.2
        (treeStage_tree (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk) (hc := hc)
          (hg := hg) h))
    · exact .inl (.one (treeStage_one (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk)
        (hc := hc) (hg := hg) h))

end FilterLaver.Iteration

open TransitiveModel UniverseProfile

/-- **Filled sequential families with a `Q`-set, Borel's conjecture, small splitting number and a
Souslin tree.** In one model `𝔰 = cov(ℳ) = ℵ₁`, the numbers `𝔟`, `𝔡`, `non(ℳ)` are larger than
`ℵ₁`, Borel's conjecture holds, there are an uncountable `Q`-set and a Souslin tree, `𝔠 = ℵ₂`, and
all sequential families of `ℵ₁` sets of natural numbers have infinite pseudo-intersections. -/
theorem realised_measured_qset_tree_filled : ∃ N : CTM.{u},
    (withQSet true true true false true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SequentialFamiliesFilledIn N.carrier :=
  FilterLaver.Iteration.realised_sole false

/-- **Filled sequential families with a `Q`-set, Borel's conjecture, small splitting number and no
Souslin trees.** In one model `𝔰 = cov(ℳ) = ℵ₁`, the numbers `𝔟`, `𝔡`, `non(ℳ)` are larger than
`ℵ₁`, Borel's conjecture holds, there is an uncountable `Q`-set and there are no Souslin trees,
`𝔠 = ℵ₂`, and all sequential families of `ℵ₁` sets of natural numbers have infinite
pseudo-intersections. -/
theorem realised_measured_qset_noTree_filled : ∃ N : CTM.{u},
    (withQSet true true true false true true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SequentialFamiliesFilledIn N.carrier :=
  FilterLaver.Iteration.realised_sole true

assert_standard_axioms realised_measured_qset_tree_filled
assert_standard_axioms realised_measured_qset_noTree_filled

end TopologyByExample.Forcing
