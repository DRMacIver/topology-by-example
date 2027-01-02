/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsHulls
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsFilter
public import TopologyByExample.Forcing.Boolean.Elementary.Generic
import TopologyByExample.Forcing.FormulaMeta.ElemTactic

/-!
# Generic filters of prefixes

Each branch meeting all the dense sets of a countable elementary submodel
containing its symbols determines a filter generic over that submodel.
This gives a criterion for Baire measurability using decisions for filters
generic over such models.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel

open Elementary

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I x s θ N B A f : ZFSet.{u}}

/-- A filter generic over an elementary submodel suffices for the dense-set
argument used to transfer decisions. -/
theorem MeetsBelow.of_elem_generic {Q : ForcingPoset V} {K : Set ZFSet.{u}}
    (hn : ElemModel V θ N) (hp : Q.P ∈ N) (hl : Q.le ∈ N) (hk : IsElemGeneric Q N K) :
    MeetsBelow Q {x | x ∈ N} K := by
  refine ⟨fun _ _ h hq he ↦ hk.upward h he.mem_right hq he, ?_⟩
  intro p E hpk hpn hen hd
  change p ∈ N at hpn
  change E ∈ N at hen
  let F := ZFSet.sep (fun q ↦ q ∈ E ∨ ¬ Q.Compat q p) Q.P
  have hf : F ∈ N := by
    unfold F ForcingPoset.Compat ForcingPoset.Le
    elem_sep_mem
  have hdf : Q.IsDense F := by
    intro q hq
    by_cases h : Q.Compat q p
    · obtain ⟨t, ht, htq, htp⟩ := h
      obtain ⟨r, hr, hrt⟩ := hd t ht htp
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrt.mem_left, .inl hr⟩, hrt.trans htq⟩
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr h⟩, .refl hq⟩
  obtain ⟨q, hq, hqf⟩ := hk.meets_dense F hf hdf
  exact ⟨q, hq, hk.subset_K hq, (ZFSet.mem_sep.mp hqf).2.resolve_right
    (not_not.mpr (hk.compat hq hpk))⟩

theorem prefix_in_model (hn : ElemModel V θ N) (hx : ZFSet.IsFunc ZFSet.omega I x)
    (hr : ran x ⊆ N) (hs : s ∈ finSeqs I) (hsx : s ⊆ x) : s ∈ N := by
  obtain ⟨n, h, rfl⟩ := prefix_of_subset hx hs hsx
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp h
  suffices ∀ j, restrict x (zfNat j) ∈ N from this k
  intro j
  induction j with
  | zero =>
    have he : restrict x (zfNat 0) = ∅ := ZFSet.ext fun z ↦
      ⟨fun h ↦ let ⟨_, i, hi, _⟩ := mem_restrict.mp h
        (ZFSet.notMem_empty i hi).elim, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
    exact he.symm ▸ hn.empty
  | succ j ih =>
    have hj := zfNat_mem_omega.{u} j
    have he : restrict x (zfNat (j+1)) =
        insert (ZFSet.pair (zfNat j) (apply x (zfNat j))) (restrict x (zfNat j)) := by
      ext z
      constructor
      · intro hz
        obtain ⟨hz, i, hi, a, rfl⟩ := mem_restrict.mp hz
        rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
        · exact ZFSet.mem_insert_iff.mpr (.inl (congrArg _
            ((pair_mem_iff_apply_eq hx hj).mp hz).symm))
        exact ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨hz, hi⟩)
      intro hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact pair_mem_restrict.mpr ⟨pair_apply_mem_of_isFunc hx hj, ZFSet.mem_insert _ _⟩
      obtain ⟨hz, i, hi, a, rfl⟩ := mem_restrict.mp hz
      exact pair_mem_restrict.mpr ⟨hz, ZFSet.mem_insert_of_mem _ hi⟩
    rw [he]
    exact hn.insert (hn.pair (hn.omega_sub hj) (hr (apply_mem_ran_of_isFunc hx hj))) ih

