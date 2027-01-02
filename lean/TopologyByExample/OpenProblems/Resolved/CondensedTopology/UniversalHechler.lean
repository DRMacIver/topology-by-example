/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.UniversalDecisions
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.UniversalProjection
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsUniversal
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.IndependentSplitting.LastModel
import TopologyByExample.Forcing.Iteration.FiniteSupport.CentredStages

/-!
# Intermediate traces in a Hechler model

Start with a countable transitive model of CH and iterate Hechler forcing
with finite supports for ω₂ stages. Every locally universally Baire family
in the final model agrees on the reals of each stage with a universally
Baire family in the final model. At stationarily many stages this trace
itself belongs to the stage and reflects decisions for a given definable
relation on reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel Book MillerReflect TopologyByExample.IndependentSplitting

/-- The Hechler iteration supplies an eventual bound on the reals of
each intermediate model. -/
theorem exists_dominating_iteration :
    ∃ (M : CTM.{u}) (B : Book M) (G : Set ZFSet.{u}) (hG : IsGeneric (B.poset B.index_top) G),
      CHIn M.carrier ∧ HechlerStages B ∧
      ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), ∃ b ∈ omegaFunsIn (St hG B.index_top),
        ∀ x ∈ omegaFunsIn (St hG (B.index_lt hα)), EventuallyLe x b := by
  obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{u}
  obtain ⟨f, hf, hff, hbook⟩ := Hechler.exists_book M hCH
  let B : Book M := ⟨f, hf, hff⟩
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  obtain ⟨A, hA, hs⟩ := Hechler.exists_eventuallySplits hCH
  obtain ⟨E, hE, he, he'⟩ := hs.exists_often hA
  refine ⟨M, B, G, hG, hCH, ⟨fun α hα ↦ (hbook α hα).choose,
    fun α hα K hK ↦ ((hbook α hα).choose_spec K hK).2⟩, fun α hα ↦ ?_⟩
  obtain ⟨hg, h⟩ := hbook α hα
  obtain ⟨⟨b, hb, hd⟩, -⟩ := Hechler.exists_reals M hf hff hα hg
    (fun K hK ↦ (h K hK).2) hE he he' hG (res_gen hG (B.index_lt hα))
  refine ⟨b, ?_, hd⟩
  unfold St
  rw [st_top hG]
  exact hb

/-- In one countable transitive model each locally universally Baire
family admits a trace on an intermediate CH model that contains any
prescribed subset of ω₁. The trace belongs to that intermediate model
and, in the final model, it has a universally Baire extension. It also
reflects decisions for any prescribed definable relation on the reals. -/
theorem exists_reflecting_model :
    ∃ V : CTM.{u}, ∀ A ∈ V.carrier, A ⊆ omegaFunsIn V.carrier → LocalIn V.carrier A →
      ∀ R, Definable2 V.carrier R → ∀ p ∈ V.carrier, p ⊆ aleph1In V.carrier →
        ∃ W : CTM.{u}, W.carrier ⊆ V.carrier ∧ CHIn W.carrier ∧
          aleph1In W.carrier = aleph1In V.carrier ∧ p ∈ W.carrier ∧
          A ∩ omegaFunsIn W.carrier ∈ W.carrier ∧ ReflectsDecisions W.carrier V.carrier A R ∧
          ∃ b ∈ omegaFunsIn V.carrier, (∀ x ∈ omegaFunsIn W.carrier, EventuallyLe x b) ∧
            UniversalIn V.carrier (cut A b) ∧
            cut A b ∩ omegaFunsIn W.carrier = A ∩ omegaFunsIn W.carrier := by
  obtain ⟨M, B, G, hG, hCH, -, hdom⟩ := exists_dominating_iteration.{u}
  refine ⟨M.extend _ (res_gen hG B.index_top), fun A hA hAs hloc R hR p hp hps ↦ ?_⟩
  have h1 := aleph1_st hG B.index_top
  obtain ⟨β, hβ, hp'⟩ := exists_stage_of_subset hG aleph1In_mem
    (hasInjectionIn_refl aleph1In_mem) hp (hps.trans (by rw [h1]))
  obtain ⟨S, -, hs, h⟩ := exists_stationary_reflection hG hCH hA hAs hR
  obtain ⟨ht, ht'⟩ := isClubInAt_above aleph2In_mem OCAZFC.isRegularUncountableIn_aleph2 hβ
  obtain ⟨α, hα, hβα⟩ := hs.2 _ (ground_subset hG B.index_top ht) ht'
  obtain ⟨ha, -, htr, href⟩ := h α hα
  obtain ⟨b, hb, hd⟩ := hdom α ha
  have hst := B.index_lt ha
  refine ⟨M.extend _ (res_gen hG hst), st_mono hG B.index_top hst (B.index_subset hst),
    fsIter_chIn M B.mem B.func ha hCH (res_gen hG hst), (aleph1_st hG hst).trans h1.symm,
    st_mono hG hst (B.index_lt hβ) (B.subset_of_mem hst (ZFSet.mem_sep.mp hβα).2) hp',
    htr, href, b, hb, hd, hloc b hb, ?_⟩
  ext x
  rw [ZFSet.mem_inter, ZFSet.mem_inter, cut, ZFSet.mem_sep]
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, hd x h.2⟩, h.2⟩⟩

end TopologyByExample.Forcing.UniversalBaire
