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

namespace UniverseProfile

/-- An uncountable `Q`-set, Borel's conjecture, `𝔰, cov(ℳ) = ℵ₁`, `𝔟, 𝔡, non(ℳ) > ℵ₁` and
`𝔠 = 2^ℵ₁ = ℵ₂`, and some `ω`-hitting family without a hitting subfamily of size `ℵ₁`. The argument
says whether there are no Souslin trees. -/
theorem exists_qSet_measured_not_hitting (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true true true false true true false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ SmallHittingSubfamiliesIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨ι, r, U, hB⟩ := MeasuredModel.exists_isBase hM.ch
  obtain ⟨D, r', h, h1, h2, h3, h4, h5, h6, F, h𝒲, h𝓑, -, s, hs, hF⟩ :=
    MeasuredQSet.exists_measuredSplitting_of hB.isFamily hB.avoiding
  have hD : MeasuredModel.IsMeasured M U D := ⟨⟨ι, r, hB⟩, h2, ⟨r', h, h1, h3⟩, h4, h5, h6⟩
  obtain ⟨b, hb, hB⟩ := PartitionForcing.exists_book (hM.gch rfl)
  obtain ⟨T, hTL, hS, -, hT⟩ := F.exists_alternation sh hM hb hB
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M _ (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hc, h⟩ := hS.holds hM.ch hD hF hG (hT G hG)
  exact ⟨_, h, hc, hS.allPic.not_smallHittingSubfamiliesIn hM.ch hG (ar_labels D)
    (hTL.cofinally_avoidsThin hb hB h𝒲 h𝓑 hF)⟩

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
