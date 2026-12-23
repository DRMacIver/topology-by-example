/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PaddedMartin.Order
public import TopologyByExample.Forcing.PaddedMartin.Power
import TopologyByExample.Forcing.LongMixedTower.WideParam
import TopologyByExample.Forcing.Layer024
import TopologyByExample.Forcing.CoherentTree.ProductChain
import TopologyByExample.Forcing.Sacks.Luzin
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Iterating small ccc orders and Hechler forcing

Each intermediate extension has at most ℵ₃ reals. We may therefore take the
domain of every iterand, including Hechler forcing, to be the ground ω₃.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PaddedMartin

open TransitiveModel Frame HechlerSouslin CoherentTree

variable {M : CTM.{u}} {I : Frame M.carrier} {book raw : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}

/-- At each stage the proposal is tested in that extension. -/
def Book (I : Frame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc I.L I.names book) (raw : ZFSet.{u}) : Prop :=
  ∀ α, ∀ hα : α ∈ I.L, HasCCC M.carrier (I.before hb hbf hα) ∧
    ∀ K, ∀ hK : IsGeneric (I.before hb hbf hα) K, Uses (M.extend _ hK).carrier
      (aleph1In M.carrier) I.W (I.eval (apply book α) (genericSet (I.before hb hbf hα) K))
        (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K))

private theorem sub_width (hw : I.W = aleph3In M.carrier) : aleph1In M.carrier ⊆ I.W := by
  rw [hw]
  exact (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In).trans
    (isOrdinal_aleph3In.isTransitive _
      (mem_cardSuccIn_of_isOrdinal aleph2In_mem isOrdinal_aleph2In))

private theorem stage (hw : I.W = aleph3In M.carrier) {α : ZFSet.{u}} (hα : α ∈ I.L)
    (hc : HasCCC M.carrier (I.before hb hbf hα))
    (h : ∀ K, ∀ hK : IsGeneric (I.before hb hbf hα) K, Uses (M.extend _ hK).carrier
      (aleph1In M.carrier) I.W (I.eval (apply book α) (genericSet (I.before hb hbf hα) K))
        (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K))) :
    I.StageCCC hb hbf (pointPoset M.carrier) hα := by
  refine I.stageCCC_of_prod hb hbf _ hα fun hg K hK ↦ ?_
  have hm := h K hK
  have h1 := ccc_aleph1In_eq M _ hc hK
  rw [← h1] at hm
  have hQ := hm.ccc (Q := I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hα)
    (apply_mem_codomain hbf hα) hg hK) (h1 ▸ sub_width hw)
  refine prod_hasCCC_comm (b3_prod_hasCCC_of_sigmaCentred _ _ ⟨{{∅}}, singleton_mem (singleton_mem
    (empty_mem _)), isCountableIn_singleton (singleton_mem (empty_mem _)), fun C hC ↦ ?_,
      fun p hp ↦ ⟨{∅}, ZFSet.mem_singleton.mpr rfl, hp⟩⟩ hQ)
  rw [ZFSet.mem_singleton.mp hC]
  refine ⟨subset_rfl, fun F _ hF _ ↦ ⟨∅, ZFSet.mem_singleton.mpr rfl, fun p hp ↦ ?_⟩⟩
  rw [ZFSet.mem_singleton.mp (hF hp)]
  exact ForcingPoset.le_refl _ _ (ZFSet.mem_singleton.mpr rfl)

