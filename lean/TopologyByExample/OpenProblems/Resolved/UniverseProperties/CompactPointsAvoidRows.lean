/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.UnseparatedSteps.Internal
public import TopologyByExample.Forcing.CompactPoints.Internal
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.HittingRows.Iteration
import TopologyByExample.Forcing.JointProfiles.NoTreeStrongPPoint
import TopologyByExample.Forcing.JointProfiles.QSets
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.UnseparatedSteps.Iterate
import TopologyByExample.Forcing.BranchingTower.KeptTowers
import TopologyByExample.Forcing.CompactPoints.Books
import TopologyByExample.Forcing.CompactPoints.ModelPoints
import TopologyByExample.Forcing.UnseparatedSteps.CopyTests
import TopologyByExample.Forcing.UnseparatedSteps.QSetStages
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.MathiasCopies
import TopologyByExample.Forcing.UnseparatedSteps.TwoIterands
import all TopologyByExample.Forcing.HittingRows.AvoidIteration

/-!
# Sequentially compact families with an uncountable `Q`-set and large `𝔟`

There are models with an uncountable `Q`-set and without Souslin trees, in which `𝔟`, `cov(ℳ)` and
`non(ℳ)` are larger than `ℵ₁`, `𝔠 = 2^ℵ₁ = ℵ₂`, every splitting relation of being far has a free
sequence of length `ω₁`, a sequentially compact family of points contains the points of all
ultrafilters unless the relation of being far has a free sequence of length `ω₁`, and every
increasing `ω₁`-tower has two classes of steps which no set separates.

* `exists_hechler_qSet_points`: here `𝔰 = ℵ₁`.
* `exists_mathias_qSet_points`: here `𝔱 = ℵ₁ < 𝔰`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect
open ProperPreservation FarRelationRows FarQSetRows AvoidCoding BranchingTower
open RowHitting (RowPreservingFor)

variable {M : CTM.{u}}

/-- The ground model, the guesses and the bookkeeping. -/
theorem exists_ground : ∃ (M : CTM.{u}) (b : ZFSet.{u}), GCHIn M.carrier ∧
    Nonempty (FarRelationRows.Book M) ∧ b ∈ M.carrier ∧ IsPointBook M b := by
  obtain ⟨M, hL, hD, -⟩ := exists_ctm_diamondStat.{u}
  have hGCH := gchIn_of_satisfies_axL hL
  obtain ⟨b, hb, hB⟩ := exists_isPointBook hGCH
  exact ⟨M, b, hGCH, FarRelationRows.exists_book M hD, hb, hB⟩

section Avoid

variable (F : FarRelationRows.Book M) {T : CSIterSpec M (aleph2In M.carrier)} {B b : ZFSet.{u}}
  (hB : B ∈ M.carrier) (hb : b ∈ M.carrier) (hbk : IsPointBook M b)
  (hT : Supplies T fun N Q ↦ IsPicIn N.carrier Q) (hGCH : GCHIn M.carrier)
  (hs : Supplies T fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier)

include F hbk hT hGCH hs

/-- **An uncountable `Q`-set** in the iteration with avoiding posets. -/
theorem existsQSetIn_points {x i : ZFSet.{u}} (hx : Avoid.Codes M.carrier x i B)
    {G : Set ZFSet.{u}} (hG : IsGeneric (StageReflect.full (points F (withAvoid hB hb T))) G) :
    ExistsQSetIn (finalModel hG).carrier := by
  have he : withFreeAvoid F hB hb (withPoints F T) = points F (withAvoid hB hb T) :=
    congrArg (fun A ↦ withFree F (withTree F A))
      (mix_withPoints F _ (fun β hβ ↦ hbk.isFree_of_mem_tasks hβ) _ _)
  have h := fun G hG ↦ existsQSetIn_withFreeAvoid F hB hb (T := withPoints F T) (G := G)
    (supplies_withPoints_isPicIn hT) hGCH (supplies_withPoints_small hs) hx hbk.isClearBook.free hG
  rw [he] at h
  exact h G hG

