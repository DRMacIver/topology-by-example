/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.FusionMixPool

/-!
# Internal formation of the mixed function

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverIterMix

/-- Data for countably many possible tails above a chosen prefix. -/
structure Data (M : CTM.{u}) {δ β : ZFSet.{u}}
    (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (p r A f : ZFSet.{u}) : Prop where
  sub : δ ⊆ β
  hp : p ∈ (csIterPoset M (laverIterSpec M) hβ).P
  hr : (csIterPoset M (laverIterSpec M) hδ).Le r (restrict p δ)
  hA : A ∈ M.carrier
  hc : IsCountableIn M.carrier A
  ha : (csIterPoset M (laverIterSpec M) hδ).IsAntichain A
  hd : IsPredenseBelow (csIterPoset M (laverIterSpec M) hδ) A r
  hf : f ∈ M.carrier
  hfun : ZFSet.IsFunc A (csIterPoset M (laverIterSpec M) hβ).P f
  hres : ∀ a ∈ A, restrict (apply f a) δ = a
  hle : ∀ a ∈ A, (csIterPoset M (laverIterSpec M) hβ).Le (apply f a) p

/-- The data selected in the ground model, before verifying the forcing conditions. -/
structure Selected (M : CTM.{u}) (δ β r A f q : ZFSet.{u}) : Prop where
  mem : q ∈ M.carrier
  func : IsFunction q
  sub : dom q ⊆ β
  cnt : IsCountableIn M.carrier (dom q)
  res : restrict q δ = r
  tail : ∀ a ∈ A, ∀ ξ ∈ dom (apply f a), ξ ∉ δ → ξ ∈ dom q
  mixed : ∀ ξ ∈ dom q, ξ ∉ δ → Mixed M A f ξ (apply q ξ)

variable {M : CTM.{u}} {δ β p r A f q : ZFSet.{u}}
  {hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  (H : Data M hδ hβ p r A f)

include H in
/-- The set of branch continuations is countable in the ground model. -/
theorem Data.ran_countable : IsCountableIn M.carrier (ran f) := by
  have hfun := isFunction_of_isFunc H.hfun
  have hdom := dom_eq_of_isFunc H.hfun
  refine isCountableIn_of_hasSurjectionIn (ran_mem H.hf) H.hA
    ⟨f, H.hf, ?_, fun y hy => ?_⟩ H.hc
  · simpa only [hdom] using hfun.isFunc_dom_ran
  · obtain ⟨a, h⟩ := mem_ran.mp hy
    exact ⟨a, (ZFSet.pair_mem_prod.mp (H.hfun.1 h)).1, h⟩

include H in
/-- Choose the whole function in the ground model by collection and choice. -/
theorem Data.exists_selected : ∃ q, Selected M δ β r A f q := by
  let S := laverIterSpec M
  let P := csIterPoset M S hβ
  have ht := M.model.trans
  have hn := TransitiveModel.nonempty (M := M.carrier)
  have hδM := csIter_mem_M S hδ
  have hrs := (mem_csIterP S hδ).mp H.hr.mem_left
  let C := dom (ZFSet.sUnion (ran f))
  have hC : C ∈ M.carrier := dom_mem (TransitiveModel.sUnion_mem (ran_mem H.hf))
  have hR : ran f ⊆ P.P := by
    intro y hy
    obtain ⟨a, h⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (H.hfun.1 h)).2
  have hCc : IsCountableIn M.carrier C := by
    obtain ⟨a, ha, _⟩ := H.hd r (ForcingPoset.Le.refl H.hr.mem_left)
    have hx := pair_apply_mem (isFunction_of_isFunc H.hfun)
      ((dom_eq_of_isFunc H.hfun).symm ▸ ha)
    obtain ⟨s, hs, he⟩ := exists_funsIn_ran_eq_of_isCountableIn
      (ran_mem H.hf) P.P_mem hR H.ran_countable (mem_ran.mpr ⟨_, hx⟩)
    obtain ⟨hsM, hsF⟩ := (TransitiveModel.mem_funsIn TransitiveModel.omega_mem P.P_mem).mp hs
    unfold C
    rw [← he]
    apply LaverIterFusion.support_countable hsM hsF
    intro y hy
    rw [he] at hy
    exact ((mem_csIterP S hβ).mp (hR hy)).2.2.2.1
  let T := ZFSet.sep (fun ξ => ξ ∉ δ) C
  have hT : T ∈ M.carrier := TransitiveModel.sep_mem_of_definable (P := fun ξ => ξ ∉ δ)
    (Delta0Pred.mem_const hδM 0).toDefinable.not hC
  have hTc := isCountableIn_of_subset hT hC ZFSet.sep_subset hCc
  let D := dom r ∪ T
  have hD := TransitiveModel.union_mem (dom_mem hrs.1) hT
  have hDc := isCountableIn_union (dom_mem hrs.1) hT hrs.2.2.2.1 hTc
  have hDβ : D ⊆ β := by
    intro ξ hξ
    rcases ZFSet.mem_union.mp hξ with h | h
    · exact H.sub (hrs.2.2.1 h)
    obtain ⟨σ, hσ⟩ := mem_dom.mp (ZFSet.mem_sep.mp h).1
    obtain ⟨y, hy, hξy⟩ := ZFSet.mem_sUnion.mp hσ
    exact ((mem_csIterP S hβ).mp (hR hy)).2.2.1 (mem_dom.mpr ⟨σ, hξy⟩)
  let R (ξ τ) := ZFSet.pair ξ τ ∈ r ∨ (ξ ∉ δ ∧ Mixed M A f ξ τ)
  have hDef : Definable2 M.carrier R :=
    (Delta0Pred.pair_mem_const ht hn hrs.1 0 1).toDefinable.or
      ((Delta0Pred.mem_const hδM 0).toDefinable.not.and (definable_mixed M H.hA H.hf))
  have hex (ξ) (hξ : ξ ∈ D) : ∃ τ ∈ M.carrier, R ξ τ := by
    have hξκ := csIter_subset_kappa S hβ (hDβ hξ)
    rcases ZFSet.mem_union.mp hξ with h | h
    · obtain ⟨τ, hτ⟩ := mem_dom.mp h
      exact ⟨τ, ht (ran_mem hrs.1) (mem_ran.mpr ⟨_, hτ⟩), Or.inl hτ⟩
    have hne := (ZFSet.mem_sep.mp h).2
    obtain ⟨τ, hτ, hm⟩ := exists_mixed M hδ hβ H.hA H.ha H.hf H.hfun hξκ hne
    exact ⟨τ, hτ, Or.inr ⟨hne, hm⟩⟩
  obtain ⟨Y, hY, hYall⟩ := TransitiveModel.collection_of_definable hDef hD hex
  obtain ⟨q, hqM, hqF, hall⟩ := Singular.select_rel hD hY hDef hYall
  have hq := isFunction_of_isFunc hqF
  have hd : dom q = D := dom_eq_of_isFunc hqF
  refine ⟨q, hqM, hq, hd.symm ▸ hDβ, hd.symm ▸ hDc, ?_, ?_, ?_⟩
  · ext z
    rw [mem_restrict]
    constructor
    · rintro ⟨hz, ξ, hξδ, τ, rfl⟩
      exact (hall ξ τ hz).resolve_right (fun h => h.1 hξδ)
    · intro hz
      obtain ⟨ξ, τ, rfl⟩ := hrs.2.1.1 z hz
      have hξr := mem_dom.mpr ⟨_, hz⟩
      have hξδ := hrs.2.2.1 hξr
      have hξq : ξ ∈ dom q := by rw [hd]; exact ZFSet.mem_union.mpr (Or.inl hξr)
      have hpr := pair_apply_mem hq hξq
      have hpr' := (hall ξ _ hpr).resolve_right (fun h => h.1 hξδ)
      exact ⟨(hrs.2.1.2 _ _ _ hpr' hz) ▸ hpr, ξ, hξδ, τ, rfl⟩
  · intro a ha ξ hξ hne
    have hpa := pair_apply_mem (isFunction_of_isFunc H.hfun)
      ((dom_eq_of_isFunc H.hfun).symm ▸ ha)
    obtain ⟨σ, hσ⟩ := mem_dom.mp hξ
    rw [hd]
    exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨mem_dom.mpr
      ⟨σ, ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, hpa⟩, hσ⟩⟩, hne⟩))
  · intro ξ hξ hne
    rcases hall ξ _ (pair_apply_mem hq hξ) with h | h
    · exact (hne (hrs.2.2.1 (mem_dom.mpr ⟨_, h⟩))).elim
    exact h.2

end TopologyByExample.Forcing.LaverIterMix
