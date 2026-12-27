/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.AgreementIn
public import TopologyByExample.Forcing.LargePower.Ground
public import TopologyByExample.Forcing.Mathias.Souslin
public import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Bridge.BorelIn
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement

/-!
# The Mathias model

Iterate Mathias forcing with countable supports for `ω₂` steps over a model of CH. Each family of
at most `ℵ₁` reals belongs to an intermediate model, and the next Mathias real dominates its
functions and is not split by its sets. The Mathias reals also witness sparse agreement, and so
Borel's conjecture holds. Souslin trees of the ground model remain Souslin.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation

namespace Mathias

variable (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (mathiasIterPoset M) G)

include hG in
/-- The filter below a coordinate is generic. -/
theorem stage_isGeneric {α : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    IsGeneric (csIterPoset M (mathiasIterSpec M) hα)
      {p | p ∈ (csIterPoset M (mathiasIterSpec M) hα).P ∧ p ∈ G} :=
  csIter_generic_restrict (mathiasIterSpec M) hα (ZFSet.mem_insert _ _)
    (csIter_subset_kappa (mathiasIterSpec M) hα) hG

/-- The model before a coordinate of the iteration. -/
noncomputable abbrev stage {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) : CTM.{u} :=
  M.extend _ (stage_isGeneric M hG (ZFSet.mem_insert_of_mem _ hα))

variable (hCH : CHIn M.carrier)
include hCH hG

/-- In the Mathias model `𝔟 > ℵ₁`. -/
theorem not_boundingNumberEqAleph1In : ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier :=
  allPic_mathias.not_bounding hCH hG supplies_mathias_addsDominating.cofinally

/-- In the Mathias model `𝔰 > ℵ₁`. -/
theorem not_splittingNumberEqAleph1In :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier :=
  allPic_mathias.not_splitting hCH hG supplies_mathias_addsUnsplit.cofinally

/-- In the Mathias model each separated family of at most `ℵ₁` functions has a reindexing with
sparse agreement. -/
theorem sparseAgreementIn : SparseAgreementIn (M.extend _ hG).carrier :=
  AllLaver.sparseAgreementIn (S := mathiasIterSpec M) supplies_mathias_hasLaverProperty.stage
    (allPic_mathias.chStages hCH) supplies_mathias_addsAvoiding.cofinally hG

/-- The continuum of the Mathias model is `ℵ₂`. -/
theorem continuumEqAleph2In : ContinuumEqAleph2In (M.extend _ hG).carrier :=
  allPic_mathias.continuumEqAleph2In hCH hG
    (supplies_mathias.mono fun N _ h ↦ h ▸ addsReal_mathias N).cofinally

end Mathias

/-- The Mathias model over a constructible model, with a pair of Souslin trees. -/
theorem exists_ctm_mathias_souslinPair :
    ∃ N : CTM.{u}, SouslinPairIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ ¬ SplittingNumberEqAleph1In N.carrier ∧
      ¬ BoundingNumberEqAleph1In N.carrier ∧ BorelIn N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, hN⟩ := exists_ctm_gch_souslinPair.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M (mathiasIterPoset M) (mathiasIterPoset M).one_mem_P
  obtain ⟨h1, -, -⟩ := csIter_cardinal_upper_bounds _ (mathiasIterPoset_hasAleph2CC M hCH)
    (fun _ _ _ ↦ rfl) (mathiasIterPoset_isProper M) hGCH hG
  have hc := Mathias.continuumEqAleph2In M hG hCH
  exact ⟨M.extend _ hG, hN _ (subset_genericExtension _ hG.one_mem)
      (csIter_alephNatIn_eq _ hCH (mathiasIterSpec_allProper M) (mathiasIterSpec_isoFixed M) hG 1)
      (mathiasIter_preserves_binarySouslinTree M hW hWT hG), hc,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h1 hc.1,
    Mathias.not_splittingNumberEqAleph1In M hG hCH, Mathias.not_boundingNumberEqAleph1In M hG hCH,
    BorelIn.of_sparseAgreement (Mathias.sparseAgreementIn M hG hCH)⟩

/-- The Mathias model over a model of CH with `2^ℵ₁ > ℵ₂`, with a Souslin tree. -/
theorem exists_ctm_mathias_large_power :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ SplittingNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      BorelIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (mathiasIterPoset M) (mathiasIterPoset M).one_mem_P
  have hc := Mathias.continuumEqAleph2In M hG hCH
  exact ⟨M.extend _ hG, hc,
    not_powerAleph1EqContinuumIn_of_extension M _ hG (csIter_alephNatIn_eq _ hCH
      (mathiasIterSpec_allProper M) (mathiasIterSpec_isoFixed M) hG) hc.2 hp,
    Mathias.not_splittingNumberEqAleph1In M hG hCH, Mathias.not_boundingNumberEqAleph1In M hG hCH,
    BorelIn.of_sparseAgreement (Mathias.sparseAgreementIn M hG hCH),
    ⟨T, subset_genericExtension _ hG.one_mem hT,
      mathiasIter_preserves_binarySouslinTree M hT hTS hG⟩⟩

end TopologyByExample.Forcing
