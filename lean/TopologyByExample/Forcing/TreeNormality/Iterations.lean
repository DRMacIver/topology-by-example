/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeNormality.Extension
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.Examples.LaverModel
import TopologyByExample.Forcing.FilterMiller.Model
import TopologyByExample.Forcing.FilterMiller.Reaping
import TopologyByExample.Forcing.FilterMiller.Spec
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.Localization
import TopologyByExample.Forcing.Laver.Splitting
import TopologyByExample.Forcing.LaverHitting.Model
import TopologyByExample.Forcing.LindelofCones.SlalomIn
import TopologyByExample.Forcing.Miller.CardinalsReaping
import TopologyByExample.Forcing.Miller.Category
import TopologyByExample.Forcing.Miller.Model
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionForcing.Different.Model
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PartitionForcing.SouslinLimit
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Separation and unpredictability in the iteration models with a last Souslin tree

Iterate Laver, Mathias, Miller, Sacks or filter Miller forcing, or the forcing with promises, `ω₂`
times with countable supports over a model of the diamond principle, and then force with a Souslin
tree. The last model satisfies the separation and unpredictability principles. Each theorem gives
them together with the full profile, with `𝔠 = ℵ₂`, and with the other principles which are known
in the model. The parameter `power` says whether `2^ℵ₁ > 𝔠`, and both values are possible in every
case.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel ProperIteration PartitionForcing PartitionForcing.Different PartitionPromise
  ProperPreservation CoherentNormality