/-- **Two iterands beside the avoiding posets**: both occur at arbitrarily late stages. -/
theorem cofinally_avoid {E : CSIterSpec M (aleph2In M.carrier)} {x : ZFSet.{u}}
    (hx : x ∈ PartitionForcing.Small M.carrier) (hx' : x = ∅ ∨ BoundedQSet.tag ∈ x)
    (hE : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β x ∈ b → SameStage T E β)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hΦ : Supplies E Φ)
    (hc : PassesToCopies Φ) : Cofinally (points F (withAvoid hB hb T)) Φ := by
  refine cofinally_points_of_stages (E := E) (supplies_withAvoid_isPicIn hB hb hT) hGCH
    (supplies_withAvoid_small hB hb hs) (fun α hα ↦ ?_) hΦ hc
  obtain ⟨β, hβ, hαβ, hβf, hβb⟩ := hbk.late x hx α hα
  have ht : β ∉ BoundedQSet.tasks M b := fun h ↦
    have h := (BoundedQSet.mem_tasks (isFunction_of_isFunc hbk.func) hβ hβb).mp h
    hx'.elim h.1 h.2
  obtain ⟨-, h₁, h₂, h₃⟩ := hE β hβ hβb
  refine ⟨β, hβ, hαβ, hβf, ?_⟩
  simp only [withAvoid, mix, ite_eq_right ht]
  exact ⟨h₁, h₂, h₃⟩

end Avoid

/-- An uncountable `Q`-set gives the value of the continuum. -/
theorem continuumEqAleph2In_of_qSet {S : CSIterSpec M (aleph2In M.carrier)}
    (hAll : AllPic S) (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (StageReflect.full S) G)
    (hQ : ExistsQSetIn (finalModel hG).carrier) : ContinuumEqAleph2In (finalModel hG).carrier :=
  ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
    (powerAleph1EqContinuumIn_implies_not_chIn hQ.powerAleph1EqContinuumIn),
    hAll.continuum_le hCH hG⟩

public section

