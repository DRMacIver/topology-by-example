/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferAlphabet
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferBook
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferReflect
import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferTail
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import TopologyByExample.Forcing.IndependentSplitting.LastModel
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A model in which universal Baireness is a local property

In the final model of the finite-support iteration of Hechler forcing of length `ω₂` over a model of
the continuum hypothesis, every set of reals whose eventually bounded parts are universally Baire
is itself universally Baire.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel Book MillerReflect PartitionForcing Hechler
  TopologyByExample.TrivialAutomorphisms TopologyByExample.IndependentSplitting

/-- A set of ordinals of the model has an increasing enumeration in the model. -/
private theorem exists_enumeration {M : Set ZFSet.{u}} [TransitiveModel M] {S : ZFSet.{u}}
    (hS : S ∈ M) (ho : ∀ y ∈ S, ZFSet.IsOrdinal y) :
    ∃ δ ∈ M, ZFSet.IsOrdinal δ ∧ ∃ e ∈ M, (∀ j ∈ δ, apply e j ∈ S) ∧
      (∀ j ∈ δ, ∀ l ∈ j, apply e l ∈ apply e j) ∧ ∀ β ∈ S, ∃ j ∈ δ, apply e j = β := by
  obtain ⟨hδ, -⟩ := ordCollapse_graph_mem hS ho
  have hd := definable2_ordCollapse hS
  obtain ⟨e, he, hef, h⟩ := exists_selector_of_definable hδ hS
    (P := fun j x ↦ j = ordCollapse S x) (by zfdef [hd]) fun j hj ↦
      (mem_ordType.mp hj).imp fun x hx ↦ ⟨hx.1, hx.2.symm⟩
  have hoδ := isOrdinal_ordType ho
  refine ⟨_, hδ, hoδ, e, he, fun j hj ↦ apply_mem_codomain hef hj, fun j hj l hl ↦ ?_,
    fun β hβ ↦ ?_⟩
  · have hl' := hoδ.mem_trans hl hj
    rw [← ordCollapse_mem_iff_of_ordinals ho (apply_mem_codomain hef hl')
      (apply_mem_codomain hef hj), ← h l hl', ← h j hj]
    exact hl
  have hj := mem_ordType.mpr ⟨β, hβ, rfl⟩
  exact ⟨_, hj, ordCollapse_inj_of_ordinals ho (apply_mem_codomain hef hj) hβ (h _ hj).symm⟩

private theorem isCountableIn_entries {M : Set ZFSet.{u}} [TransitiveModel M] :
    IsCountableIn M entries.{u} := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h : IsCountableIn M ZFSet.omega.{u} := hasInjectionIn_refl hw
  exact isCountableIn_prod hw (prod_mem hw (prod_mem hw hw)) h (isCountableIn_prod hw
    (prod_mem hw hw) h (isCountableIn_prod hw hw h h))

private theorem universal_congr {S T : Set ZFSet.{u}} [TransitiveModel S] [TransitiveModel T]
    {A : ZFSet.{u}} (h : S = T) (hU : UniversalIn S A) : UniversalIn T A := by
  subst h
  exact hU

/-- **Globalization.** In the final model of a coded iteration of Hechler forcing over a model of
the continuum hypothesis, a set of reals is universally Baire if all its eventually bounded parts
are universally Baire. -/
theorem globalizationIn_of_coded {M : CTM.{u}} {B : Book M} {C : ZFSet.{u}} {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) (hCH : CHIn M.carrier) (hB : B.IsCoded C)
    (hdom : ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
      ∃ b ∈ omegaFunsIn (St hG B.index_top),
        ∀ x ∈ omegaFunsIn (St hG (B.index_lt hα)), EventuallyLe x b) :
    GlobalizationIn (St hG B.index_top) := by
  intro A hA hAs hloc
  obtain ⟨c, hc, hci⟩ := isCountableIn_entries (M := M.carrier)
  have hcV := ground_subset hG B.index_top hc
  obtain ⟨S, -, hs, h⟩ := exists_stationary_reflection hG hCH hA hAs (definable_codedReads hcV)
  obtain ⟨ht, ht'⟩ := isClubInAt_above aleph2In_mem OCAZFC.isRegularUncountableIn_aleph2
    (isOrdinal_aleph2In.mem_trans ZFSet.omega_zero (omega_mem_aleph2 (V := M.carrier)))
  obtain ⟨γ, hγS, -⟩ := hs.2 _ (ground_subset hG B.index_top ht) ht'
  obtain ⟨hγ, -, htr, href⟩ := h γ hγS
  obtain ⟨b, hb, hd⟩ := hdom γ hγ
  have hγi := B.index_lt hγ
  have hγs := B.index_subset hγi
  let W := M.extend _ (res_gen hG hγi)
  -- the later stages
  obtain ⟨δ, hδ, ho, e, he, he1, he2, he3⟩ := exists_enumeration
    (S := ZFSet.sep (γ ⊆ ·) (aleph2In M.carrier)) (sep_mem_of_definable
      (have := B.index_mem hγi; by zfdef) aleph2In_mem)
    fun y hy ↦ isOrdinal_aleph2In.mem (ZFSet.mem_sep.mp hy).1
  have hF : Frame B C (aleph2In M.carrier) γ e W.carrier (B.res G γ) δ :=
    { coded := hB
      last := B.index_top
      start := hγi
      sub := hγs
      generic := res_gen hG hγi
      model := rfl
      e_mem := he
      maps := fun j hj ↦ ZFSet.mem_sep.mp (he1 j hj)
      mono := he2
      onto := fun β hβ hs ↦ he3 β (ZFSet.mem_sep.mpr ⟨hβ, hs⟩)
      length := ground_subset hG hγi hδ
      ordinal := ho }
  have hVe : B.ext (aleph2In M.carrier) G = St hG B.index_top := by
    unfold St
    rw [st_top hG]
    rfl
  have := ext_model B.index_top hG
  -- the trace of the set is universally Baire in the intermediate model
  have hU : UniversalIn W.carrier (A ∩ omegaFunsIn W.carrier) :=
    hF.reflect_universal hG rfl (universal_congr hVe.symm (hloc b hb)) htr fun r hr ↦
      ⟨fun h ↦ ZFSet.mem_inter.mpr ⟨(ZFSet.mem_sep.mp h).1, hr⟩,
        fun h ↦ ZFSet.mem_sep.mpr ⟨(ZFSet.mem_inter.mp h).1, hd r hr⟩⟩
  have hg := (tail_generic_iff B.index_top hγi hγs (res_gen hG hγi)).mpr ⟨hG, rfl⟩
  have hV := (tail_extend B.index_top hγi hγs (res_gen hG hγi) hg).trans hVe
  exact universal_of_correct hg hV hU hA fun r hr side hs ↦
    Decided.correct (tail_hasCCC B.index_top hγi hγs (res_gen hG hγi)) hg hV
      (ground_subset hG hγi hc) hci hU (fun r hr ↦ ZFSet.mem_inter.trans (and_iff_left hr)) href
        hr hs

/-- There is a countable transitive model of ZFC in which universal Baireness is determined by
eventually bounded parts. -/
theorem exists_globalization_model : ∃ V : CTM.{u}, GlobalizationIn V.carrier := by
  obtain ⟨M, B, C, G, hG, hCH, hB, hdom⟩ := exists_coded_iteration.{u}
  exact ⟨M.extend _ (res_gen hG B.index_top), globalizationIn_of_coded hG hCH hB hdom⟩

assert_standard_axioms exists_globalization_model

end TopologyByExample.Forcing.UniversalBaire
