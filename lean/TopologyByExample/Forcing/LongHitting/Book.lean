/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tall.Filters
import all TopologyByExample.Forcing.LongMixedTower.WideMixed
import TopologyByExample.Forcing.LongMixedTower.WideParam

/-!
# Avoiding forcings up to ω₃

With `2^ℵ₁ = ℵ₂` and `2^ℵ₂ = ℵ₃`, iterate the posets for avoiding rows along a list of
relation names of length `ω₃`. Every proper initial segment has size at most `ℵ₂`, so its
continuum is small enough to use `ω₂` for the labels. The orders are σ-centred, and no
other orders are admitted.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.LongHitting

open Forcing Forcing.TransitiveModel

open Tall

/-- The labels and length of the iteration. -/
abbrev frame (M : CTM.{u}) := Tall.frame M.carrier

variable {M : CTM.{u}}

/-- The cofinality of the length exceeds the number of labels. -/
theorem long : Long (frame M) :=
  ⟨Tall.limit, isCardinalIn_aleph2In, omega_subset_alephNatIn 2, Tall.bound⟩

/-- Each proper initial segment has size at most `ℵ₂`. -/
theorem conds_le {α : ZFSet.{u}} (hα : α ∈ (frame M).L) :
    HasInjectionIn M.carrier ((frame M).conds α) (aleph2In M.carrier) :=
  hasInjectionIn_finPartialFunsIn (trans (frame M).L_mem hα) aleph2In_mem aleph2In_mem
    isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
    (hasInjectionIn_of_mem_cardSuccIn aleph2In_mem hα) (hasInjectionIn_refl aleph2In_mem)

/-- Over every generic initial segment we use a copy of the indicated avoiding order. -/
def CopyAt {book : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (frame M).L (frame M).names book) (raw B : ZFSet.{u})
    {α : ZFSet.{u}} (hα : α ∈ (frame M).L) : Prop :=
  ∀ K, ∀ hK : IsGeneric ((frame M).before hb hbf hα) K,
    let N := (M.extend _ hK).carrier
    let g := genericSet ((frame M).before hb hbf hα) K
    let S := (frame M).eval (apply raw α) g
    ∃ e ∈ N, Avoid.IsCopy (Avoid.small N (proposalRows B S) S) ((frame M).eval
      (apply book α) g) (frame M).W e

private theorem centred {book raw B : ZFSet.{u}} {hb : book ∈ M.carrier}
    {hbf : ZFSet.IsFunc (frame M).L (frame M).names book}
    (hrf : ZFSet.IsFunc (frame M).L (frame M).names raw) (hB : B ∈ M.carrier)
    (T : ForcingPoset M.carrier) {α : ZFSet.{u}} (hα : α ∈ (frame M).L)
    (h : CopyAt hb hbf raw B hα) : (frame M).StageCCC hb hbf T hα := by
  refine (frame M).stageCCC_of_sigmaCentred hb hbf T hα fun _ K hK ↦ ?_
  obtain ⟨e, he, hc⟩ := h K hK
  have hS := (frame M).eval_apply_mem hb hbf hrf hα hK
  exact hc.isSigmaCentredIn (proposalRows_mem (subset_genericExtension _ hK.one_mem hB) hS)
    hS rfl rfl he

/-- A list of proposals, the corresponding iteration and its initial chain conditions. -/
structure Schedule (M : CTM.{u}) (B : ZFSet.{u}) where
  rows : B ∈ M.carrier
  /-- Names proposed cofinally often as input to the avoiding order. -/
  raw : ZFSet.{u}
  listed : ZFSet.IsFunc (frame M).L (frame M).names raw
  hit : ∀ F ∈ (frame M).names, ∀ β ∈ (frame M).L, ∃ α ∈ (frame M).L, β ∈ α ∧ apply raw α = F
  /-- The list of names for the iterands built from the proposals. -/
  book : ZFSet.{u}
  mem : book ∈ M.carrier
  func : ZFSet.IsFunc (frame M).L (frame M).names book
  before : ∀ α, ∀ hα : α ∈ (frame M).L, HasCCC M.carrier ((frame M).before mem func hα)
  copy : ∀ α, ∀ hα : α ∈ (frame M).L, CopyAt mem func raw B hα