/-- **Sequentially compact families with an uncountable `Q`-set and `𝔰 = ℵ₁ < 𝔟`.** -/
theorem exists_hechler_qSet_points : ∃ N : CTM.{u},
    (UniverseProfile.withQSet true true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        SeqCompactPointsFullIn N.carrier ∧ UnseparatedStepsIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨F⟩, hb, hbk⟩ := exists_ground.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨x, i, B, hx⟩ := Avoid.exists_codes (N := M.carrier)
  obtain ⟨p, hpM, hp⟩ := exists_isCoding M.carrier
  have hB := hx.B_mem
  have h2 := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  let T := hechlerSpec M h2 ho
  have hT : Supplies T fun N Q ↦ IsPicIn N.carrier Q := supplies_hechler_isPicIn M h2 ho
  have hs := supplies_hechler_small (M := M) h2 ho
  obtain ⟨G, hG, -⟩ := exists_generic M (StageReflect.full (points F (withAvoid hB hb T)))
    (ForcingPoset.one_mem_P _)
  have hA := supplies_withAvoid_isPicIn hB hb hT
  have hAll := allPic_points (B := F) hA
  have hQ := existsQSetIn_points F hB hb hbk hT hGCH hs hx hG
  have hcof {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies T Φ)
      (hc : PassesToCopies Φ) : Cofinally (points F (withAvoid hB hb T)) Φ :=
    cofinally_avoid F hB hb hbk hT hGCH hs PartitionForcing.small_empty (.inl rfl)
      (fun _ _ _ ↦ ⟨rfl, rfl, rfl, rfl⟩) h hc
  have hrow := atStages_points F
    (Φ := fun N Q ↦ RowPreservingFor N.carrier Q ProperPreservation.tailRows)
    (fun _ _ h ↦ h.rowPreserving _) (supplies_mix (BoundedQSet.tasks_mem hb)
      (supplies_avoid_copiesHave hB hb) (supplies_hechler_copiesHave h2 ho))
  have hrow' := atStages_points F (Φ := fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p))
    (fun _ _ h ↦ h.rowPreserving _) (supplies_mix (BoundedQSet.tasks_mem hb)
      ((supplies_avoid_hasLinkedColouring hB hb).mono fun _ _ h _ _ C ↦
        (h.of_isCopy C).rowPreservingFor hp)
      ((supplies_hechler_hasLinkedColouring h2 ho).mono fun _ _ h _ _ C ↦
        (h.of_isCopy C).rowPreservingFor hp))
  have hc := continuumEqAleph2In_of_qSet hAll hCH hG hQ
  have hsp : SplittingNumberEqAleph1In (finalModel hG).carrier :=
    csIter_splittingNumberEqAleph1In hCH hAll.proper isLimitOrdinal_aleph2In.2.2 hrow
      (ZFSet.mem_insert _ _) hG
  have hbd := hAll.not_bounding hCH hG
    (hcof (supplies_hechler_addsDominating M _ _) passesToCopies_addsDominating)
  have hcov := hAll.not_meagreCovering hCH hG
    (hcof (supplies_hechler_addsCohen M _ _) passesToCopies_addsCohen)
  have hv : InvariantValues (finalModel hG).carrier true true true true true false false :=
    .of_large (iff_of_true rfl hsp) (iff_of_true rfl hbd) (iff_of_true rfl hcov)
      (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbd))
      (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd)
      (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)
  have hA' := supplies_withPoints_isPicIn (B := F) hA
  exact ⟨_, hv.holds_withQSet hc hQ (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hsp)
      (iff_of_true rfl (noSouslinTree_withTree hA' hGCH hG)), hc,
    splittingFarHasFreeSequenceIn_withFree F (supplies_withTree_isPicIn hA') hGCH hG,
    seqCompactPointsFullIn_points hA hGCH hG,
    unseparatedStepsIn_finalModel hAll hCH hpM hp hrow' hG⟩

/-- **Sequentially compact families with an uncountable `Q`-set and `𝔱 = ℵ₁ < 𝔰`.** -/
theorem exists_mathias_qSet_points : ∃ N : CTM.{u},
    (UniverseProfile.withQSet false true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        SeqCompactPointsFullIn N.carrier ∧ UnseparatedStepsIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨F⟩, hb, hbk⟩ := exists_ground.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨x, i, B, hx⟩ := Avoid.exists_codes (N := M.carrier)
  obtain ⟨p, hpM, hp⟩ := exists_isCoding M.carrier
  have hB := hx.B_mem
  have h2 := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  let T := twoIterands hb (mathiasIterSpec M) (hechlerSpec M h2 ho)
  -- a property of both iterands
  have both {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies (mathiasIterSpec M) Φ)
      (h' : Supplies (hechlerSpec M h2 ho) Φ) : Supplies T Φ :=
    supplies_mix (emptyStages_mem hb) h h'
  have hT : Supplies T fun N Q ↦ IsPicIn N.carrier Q :=
    both (supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias) (supplies_hechler_isPicIn M h2 ho)
  have hs := both supplies_mathias_small (supplies_hechler_small h2 ho)
  obtain ⟨G, hG, -⟩ := exists_generic M (StageReflect.full (points F (withAvoid hB hb T)))
    (ForcingPoset.one_mem_P _)
  have hA := supplies_withAvoid_isPicIn hB hb hT
  have hAll := allPic_points (B := F) hA
  have hQ := existsQSetIn_points F hB hb hbk hT hGCH hs hx hG
  have hf := isFunction_of_isFunc hbk.func
  -- both iterands occur at arbitrarily late stages
  have hcof {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies (mathiasIterSpec M) Φ)
      (hc : PassesToCopies Φ) : Cofinally (points F (withAvoid hB hb T)) Φ := by
    refine cofinally_avoid F hB hb hbk hT hGCH hs PartitionForcing.small_empty (.inl rfl)
      (fun β hβ hx ↦ ?_) h hc
    have hm : β ∈ emptyStages M b := ZFSet.mem_sep.mpr ⟨hβ, hx⟩
    simp only [SameStage, T, twoIterands, mix, ite_eq_left hm, and_self]
  have hcof' {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
      (h : Supplies (hechlerSpec M h2 ho) Φ) (hc : PassesToCopies Φ) :
      Cofinally (points F (withAvoid hB hb T)) Φ := by
    have h0 := PartitionForcing.small_empty (V := M.carrier)
    have ht : BoundedQSet.tag.{u} ∈ ZFSet.pair ∅ ∅ := ZFSet.mem_pair.mpr (.inl rfl)
    refine cofinally_avoid F hB hb hbk hT hGCH hs (PartitionForcing.small_pair h0 h0) (.inr ht)
      (fun β hβ hx ↦ ?_) h hc
    have hm : β ∉ emptyStages M b := fun hm ↦ ZFSet.notMem_empty BoundedQSet.tag
      ((hf.2 _ _ _ hx (ZFSet.mem_sep.mp hm).2).subset ht)
    simp only [SameStage, T, twoIterands, mix, ite_eq_right hm, and_self]
  -- all iterands preserve the descriptions of sets and keep towers
  have hrow := atStages_points F (Φ := fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p))
    (fun _ _ h ↦ h.rowPreserving _) (supplies_mix (BoundedQSet.tasks_mem hb)
      ((supplies_avoid_hasLinkedColouring hB hb).mono fun _ _ h _ _ C ↦
        (h.of_isCopy C).rowPreservingFor hp)
      (both (supplies_mathias_copiesHave hp)
        ((supplies_hechler_hasLinkedColouring h2 ho).mono fun _ _ h _ _ C ↦
          (h.of_isCopy C).rowPreservingFor hp)))
  have htow := atStages_points F (Φ := KeepsTowers) (fun _ _ h ↦ h.keepsTowers)
    (supplies_mix (BoundedQSet.tasks_mem hb)
      ((supplies_avoid_copiesHave hB hb).mono fun _ _ h _ _ C ↦
        keepsTowers_of_rowPreservingFor (h _ _ C))
      (both (supplies_mathias_keepsTowers.mono fun _ _ h _ _ C ↦
          passesToCopies_keepsTowers _ _ _ _ C h)
        ((supplies_hechler_copiesHave h2 ho).mono fun _ _ h _ _ C ↦
          keepsTowers_of_rowPreservingFor (h _ _ C))))
  have hc := continuumEqAleph2In_of_qSet hAll hCH hG hQ
  have hsp := hAll.not_splitting hCH hG
    (hcof supplies_mathias_addsUnsplit passesToCopies_addsUnsplit)
  have hbd := hAll.not_bounding hCH hG
    (hcof supplies_mathias_addsDominating passesToCopies_addsDominating)
  have hcov := hAll.not_meagreCovering hCH hG
    (hcof' (supplies_hechler_addsCohen M _ _) passesToCopies_addsCohen)
  have hv : InvariantValues (finalModel hG).carrier false true true true true false false :=
    .of_large (iff_of_false Bool.false_ne_true hsp) (iff_of_true rfl hbd) (iff_of_true rfl hcov)
      (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbd))
      (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbd)
      (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)
  have hA' := supplies_withPoints_isPicIn (B := F) hA
  exact ⟨_, hv.holds_withQSet hc hQ (towerNumberEqAleph1In_of_keepsTowers hAll hCH htow hG)
      (iff_of_true rfl (noSouslinTree_withTree hA' hGCH hG)), hc,
    splittingFarHasFreeSequenceIn_withFree F (supplies_withTree_isPicIn hA') hGCH hG,
    seqCompactPointsFullIn_points hA hGCH hG,
    unseparatedStepsIn_finalModel hAll hCH hpM hp hrow hG⟩

end

end TopologyByExample.Forcing.CompactPoints
