/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Preservation
public import TopologyByExample.Forcing.LaverHitting.Reflect
import TopologyByExample.Forcing.LaverHitting.Extension

/-!
# Reflection and preservation in the Laver model

Reflect the tests to an early stage. CH there bounds the size of the family,
and the extension property preserves its effect on arbitrary new tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel LaverReflect LaverHitting

/-- Reflect to a stage satisfying CH, then use preservation to
produce small ω-hitting subfamilies. -/
theorem smallHittingIn_laver (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    SmallHittingIn (M.extend _ hG).carrier := by
  intro H hm hi hh
  obtain ⟨α, ha, E, hmE, hs, ht⟩ := laverReflect_hitting M hCH hG hm hi hh
  let A := (laverReflectStage M hG ha).carrier
  have hE := stage_subset M hG ha hmE
  have hsub : E ⊆ powersetIn A ZFSet.omega := fun b hb ↦
    (mem_powersetIn omega_mem).mpr ⟨trans hmE hb, (hi b (hs hb)).1⟩
  have hP := stage_subset M hG ha (powersetIn_mem omega_mem)
  refine ⟨E, hE, hs, hasInjectionIn_trans hE hP aleph1In_mem
    (hasInjectionIn_of_subset hE hsub) (small M hG hCH ha omega_mem isCountableIn_omega), ?_⟩
  exact Extension.preserves (S := laverIterSpec M) (hα := ZFSet.mem_insert _ _)
    (laver_extension M) (laverIterSpec_allProper M)
    (ZFSet.mem_insert_of_mem _ ha)
    (isOrdinal_aleph2In.isTransitive _ ha) hG hmE ht

/-- Every family of at most ℵ₁ functions is bounded by a later Laver real. -/
theorem not_boundingNumberEqAleph1In_laver (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨F, hm, hc, hf, hu⟩
  obtain ⟨α, ha, he⟩ := laverIter_catch_aleph1_family M hCH hG hm hf hc
  let A := laverReflectStage M hG ha
  have hk := stageLaverFilter_isGeneric M ha hG
  let f := stageLaverReal M ha hG
  have hfn : ZFSet.IsFunc ZFSet.omega ZFSet.omega f :=
    (mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn A hk)).2
  let R := val G (laverAllRealsName M)
  have hR : R ∈ (M.extend _ hG).carrier :=
    ⟨_, laverAllRealsName_mem M, isName_laverAllRealsName M, rfl⟩
  have hα := ground_subset M hG (trans aleph2In_mem ha)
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