/-- Existence uses the two power set bounds in the ground model. -/
theorem schedule {B : ZFSet.{u}} (hB : B ∈ M.carrier)
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier))
    (hp' : HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier))
      (aleph3In M.carrier)) : Nonempty (Schedule M B) := by
  let I := frame M
  obtain ⟨raw, hr, hrf, hit⟩ := listing_of_card I isCardinalIn_aleph3In (omega_subset_alephNatIn 3)
    (names_le_of_power hp')
  have hWW : HasInjectionIn M.carrier (ZFSet.prod I.W I.W) I.W :=
    hasInjectionIn_card_prod_self aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  obtain ⟨Φ, hΦ, hs⟩ := exists_rows_property.{u}
  refine (I.exists_param_book hΦ (pair_mem Hechler.FS_mem hB) hr hrf
    (fun book hb hbf α hα _ h ↦ centred hrf hB _ hα fun K hK ↦
      (hs (M.extend _ hK).carrier _ _ _ _ (subset_genericExtension _ hK.one_mem hB)
        (I.eval_apply_mem hb hbf hrf hα hK)).mp (h K hK))
    fun book hb hbf α hα hc K hK ↦ ?_).elim fun book ⟨hb, hbf, h⟩ ↦
      ⟨⟨hB, raw, hrf, hit, book, hb, hbf, fun α hα ↦ (h α hα).1, fun α hα K hK ↦ ?_⟩⟩
  · have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hS := I.eval_apply_mem hb hbf hrf hα hK
    have h2 := ccc_aleph2In_eq M _ hc hK
    have hc2 := (ccc_aleph2_poset_pow1To2_of_pow1To2 M _ hc (conds_le hα) hp hK).1
    rw [h2] at hc2
    have hWW' : HasInjectionIn (M.extend _ hK).carrier (ZFSet.prod I.W I.W) I.W :=
      let ⟨f, hf, h⟩ := hWW; ⟨f, hsub hf, h⟩
    obtain ⟨R, hR, hRs, e⟩ := Avoid.exists_isCopy_of_power (hsub I.W_mem)
      (omega_subset_alephNatIn 2) hWW' hc2 (proposalRows_mem (hsub hB) hS) hS
    exact ⟨R, hR, hRs, (hs (M.extend _ hK).carrier _ _ _ _ (hsub hB) hS).mpr e⟩
  · exact (hs (M.extend _ hK).carrier _ _ _ _ (subset_genericExtension _ hK.one_mem hB)
      (I.eval_apply_mem hb hbf hrf hα hK)).mp ((h α hα).2 K hK)

namespace Schedule

variable {B : ZFSet.{u}} (s : Schedule M B)

/-- The complete iteration. -/
abbrev poset := (frame M).poset s.book s.mem s.func (frame M).L (ZFSet.mem_insert _ _)

/-- Every iterand preserves the chain condition of any old ccc order. -/
theorem stage (T : ForcingPoset M.carrier) {α : ZFSet.{u}} (hα : α ∈ (frame M).L) :
    (frame M).StageCCC s.mem s.func T hα :=
  centred s.listed s.rows T hα (s.copy α hα)

/-- The complete iteration is ccc. -/
theorem ccc : HasCCC M.carrier s.poset :=
  (frame M).ccc s.mem s.func _ _ fun _ hα _ ↦ s.stage _ hα

/-- The labels carry a preorder with greatest element zero at each stage. -/
theorem good {α : ZFSet.{u}} (hα : α ∈ (frame M).L) :
    (frame M).Good α ((frame M).le s.book α) (apply s.book α) := by
  let I := frame M
  refine ((frame M).iter_isPreorder_iff s.mem s.func (ZFSet.mem_insert_of_mem _ hα)
    (apply_mem_codomain s.func hα)).mpr fun K hK ↦ ?_
  obtain ⟨e, _, hc⟩ := s.copy α hα K hK
  refine ⟨fun _ ↦ hc.refl, fun _ ↦ hc.le_zero, fun ξ η ζ h h' ↦ ?_⟩
  obtain ⟨hξ, hη, -⟩ := I.mem_eval.mp h
  exact hc.trans hξ hη (I.mem_eval.mp h').2.1 h h'

/-- No proposal needs to be used as a preorder. -/
theorem policy : Policy (frame M) s.mem s.func s.raw (fun _ _ ↦ False) :=
  ⟨s.ccc, s.before, fun _ ↦ s.good, fun _ _ _ _ ↦ False.elim⟩

end Schedule

end TopologyByExample.LongHitting
