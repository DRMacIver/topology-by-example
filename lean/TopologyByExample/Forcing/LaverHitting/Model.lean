/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LaverModel
public import TopologyByExample.Forcing.Principles.SmallHitting
import TopologyByExample.Forcing.ConvergenceModels.OmegaHitting
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps

/-!
# Small ω-hitting subfamilies and dominating reals in the Laver model

Laver forcing preserves the sets which meet all infinite sets of a countable elementary submodel.
So every ω-hitting family of the Laver model has an ω-hitting subfamily of size at most ℵ₁. The
Laver reals show that the bounding number is greater than ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation

/-- In the Laver model every ω-hitting family has an ω-hitting subfamily of size at most ℵ₁. -/
theorem smallHittingIn_laver (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    SmallHittingIn (M.extend _ hG).carrier :=
  allPic_laver.smallHittingIn hCH supplies_laver_rowPreservingFor.stage hG

/-- Every family of at most ℵ₁ functions is bounded by a later Laver real. -/
theorem not_boundingNumberEqAleph1In_laver (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨F, hm, hc, hf, hu⟩
  obtain ⟨α, ha, he⟩ := laverIter_catch_aleph1_family M hCH hG hm hf hc
  let A := StageReflect.stage hG ha
  have hk := stageLaverFilter_isGeneric M ha hG
  let f := stageLaverReal M ha hG
  have hfn : ZFSet.IsFunc ZFSet.omega ZFSet.omega f :=
    (mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn A hk)).2
  let R := val G (laverAllRealsName M)
  have hR : R ∈ (M.extend _ hG).carrier :=
    ⟨_, laverAllRealsName_mem M, isName_laverAllRealsName M, rfl⟩
  have hα := StageReflect.ground_subset hG (trans aleph2In_mem ha)
  have hd : Definable1 (M.extend _ hG).carrier (fun z ↦ ZFSet.pair α z ∈ R) :=
    ((Delta0Pred.pair_mem_const trans nonempty hR 0 1).spec hα).toDefinable
  have hfm : f ∈ (M.extend _ hG).carrier := by
    have eq : f = ZFSet.sep (fun z ↦ ZFSet.pair α z ∈ R)
        (ZFSet.prod ZFSet.omega ZFSet.omega) := by
      ext z
      rw [ZFSet.mem_sep, mem_val_laverAllRealsName M hG ha]
      exact ⟨fun hz ↦ ⟨hfn.1 hz, hz⟩, And.right⟩
    rw [eq]
    exact sep_mem_of_definable hd (prod_mem omega_mem omega_mem)
  obtain ⟨g, hg, hnot⟩ := hu f (mem_omegaFunsIn.mpr ⟨hfm, hfn⟩)
  exact hnot (laverReal_dominates_ground A hk (he hg))

/-- The two principles hold in every Laver extension of the indicated form. -/
theorem laverPrinciplesIn_laver (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    SmallHittingIn (M.extend _ hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier :=
  ⟨smallHittingIn_laver M hCH hG,
    not_boundingNumberEqAleph1In_laver M hCH hG⟩

/-- A countable transitive model of the joint hypotheses. -/
theorem exists_ctm_laverPrinciples : ∃ N : CTM.{u},
    SmallHittingIn N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier := by
  obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  exact ⟨M.extend _ hG, laverPrinciplesIn_laver M hCH hG⟩

end TopologyByExample.Forcing
