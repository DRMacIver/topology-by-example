/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
public import TopologyByExample.Forcing.AlphaModels.CreatureBranch
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CreatureModel.Iteration
import all TopologyByExample.Forcing.CreatureQSet.Params
import all TopologyByExample.Forcing.JointProfiles.CreatureQSets
import all TopologyByExample.Forcing.LaverAlternation.Iteration
import all TopologyByExample.Forcing.MeasuredModel.Final
import all TopologyByExample.Forcing.MeasuredModel.Rows

/-!
# Borel's conjecture with an uncountable `Q`-set and without small hitting subfamilies

In the iterations of Laver forcing and splitting posets with measured creatures, the branches of
the trees of creatures avoid the thin sets of the earlier models. So in the last model some
`ω`-hitting family has no hitting subfamily of size `ℵ₁`. This holds together with the full
profile and `𝔠 = ℵ₂`, with and without Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation LaverAlternation
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} {b : ZFSet.{u}} {F : SplittingPoset M} {D : Params M.carrier}
  {T : CSIterSpec M (aleph2In M.carrier)}

/-- The family of functions avoids small slaloms at all stages of the mixed iteration. -/
theorem CreatureModel.SplittingPoset.IsLocalizing.valid (hT : F.IsLocalizing T)
    (hb : b ∈ M.carrier) (h𝒲 : F.𝒲 = widths M.carrier) (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier)
    {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M (F.withSplitting hb T) hβ) G) :
    D.Valid (M.extend _ hG).carrier := by
  have hprop := (hT.allPic hb).proper
  have h1 := PartitionForcing.iter_aleph1 hprop hβ hG
  have hL := localizesIn_iteration F.bound_width F.bound_pow ⟨_, F.bound_P⟩ hprop
    (fun γ hγ K hK H hH ↦ F.withSplitting_stage hb
      (F.E.supplies_spec hb fun N hN _ _ hd hg ↦ F.localizes N hN hd hg) hT.localizes hγ hK H hH)
    (ZFSet.mem_insert_of_mem _ (omega_subset_alephNatIn 2 ZFSet.omega_zero)) hβ hG
  rw [h𝒲, h𝓑] at hL
  obtain ⟨s, hs⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_s'
  obtain ⟨π, hπ⟩ := (CreatureQSet.bound_P (M := M.carrier)).1
  exact ⟨h1, D.avoiding.extend D.family hπ (fun _ h ↦ h)
    (subset_genericExtension _ hG.one_mem) h1 hL (fun _ hb ↦ hb.pow)
    CreatureQSet.bound_P hs grows_s'
    (fun n ↦ (Nat.le_add_left 1 n).trans (Num.lt_s' n)) wide_s' hs fun n ↦ (Num.s'_mul n).le⟩

/-- Posets avoiding thin sets are used arbitrarily late in the mixed iteration. -/
theorem CreatureModel.SplittingPoset.IsLocalizing.cofinally_avoidsThin (hT : F.IsLocalizing T)
    (hb : b ∈ M.carrier) (hB : IsBookkeeping M b) (h𝒲 : F.𝒲 = widths M.carrier)
    (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier) {s : ZFSet.{u}} {hs : Width M.carrier Num.s' s}
    (hF : F.E = fullDescribed D hs) : Cofinally (F.withSplitting hb T) (AvoidsThin D.N) := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hβb⟩ := hB.2 {∅} (singleton_mem_heredCardLtIn aleph2In_mem
    PartitionForcing.aleph2_regular PartitionForcing.omega_mem_aleph2
    PartitionForcing.small_empty) α hα
  refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
  rw [F.eval_task hb (isFunction_of_isFunc hB.1) hβ hβb tag_ne_empty
    (fun h ↦ tag_ne_empty (ZFSet.mem_singleton.mp h)) hK]
  have hv := hT.valid (D := D) hb h𝒲 h𝓑 _ hK
  have key (E : Described M.carrier) (hE : E = fullDescribed D hs) {N : CTM.{u}}
      (hN : M.carrier ⊆ N.carrier) {d g : ZFSet.{u}} (hd : d ∈ N.carrier) (hg : g ∈ N.carrier)
      (hv : D.Valid N.carrier) : AvoidsThin D.N N (E.poset N.carrier hN hd hg) := by
    subst hE
    exact fullPoset_avoidsThin D N hN hd hg hv
  exact key F.E hF _ _ _ hv

/-- An iteration of Laver forcing, splitting posets and Souslin trees in which the splitting posets
are used arbitrarily late. The argument says whether there are no Souslin trees in the last
model. -/
private theorem exists_alternation_avoiding (sh : Bool) (hM : IsGround M.carrier false)
    (h𝒲 : F.𝒲 = widths M.carrier) (h𝓑 : F.𝓑 = CreatureQSet.Bound M.carrier) {s : ZFSet.{u}}
    {hs : Width M.carrier Num.s' s} (hF : F.E = fullDescribed D hs) :
    ∃ S, IsAlternation F S ∧ Cofinally S (AvoidsThin D.N) ∧ ∀ G
      (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G),
        (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier) := by
  have hGCH := hM.gch rfl
  have hCH := hM.ch
  obtain ⟨b, hb, hB⟩ : ∃ b ∈ M.carrier, IsBookkeeping M b := by
    obtain ⟨b, hb, hbf, hbs⟩ := PartitionForcing.exists_book hGCH
    exact ⟨b, hb, hbf, hbs⟩
  have hf := isFunction_of_isFunc hB.1
  cases sh with
  | false =>
    have hT := isLocalizing_laver F
    refine ⟨F.withSplitting hb (laverIterSpec M), isAlternation hT hb hGCH hB.1 hB.2
      (supplies_laver.mono fun _ _ h _ ↦ .laver h) (fun β hβ hβb K hK ↦ mix_of_notMem _
        supplies_laver hβ (fun hs ↦ ((mem_tasks hf hβ hβb).mp hs).1 rfl) hK),
      hT.cofinally_avoidsThin hb hB h𝒲 h𝓑 hF, fun G hG ↦ iff_of_false Bool.false_ne_true
        (not_not_intro (existsSouslinTree_withSplitting hb hM hT
          (supplies_laver.mono fun N _ h ↦ h ▸ preservesSouslin_laver N) hG))⟩
  | true =>
    obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
    have hT := isLocalizing_laverTrees F hb hk
    refine ⟨F.withSplitting hb (withTrees hb hk (laverIterSpec M)),
      isAlternation hT hb hGCH hB.1 hB.2 (supplies_withTrees hb hk
        ((treeData M hk).supplies_spec hb fun N hN c g hc hg _ ↦ ?_)
        (supplies_laver.mono fun _ _ h _ ↦ .laver h)) (fun β hβ hβb K hK ↦ ?_),
      hT.cofinally_avoidsThin hb hB h𝒲 h𝓑 hF, fun G hG ↦ iff_of_true rfl
        (no_souslinTree_withTrees hb hk hT hkf hCH hB hG)⟩
    · by_cases h : IsTask N.carrier (aleph1In M.carrier)
          (treeOf N.carrier (digits M.carrier) (aleph1In M.carrier) k c g)
      · exact .tree (treeOf_mem (hN digits_mem) (hN aleph1In_mem) (hN hk) hc hg) h.2
          (treeStage_tree (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk) (hc := hc)
            (hg := hg) h)
      · exact .one (treeStage_one (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk)
          (hc := hc) (hg := hg) h)
    · have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hβb).mp h).1 rfl
      have ht : β ∉ tagged M b := fun h ↦ ZFSet.notMem_empty _ ((mem_tagged hf hβ hβb).mp h)
      refine supplies_laver β hβ _ rfl _ ?_ ?_ ?_ K hK
      · exact (csIterStageQ_QP _ hβ).trans (by
          simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs,
            ite_eq_right ht]
          rfl)
      · exact (csIterStageQ_Qle _ hβ).trans (by
          simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs,
            ite_eq_right ht]
          rfl)
      · exact (csIterStageQ_Qone _ hβ).trans (by
          simp only [SplittingPoset.withSplitting, withTrees, mix, ite_eq_right hs,
            ite_eq_right ht]
          rfl)

namespace UniverseProfile

/-- An uncountable `Q`-set, Borel's conjecture, `𝔰, cov(ℳ) = ℵ₁`, `𝔟, 𝔡, non(ℳ) > ℵ₁` and
`𝔠 = 2^ℵ₁ = ℵ₂`, and some `ω`-hitting family without a hitting subfamily of size `ℵ₁`. The argument
says whether there are no Souslin trees. -/
theorem exists_qSet_measured_not_hitting (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true true true false true true false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ SmallHittingSubfamiliesIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨ι, r, U, hB⟩ := MeasuredModel.exists_isBase hCH
  obtain ⟨D, r', h, h1, h2, h3, h4, h5, h6, F, h𝒲, h𝓑, -, s, hs, hF⟩ :=
    MeasuredQSet.exists_measuredSplitting_of hB.isFamily hB.avoiding
  have hD : MeasuredModel.IsMeasured M U D := ⟨⟨ι, r, hB⟩, h2, ⟨r', h, h1, h3⟩, h4, h5, h6⟩
  obtain ⟨S, hS, hSa, hT⟩ := exists_alternation_avoiding sh hM h𝒲 h𝓑 hF
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M S (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hs, hBo⟩ := MeasuredModel.splitting_and_borel splittingKeeps hCH hD hF hS hG
  obtain ⟨hQ, hcov, hb, hd, hn, hc, hp⟩ := hS.last G hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨_, holds_withQSet ?_ (hT G hG) hQ
    (CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov), hc,
    hS.allPic.not_smallHittingSubfamiliesIn hCH hG (ar_labels D) hSa⟩
  constructor <;> simp [withQSet, withTree, *]

/-- The profile `realised_qSet_measured`, with a Souslin tree, without small hitting
subfamilies. -/
theorem realised_qSet_measured_not_hitting : ∃ N : CTM.{u},
    (withQSet true true true false true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ SmallHittingSubfamiliesIn N.carrier :=
  exists_qSet_measured_not_hitting false

/-- The profile `realised_qSet_measured_noSouslin`, without Souslin trees, without small hitting
subfamilies. -/
theorem realised_qSet_measured_noSouslin_not_hitting : ∃ N : CTM.{u},
    (withQSet true true true false true true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ SmallHittingSubfamiliesIn N.carrier :=
  exists_qSet_measured_not_hitting true

assert_standard_axioms realised_qSet_measured_not_hitting
assert_standard_axioms realised_qSet_measured_noSouslin_not_hitting

end UniverseProfile

end TopologyByExample.Forcing
