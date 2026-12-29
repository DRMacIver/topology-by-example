/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Family
public import TopologyByExample.Forcing.CompactPoints.Reflect
public import TopologyByExample.Forcing.FarRelationRows.Joint
import TopologyByExample.Forcing.FarRelationRows.Alternation
import TopologyByExample.Forcing.Iteration.SequenceIterands
import TopologyByExample.Forcing.Proper.AlephTwoChain

/-!
# Sequentially compact families and an iterand at the limit stages

Let `J` be an iterand which is totally proper and satisfies the isomorphism condition.

* `FreesOmitted`: a poset adds free sequences for all relations of being far for which some
  sequentially compact family omits the point of an ultrafilter.
* `omits_of_isCounterexample`: the two descriptions of such families agree.
* `seqCompactPointsFullIn_of_stages`: if the families of this kind in the models of the stages have
  free sequences in the last model, then the last model satisfies the principle on sequentially
  compact families.
* `jointIterand_of_freesOmitted`: if `J` has the property `FreesOmitted`, then every iteration which
  uses `J` at the limit stages gives a model of the principle.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect FarRelationRows MillerReflect
open RowHitting (TotallyProper)

/-- A counterexample to the principle, whose relation and family only contain pairs of sets of
natural numbers, is a family which omits the point of an ultrafilter. -/
theorem omits_of_isCounterexample {V : Set ZFSet.{u}} [TransitiveModel V] {R F z : ZFSet.{u}}
    (hR : R ∈ V) (hF : F ∈ V) (hz : z ∈ V) (h : IsCounterexample V R F z) : Omits V R F z where
  toFarRel := ⟨hR, h.far⟩
  fam_mem := hF
  fam_ultra := h.ultra
  compact := h.family
  set_mem := hz
  set_ultra := h.ultra_point
  not_point := h.not_point

section Hypothesis

variable (M : CTM.{u})