/-- **The Laver model followed by a Souslin tree.** `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, Borel's conjecture,
bounded localisation, small hitting families and the separation and unpredictability principles,
with `𝔠 = ℵ₂`. -/
theorem exists_laver_separation (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      SmallHittingIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  have hCH := hM.ch
  have hc : ContinuumEqAleph2In (M.extend _ hG).carrier :=
    ⟨laverIter_aleph2_injects_powerset_omega M hCH hG,
      csIter_continuum_le _ hCH (laverIterSpec_allProper M) (laverIterSpec_isoFixed M) hG⟩
  have hS := smallHittingIn_laver M hCH hG
  obtain ⟨N, hN, h⟩ := exists_treeExtension_of_iteration hM allPic_laver (fun _ _ _ _ ↦ rfl) hG
    (fun T hT hTS ↦ laverIter_preserves_binarySouslinTree M hT hTS hG) hc
    (.of_laver hS.splittingNumberEqAleph1In (not_boundingNumberEqAleph1In_laver M hCH hG)
      (.of_sparseAgreement (sparseAgreementIn_laver M hCH hG))) (by simp) (by simp)
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.boundedLocalizationIn (boundedLocalizationIn_laver hCH hG),
    hN.treeStep.smallHittingIn_iff.mpr hS, hN.separationPrincipleIn,
    hN.unpredictabilityPrincipleIn⟩

/-- **The Mathias model followed by a Souslin tree.** `cov(ℳ) = ℵ₁ < 𝔰, 𝔟`, Borel's conjecture,
bounded localisation and the separation and unpredictability principles, with `𝔠 = ℵ₂`. -/
theorem exists_mathias_separation (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (mathiasIterPoset M) (mathiasIterPoset M).one_mem_P
  have hCH := hM.ch
  have hc := Mathias.continuumEqAleph2In M hG hCH
  obtain ⟨N, hN, h⟩ := exists_treeExtension_of_iteration hM allPic_mathias (fun _ _ _ _ ↦ rfl) hG
    (fun T hT hTS ↦ mathiasIter_preserves_binarySouslinTree M hT hTS hG) hc
    (.of_mathias (Mathias.not_splittingNumberEqAleph1In M hG hCH)
      (Mathias.not_boundingNumberEqAleph1In M hG hCH)
      (.of_sparseAgreement (Mathias.sparseAgreementIn M hG hCH))) (by simp) (by simp)
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.boundedLocalizationIn (boundedLocalizationIn_mathias hCH hG), hN.separationPrincipleIn,
    hN.unpredictabilityPrincipleIn⟩

/-- **The Miller model followed by a Souslin tree.** `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, bounded
localisation, Miller reaping, grouping and approximation, and the separation and unpredictability
principles, with `𝔠 = ℵ₂`. -/
theorem exists_miller_separation (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (millerIterPoset M) (millerIterPoset M).one_mem_P
  have hCH := hM.ch
  have hp := millerPrinciplesIn_miller M hCH hG
  have hc : ContinuumEqAleph2In (M.extend _ hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
      hp.2.2.not_chIn,
      csIter_continuum_le _ hCH (millerIterSpec_allProper M) (millerIterSpec_isoFixed M) hG⟩
  obtain ⟨N, hN, h⟩ := exists_treeExtension_of_iteration hM allPic_miller (fun _ _ _ _ ↦ rfl) hG
    (fun T hT hTS ↦ millerIter_preserves_binarySouslinTree M hT hTS hG) hc
    (.of_miller (miller_meagreUniformityEqAleph1In M hCH hG)
      hp.1.meagreCoveringEqAleph1In hp.2.2.not_dominatingNumberEqAleph1In) (by simp) (by simp)
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.boundedLocalizationIn (boundedLocalizationIn_miller hCH hG),
    hN.treeStep.millerReapingIn_iff.mpr hp.1, hN.treeStep.millerGroupingIn_iff.mpr hp.2.1,
    hN.treeStep.millerApproximationIn_iff.mpr hp.2.2, hN.separationPrincipleIn,
    hN.unpredictabilityPrincipleIn⟩

/-- **The Sacks model followed by a Souslin tree.** `𝔡 = non(ℳ) = ℵ₁`, a partition of Cantor space
into `ℵ₁` closed sets, the slalom property, bounded localisation and the separation and
unpredictability principles, with `𝔠 = ℵ₂`. -/
theorem exists_sacks_separation (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (sacksIterPoset M) (sacksIterPoset M).one_mem_P
  obtain ⟨-, -, hc, -, hu, hP, hT⟩ := sacksIter_closedPartition_profile M hM.diamond hG
  obtain ⟨N, hN, h⟩ := exists_treeExtension_of_iteration hM allPic_sacks (fun _ _ _ _ ↦ rfl) hG hT
    hc (.of_sacks hu hP) (by simp) (by simp)
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.slalomPropertyIn (slalomPropertyIn_sacks hM.ch hG),
    hN.boundedLocalizationIn (boundedLocalizationIn_sacks hM.ch hG), hN.separationPrincipleIn,
    hN.unpredictabilityPrincipleIn⟩

/-- **The filter Miller model followed by a Souslin tree.** `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, Miller reaping
and the separation and unpredictability principles, with `𝔠 = ℵ₂`. -/
theorem exists_filterMiller_separation (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (FilterMiller.iterPoset M) (ForcingPoset.one_mem_P _)
  have hCH := hM.ch
  have hc := FilterMiller.continuumEqAleph2In M hG hCH
  have hr : MillerReapingIn (M.extend _ hG).carrier := FilterMiller.iter_reaping M hCH hG
  have hs := FilterMiller.not_splittingNumberEqAleph1In M hG hCH
  have hd := mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hf := Bool.false_ne_true
  obtain ⟨N, hN, h⟩ := exists_treeExtension_of_iteration hM (S := FilterMiller.iterSpec M)
    FilterMiller.supplies_isPicIn.stage (fun _ _ _ _ ↦ rfl) hG
    (fun T hT hTS ↦ FilterMiller.iter_souslin M hT hTS hG) hc
    ⟨iff_of_false hf hs, iff_of_false hf (not_not_intro hr.boundingNumberEqAleph1In),
      iff_of_true rfl hd, iff_of_false hf (not_not_intro hr.meagreCoveringEqAleph1In),
      iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs),
      iff_of_false hf (not_borelIn_of_boundingNumberEqAleph1In hr.boundingNumberEqAleph1In),
      iff_of_false hf (not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd)⟩
    (by simp) (by simp)
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.treeStep.millerReapingIn_iff.mpr hr,
    hN.separationPrincipleIn,
    hN.unpredictabilityPrincipleIn⟩

/-- An iteration of finitely decisive posets in which point-countable families of closed sets omit
points, followed by a Souslin tree. -/
private theorem noPartition_of_iteration {power : Bool} {M : CTM.{u}}
    (hM : IsGround M.carrier power) {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S)
    (hSt : power = false → ∀ γ P L, S.stageB γ P L = laverNiceB M.carrier P L)
    (hFD : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      FinitelyDecisive (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (ha : Avoiding (M.extend _ hG).carrier) :
    ∃ N : CTM.{u}, (withTree power true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  have hCH := hM.ch
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  have hsl := slalom_iteration hFD _ (ZFSet.mem_insert _ _) G hG
  have hc : ContinuumEqAleph2In (M.extend _ hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
      ha.not_ch, hAll.continuum_le hCH hG⟩
  have hd := hsl.dominatingNumberEqAleph1In hsub hCH h1
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hf := Bool.false_ne_true
  obtain ⟨N, hN, h⟩ := exists_treeExtension_of_iteration hM hAll hSt hG
    (fun T hT hTS ↦ souslin_iteration hFD hT hTS _ (ZFSet.mem_insert _ _) G hG) hc
    ⟨iff_of_true rfl (dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd),
      iff_of_false hf (not_not_intro hb), iff_of_false hf (not_not_intro hd),
      iff_of_false hf (not_not_intro
        (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd)),
      iff_of_false hf (not_not_intro (hsl.meagreUniformityEqAleph1In hsub hCH h1)),
      iff_of_false hf (not_borelIn_of_boundingNumberEqAleph1In hb),
      iff_of_false hf (not_closedPartitionIn_of_avoiding ha)⟩ (by simp) fun _ ↦ .inr ha
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.slalomPropertyIn (hsl.slalomPropertyIn hsub hCH h1),
    hN.boundedLocalizationIn (hsl.boundedLocalizationIn hsub hCH h1), hN.separationPrincipleIn,
    hN.unpredictabilityPrincipleIn⟩

/-- **Small invariants without partitions, followed by a Souslin tree.** `𝔡 = non(ℳ) = ℵ₁`, no
partition of Cantor space into `ℵ₁` closed sets, the slalom property, bounded localisation and the
separation and unpredictability principles, with `𝔠 = ℵ₂`. -/
theorem exists_noPartition_separation (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  cases power
  · obtain ⟨b, hb, hbf, hbs⟩ := exists_book (hM.gch rfl)
    obtain ⟨G, hG, -⟩ := exists_generic M (iter M hb) (iter M hb).one_mem_P
    exact noPartition_of_iteration hM (supplies_thin_isPicIn hb).stage (fun _ _ _ _ ↦ rfl)
      (spec_finitelyDecisive M hb) hG (iter_avoiding hb hM.ch hbf hbs hG)
  · have hκ := aleph2In_mem (M := M.carrier)
    have ho := isOrdinal_aleph2In (M := M.carrier)
    have hAll : AllPic (promiseSpec M hκ ho) := (supplies_promise_isPicIn M hκ ho).stage
    obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (promiseSpec M hκ ho)
      (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
    exact noPartition_of_iteration hM hAll (by simp)
      (supplies_promise_finitelyDecisive M hκ ho).stage hG
      ((promiseStages_promiseSpec hκ ho).avoiding hM.ch hAll hG)

/-- An extension with `𝔡 = ℵ₁ < non(ℳ)` in which point-countable families of closed sets omit
points, followed by a Souslin tree. -/
private theorem noPartition_uniformity_of_pair {power : Bool} (W : CTM.{u})
    (hT : SouslinPairIn W.carrier) (hc : ContinuumEqAleph2In W.carrier)
    (hp : power ↔ ¬ PowerAleph1EqContinuumIn W.carrier) (ha : Avoiding W.carrier)
    (hd : DominatingNumberEqAleph1In W.carrier) (hn : ¬ MeagreUniformityEqAleph1In W.carrier) :
    ∃ N : CTM.{u}, (withTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hf := Bool.false_ne_true
  have hv : InvariantValues W.carrier true false false false true false false :=
    ⟨iff_of_true rfl (dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd),
      iff_of_false hf (not_not_intro hb), iff_of_false hf (not_not_intro hd),
      iff_of_false hf (not_not_intro
        (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd)), iff_of_true rfl hn,
      iff_of_false hf (not_borelIn_of_boundingNumberEqAleph1In hb),
      iff_of_false hf (not_closedPartitionIn_of_avoiding ha)⟩
  obtain ⟨N, hN, h⟩ := exists_treeExtension_of_pair W (hv.cell_withTree power hc hp) hT (by simp)
    fun _ ↦ .inr ha
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.separationPrincipleIn,
    hN.unpredictabilityPrincipleIn⟩

/-- **`𝔡 = ℵ₁ < non(ℳ)` without partitions, followed by a Souslin tree.** Cantor space has no
partition into `ℵ₁` closed sets, and the separation and unpredictability principles hold, with
`𝔠 = ℵ₂`. -/
theorem exists_noPartition_uniformity_separation (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  cases power
  · obtain ⟨W, hT, ha, hc, hp, hd, hn⟩ := Different.exists_ctm_avoiding_large_uniformity.{u}
    exact noPartition_uniformity_of_pair W hT hc (by simp [hp]) ha hd hn
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  have hκ := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hAll : AllPic (alternate (promiseSpec M hκ ho) (wideSpec M hκ ho)) :=
    allPic_alternate (supplies_promise_isPicIn M hκ ho) (supplies_wide_isPicIn M hκ ho)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (alternate (promiseSpec M hκ ho)
    (wideSpec M hκ ho)) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨T, hT, hTS, hN⟩ := diamondIn_exists_souslinPair_code hM.diamond
  refine noPartition_uniformity_of_pair _ (hN _ (subset_genericExtension _ hG.one_mem)
      (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG)
      (souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
        alternate_stage ((supplies_promise_finitelyDecisive M hκ ho).mono
            fun _ _ ↦ preservesSouslin_of_finitelyDecisive)
          (supplies_wide_preservesSouslin M hκ ho) hγ hK H hH T
          (subset_genericExtension _ hK.one_mem hT)) hT hTS _ (ZFSet.mem_insert _ _) G hG))
    (hAll.continuumEqAleph2In hCH hG (supplies_promise_addsReal M hκ ho).cofinally_left)
    (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)))
    ((promiseStages_alternate hκ ho _).avoiding hCH hAll hG)
    (alternate_dominatingNumberEqAleph1In hCH hAll
      (supplies_promise_givesBounding M hκ ho) (supplies_wide_givesBounding M hκ ho) hG)
    (hAll.not_meagreUniformity hCH hG (supplies_wide_makesMeagre M hκ ho).cofinally_right)

end TopologyByExample.Forcing.UniverseProfile