/-- The finite initial segments of x. -/
def prefixFilter (I x : ZFSet.{u}) : Set ZFSet.{u} := {s | s ∈ finSeqs I ∧ s ⊆ x}

theorem GenericBranch.generic (h : GenericBranch I N x) (hI : I ∈ V)
    (hn : ElemModel V θ N) (hx : ZFSet.IsFunc ZFSet.omega I x) (hr : ran x ⊆ N) :
    IsElemGeneric (prefixPoset hI) N (prefixFilter I x) := by
  refine ⟨fun _ hs ↦ ⟨hs.1, prefix_in_model hn hx hr hs.1 hs.2⟩,
    ⟨empty_seq I, ZFSet.empty_subset _⟩, fun hs ht _ hle ↦
      ⟨ht, ((prefixPoset_le hI).mp hle).2.2.trans hs.2⟩, ?_, ?_⟩
  · intro s t hs ht
    obtain ⟨m, hm, rfl⟩ := prefix_of_subset hx hs.1 hs.2
    obtain ⟨n, hn, rfl⟩ := prefix_of_subset hx ht.1 ht.2
    obtain ⟨l, hl, hml, hnl⟩ := common_bound hm hn
    have hsub {a} (h : a ⊆ l) : restrict x a ⊆ restrict x l := by
      intro p hp
      obtain ⟨hp, i, hi, y, rfl⟩ := mem_restrict.mp hp
      exact pair_mem_restrict.mpr ⟨hp, h hi⟩
    exact ⟨restrict x l, ⟨prefix_mem hx hl, fun _ hz ↦ (mem_restrict.mp hz).1⟩,
      (prefixPoset_le hI).mpr ⟨prefix_mem hx hl, hs.1, hsub hml⟩,
      (prefixPoset_le hI).mpr ⟨prefix_mem hx hl, ht.1, hsub hnl⟩⟩
  intro E he hd
  obtain ⟨s, hs, hsx, hse⟩ := h E he ((denseSeq_iff hI).mpr hd)
  exact ⟨s, ⟨hs, hsx⟩, hse⟩

/-- Dense decisions that apply to all branches generic over suitable
countable elementary submodels suffice for the Baire property. -/
theorem baire_of_generic_decisions (hθ : HThetaSize V θ) (hi : I ∈ HThetaSpace V θ)
    (hb : B ∈ V) (hbs : B ⊆ heredCardLtIn V θ) (hbc : IsCountableIn V B)
    (hf : f ∈ V) (ha : A ∈ V)
    (hdec : ∀ s ∈ finSeqs I, ∃ t ∈ finSeqs I, s ⊆ t ∧ ∃ side : Prop,
      ∀ N, CountableElemModel V θ N → B ⊆ N → s ∈ N →
        ∀ y ∈ branches V I, t ⊆ y → IsElemGeneric (prefixPoset (hθ.sub hi)) N (prefixFilter I y) →
          (apply f y ∈ A ↔ side)) :
    BaireIn V (branches V I) f A := by
  obtain ⟨D, hd, h⟩ := generic_branch_requirements hθ hi hb hbs hbc
  refine baire_of_dense_decisions (hθ.sub hi) hf ha hd fun s hs ↦ ?_
  obtain ⟨t, ht, hst, side, he⟩ := hdec s hs
  refine ⟨t, ht, hst, side, fun y hy hty hh ↦ ?_⟩
  obtain ⟨N, hn, hbN, hr, hg⟩ := h y hy hh
  have hyf := ((mem_branches (hθ.sub hi)).mp hy).2
  exact he N hn hbN (prefix_in_model hn.toElemModel hyf hr hs (hst.trans hty)) y hy hty
    (hg.generic (hθ.sub hi) hn.toElemModel hyf hr)

end TopologyByExample.Forcing.UniversalBaire