/-- If `N` satisfies the continuum hypothesis and has the same `ℵ₁` and `ℵ₂` as the ground model
`M`, then the poset `Q` adds free sequences for all relations of being far in `N` for which some
sequentially compact family omits the point of an ultrafilter. -/
@[expose] def FreesOmitted (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  CHIn N.carrier → aleph1In N.carrier = aleph1In M.carrier →
    aleph2In N.carrier = aleph2In M.carrier → ∀ R F z,
      R ⊆ ZFSet.prod (powersetIn N.carrier ZFSet.omega) (powersetIn N.carrier ZFSet.omega) →
      Omits N.carrier R F z → ∀ H (hH : IsGeneric Q H),
        HasFreeSequenceOver N.carrier (N.extend Q hH).carrier R

end Hypothesis

variable {M : CTM.{u}}

/-- **The principle by stages.** Suppose that at each stage whose countable subsets are bounded the
relations of being far for which some sequentially compact family omits the point of an ultrafilter
have free sequences in the last model. Then the last model satisfies the principle on sequentially
compact families. -/
theorem seqCompactPointsFullIn_of_sites {S : CSIterSpec M (aleph2In M.carrier)}
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G) (hAll : CHStages S)
    (h : ∀ α (hα : α ∈ aleph2In M.carrier), CountablyBounded (finalModel hG).carrier α →
      ∀ R F z, R ⊆ ZFSet.prod (powersetIn (stage hG hα).carrier ZFSet.omega)
          (powersetIn (stage hG hα).carrier ZFSet.omega) →
        Omits (stage hG hα).carrier R F z →
          HasFreeSequenceOver (stage hG hα).carrier (finalModel hG).carrier R) :
    SeqCompactPointsFullIn (finalModel hG).carrier := by
  refine seqCompactPointsFullIn_of_counterexample fun R hR F hF z hz hc ↦ ?_
  obtain ⟨α, hα, hαb, C, ⟨_, hC⟩, hCR, hc'⟩ :=
    exists_stage_points_of hG hAll hc
    (D := fun α C ↦ ∃ hα : α ∈ aleph2In M.carrier, C ∈ (stage hG hα).carrier)
    (fun Q hQ hQe hQm ↦ by
      obtain ⟨α, hα, hαb, hαc, C, hC, h⟩ := exists_stage_relation_of_chStages hG hAll
        (codeRel_mem hR hF hz) codeRel_subset Q hQ hQe hQm
      exact ⟨α, hα, hαb, hαc, C, ⟨hα, hC⟩, h⟩) hR hF hz
  have hVN := stage_subset hG hα
  refine (h α hα hαb _ _ _ (fun w hw ↦ ?_) (omits_of_isCounterexample (relOf_mem hC)
    (famOf_mem hC) (ultOf_mem hC) hc')).lift hVN hVN (fun _ h ↦ h)
      (stage_aleph1In_eq_of_proper hG hAll.proper hα) hCR
  obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hw
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩

@[inherit_doc seqCompactPointsFullIn_of_sites]
theorem seqCompactPointsFullIn_of_stages {S : CSIterSpec M (aleph2In M.carrier)}
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G) (hAll : AllPic S) (hCH : CHIn M.carrier)
    (h : ∀ α (hα : α ∈ aleph2In M.carrier), CountablyBounded (finalModel hG).carrier α →
      ∀ R F z, R ⊆ ZFSet.prod (powersetIn (stage hG hα).carrier ZFSet.omega)
          (powersetIn (stage hG hα).carrier ZFSet.omega) →
        Omits (stage hG hα).carrier R F z →
          HasFreeSequenceOver (stage hG hα).carrier (finalModel hG).carrier R) :
    SeqCompactPointsFullIn (finalModel hG).carrier :=
  seqCompactPointsFullIn_of_sites hG (hAll.chStages hCH) h

/-- **The iterand at the limit stages.** Let `J` be totally proper and satisfy the isomorphism
condition, and suppose that it adds free sequences for all relations of being far of the model
before for which some sequentially compact family omits the point of an ultrafilter. If an iteration
uses `J` at the limit stages, then the last model satisfies the principle on sequentially compact
families. -/
theorem jointIterand_of_freesOmitted {J : CSIterSpec M (aleph2In M.carrier)}
    (hCH : CHIn M.carrier) (hp : Supplies J fun N Q ↦ IsPicIn N.carrier Q)
    (ht : Supplies J fun N Q ↦ TotallyProper N.carrier Q) (hf : Supplies J (FreesOmitted M)) :
    JointIterand M J fun N ↦ SeqCompactPointsFullIn N.carrier where
  pic := hp
  totallyProper := ht
  last S hAll hSJ G hG := by
    refine seqCompactPointsFullIn_of_stages hG hAll hCH fun α hα hαb R F z hRs hS ↦ ?_
    have hl := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hα)
      (ground_subset hG (trans aleph2In_mem hα)) hαb
    have hs := isLimitOrdinal_aleph2In.2.2 α hα
    obtain ⟨H, hH, he⟩ := exists_split_upTo hG hα hs
    have hpr := hAll.isProper_stage (ZFSet.mem_insert_of_mem _ hα)
    have hK := generic_upTo hG hα
    have h := (hSJ α hα hl).stage hf hα hK (ProperIteration.csIter_ch _ hCH hAll hα hK)
      (proper_preserves_aleph1 M _ hpr hK)
      (proper_and_aleph2CC_preserves_alephNat M _ hpr
        (csIter_stage_hasAleph2CC _ (hAll.aleph2CC hCH) (ZFSet.mem_insert_of_mem _ hα)) hK 2)
      R F z hRs hS H hH
    exact h.mono (subset_genericExtension _ hH.one_mem) (he ▸ stage_subset hG hs) fun _ h ↦ h

end TopologyByExample.Forcing.CompactPoints