/-- Realize the mixed stage rule over an arbitrary listing of names. -/
theorem exists_book (hw : I.W = aleph3In M.carrier)
    (hi : HasInjectionIn M.carrier I.L (aleph3In M.carrier))
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier)) (aleph3In M.carrier))
    (hr : raw ∈ M.carrier) (hrf : ZFSet.IsFunc I.L I.names raw) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      Book I hb hbf raw := by
  obtain ⟨Φ, hΦ, he⟩ := exists_formula.{u}
  refine (I.exists_param_book hΦ (pair_mem Hechler.FS_mem aleph1In_mem) hr hrf
    (fun book hb hbf α hα hc h ↦ stage (raw := raw) hw hα hc
      (fun K hK ↦ (he _ _ _ _ _).mp (h K hK)))
    (fun book hb hbf α hα hc K hK ↦ ?_)).imp fun book ↦ Exists.imp fun hb ↦ Exists.imp
      fun hbf h α hα ↦ ⟨(h α hα).1, fun K hK ↦ (he _ _ _ _ _).mp ((h α hα).2 K hK)⟩
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  let S := I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)
  have hS : S ∈ (M.extend _ hK).carrier := I.eval_mem_ext hs (apply_mem_codomain hrf hα)
    (genericSet_mem_genericExtension _ hK.toIsFilter)
  by_cases h : Tall.Accept (M.extend _ hK).carrier (aleph1In M.carrier) (aleph1In M.carrier) S
  · exact ⟨_, pad_mem (hs aleph1In_mem) hS (hs I.W_mem), ZFSet.sep_subset,
      (he _ _ _ _ _).mpr (.inl ⟨h, rfl⟩)⟩
  have hw' : HasInjectionIn M.carrier I.W (aleph3In M.carrier) := hw ▸ hasInjectionIn_refl I.W_mem
  have hr := PaddedMartin.stage_power (I := I) (hb := hb) (hbf := hbf) hw' hi hp
    (ZFSet.mem_insert_of_mem _ hα) hc hK
  rw [← hw] at hr
  have hω : ZFSet.omega ⊆ I.W := omega_subset_aleph1In.trans (sub_width hw)
  have hWW := hasInjectionIn_card_prod_self I.W_mem (show IsCardinalIn M.carrier I.W from
    hw ▸ isCardinalIn_aleph3In) hω
  obtain ⟨R, hR, hRs, hcopy⟩ := Hechler.exists_isCopy_of_power (hs I.W_mem) hω
    (hWW.in_larger_model hs) hr
  exact ⟨R, hR, hRs, (he _ _ _ _ _).mpr (.inr ⟨h, hcopy⟩)⟩

/-- The full iteration is ccc. -/
theorem Book.ccc (h : Book I hb hbf raw) (hw : I.W = aleph3In M.carrier) :
    HasCCC M.carrier (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) :=
  I.ccc hb hbf _ _ fun β hβ _ ↦ stage hw hβ (h β hβ).1 (h β hβ).2

/-- The order named at each stage is a preorder. -/
theorem Book.good (h : Book I hb hbf raw) {α : ZFSet.{u}} (hα : α ∈ I.L) :
    I.Good α (I.le book α) (apply book α) := by
  refine (I.iter_isPreorder_iff hb hbf (ZFSet.mem_insert_of_mem _ hα)
    (apply_mem_codomain hbf hα)).mpr fun K hK ↦ ?_
  let R := I.eval (apply book α) (genericSet (I.before hb hbf hα) K)
  have hits {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ R) := I.mem_eval.mp h
  obtain ⟨hre, ht, htr⟩ := ((h α hα).2 K hK).preorder
    (omega_subset_aleph1In ZFSet.omega_zero) I.zero
  exact ⟨hre, ht, fun x y z a b ↦ htr x (hits a).1 y (hits a).2.1 z (hits b).2.1 a b⟩

/-- An empty proposal gives Hechler forcing. -/
theorem Book.hechler (h : Book I hb hbf raw) {β : ZFSet.{u}} (hβ : β ∈ I.L)
    (h0 : apply raw β = ZFSet.prod (ZFSet.prod I.W I.W) {∅}) :
    I.IsHechlerStage hb hbf hβ := by
  refine ⟨h.good hβ, fun K hK ↦ ?_⟩
  rcases (h β hβ).2 K hK with ⟨ha, -⟩ | ⟨-, hc⟩
  · have hz : ∅ ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
    obtain ⟨hz, x, hx, -⟩ := ZFSet.mem_sep.mp (ha.1 _ hz)
    have hf := ((mem_funsIn (prod_mem I.W_mem I.W_mem)
      (cntSubsetsIn_mem (I.conds_mem I.L_mem))).mp I.empty_nice).2
    rw [h0, apply_eq_of_mem (isFunction_of_isFunc hf)
      (ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩)] at hx
    exact (ZFSet.notMem_empty _ hx).elim
  exact hc

assert_standard_axioms exists_book
assert_standard_axioms Book.hechler

end TopologyByExample.Forcing.PaddedMartin
