/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsFamilies
public import TopologyByExample.Axioms.Independence.BinarySouslinTree
import TopologyByExample.Forcing.NSVTower.CentredModel
import TopologyByExample.Forcing.Preservation.SouslinProduct
import TopologyByExample.Forcing.Preservation.SigmaCentred
import TopologyByExample.Forcing.Souslin.Poset

/-!
# A common model for maximal traces, separation and a Souslin tree

Start with the σ-centred model of Nyikos, Soukup and Veličković and add
a real by Dow's growth forcing on the consecutive differences. Its range
is maximal on the tower and the tree survives by σ-centredness.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid


namespace IntervalOrder

private theorem strict {N : Set ZFSet.{u}} [TransitiveModel N] {A T : ZFSet.{u}}
    (h : IsIncOmega1TowerIn N A)
    (ht : ∀ i ∈ aleph1In N, ∀ k ∈ ZFSet.omega, ZFSet.pair i k ∈ T ↔ k ∈ apply A i) :
    Strict ZFSet.omega (aleph1In N) T := by
  constructor
  · intro i hi m hm
    obtain ⟨k, hk, hmk⟩ := (h.2.1 _ hi).2 m hm
    have hkw := (h.2.1 _ hi).1 hk
    exact ⟨_, hkw, hmk, (ht i hi k hkw).mpr hk⟩
  intro i hi j hj hij
  obtain ⟨⟨b, hb, hh⟩, hn⟩ := h.2.2 i hi j hj hij
  refine ⟨⟨b, hb, fun k hk hbk hi' ↦
    (ht _ hj _ hk).mpr (hh _ ((ht _ hi _ hk).mp hi') hbk)⟩, ?_⟩
  intro m hm
  by_contra hno
  refine hn ⟨m, hm, fun k hk hmk ↦ ?_⟩
  have hkw := (h.2.1 _ hj).1 hk
  exact by_contra fun h' ↦ hno ⟨_, hkw, hmk, (ht _ hj _ hkw).mpr hk,
    fun ht' ↦ h' ((ht _ hi _ hkw).mp ht')⟩

private theorem escape {N : Set ZFSet.{u}} [TransitiveModel N] {A T : ZFSet.{u}}
    (h : Crossing.Maximal N A)
    (ht : ∀ i ∈ aleph1In N, ∀ k ∈ ZFSet.omega, ZFSet.pair i k ∈ T ↔ k ∈ apply A i) :
    Escape N ZFSet.omega (aleph1In N) T := by
  obtain ⟨C, hc, he, hh⟩ := h
  obtain ⟨hc, hs⟩ := (mem_powersetIn omega_mem).mp hc
  refine ⟨C, hc, hs, fun i hi ↦ (he _ hi).mono fun k hk h ↦
    ⟨h.1, fun ht' ↦ h.2 ((ht i hi k hk).mp ht')⟩, ?_⟩
  intro x hx hxc ho
  obtain ⟨i, hi, hi'⟩ := hh _ ((mem_powersetIn hc).mpr ⟨hx, hxc⟩) ho
  exact ⟨i, hi, hi'.mono fun k hk h ↦ ⟨h.1, (ht i hi k hk).mpr h.2⟩⟩

/-- One extension has all three properties of the tower and a binary Souslin tree. -/
theorem model : ∃ V : CTM.{u}, Joint V.carrier ∧ ExistsBinarySouslinTreeIn V.carrier := by
  obtain ⟨M, ⟨S, hs, hst⟩, hma, hch, hsize, -, A, ha, hA, hsc⟩ :=
    exists_ctm_st_ma_sigma_centred_nsv.{u}
  obtain ⟨B, hb, T, ht, hrow, ho, hx, hm, htr⟩ := Crossing.differences ha hA
  obtain ⟨P, hp, hσ, e, he, hc⟩ := Crossing.growth hsize hb
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hccc := isSigmaCentredIn_implies_hasCCC P hσ
  let V := M.extend P hG
  let : TransitiveModel (genericExtension M.carrier P.P G) := V.model
  have h1 := ccc_aleph1In_eq M P hccc hG
  obtain ⟨hw, hmax⟩ := Crossing.create hG hc he hb ht hp hrow ho hx hm htr h1
  have hst' := prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M P hs hst
    (prod_hasCCC_of_sigmaCentred P _ hσ (souslinTreePoset_hasCCC S hs hst)) hG
  refine ⟨V, ⟨T, subset_genericExtension P hG.one_mem ht, ?_, ?_,
    split hG hccc hc he hb hw hma hch ha hA ht hsc hm⟩, S,
    subset_genericExtension P hG.one_mem hs, hst'⟩
  · rw [show aleph1In V.carrier = _ from h1]
    exact strict hA hm
  · exact escape (N := V.carrier) hmax (by rw [show aleph1In V.carrier = _ from h1]; exact hm)

/-- The joint tower assertion evaluated in the ambient universe, and a Souslin tree. -/
@[expose] def Hypothesis : Prop :=
  Joint (Set.univ : Set ZFSet.{0}) ∧ SuslinLine.ExistsBinarySouslinTree

/-- The joint consistency certificate. -/
noncomputable def certificate : ConsistentWithZFC Hypothesis where
  sentence := .and (Classical.choose sentence) existsBinarySouslinTreeSentence
  isSentence := by
    change max _ _ = 0
    rw [(Classical.choose_spec sentence).1, isSentence_existsBinarySouslinTreeSentence]
    rfl
  faithful := and_congr ((Classical.choose_spec sentence).2 Set.univ)
    satisfies_existsBinarySouslinTreeSentence_univ_iff
  model := by
    obtain ⟨V, hj, hs⟩ := model.{0}
    exact ⟨V, ((Classical.choose_spec sentence).2 V.carrier).mpr hj,
      satisfies_existsBinarySouslinTreeSentence_iff.mpr hs⟩

end IntervalOrder

end TopologyByExample.Forcing.Dow
