/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.MixCondition

/-!
# Mixing countably many distinct tails in a countable support iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace CSIterMix

variable {M : CTM.{u}} {κ δ β r A f q : ZFSet.{u}} {S : CSIterSpec M κ}
  {hδ : δ ∈ insert κ κ} {hβ : β ∈ insert κ κ}

open CSIter (ordinal_subset restrict_self)

/-- A refinement of the mixture extending a branch extends its continuation. -/
theorem Data.below_branch (H : Data S hδ hβ r A f) (Q : Selected S δ β r A f q)
    {v a : ZFSet.{u}} (hv : (csIterPoset M S hβ).Le v q)
    (ha : a ∈ A) (hva : (csIterPoset M S hδ).Le (restrict v δ) a) :
    (csIterPoset M S hβ).Le v (apply f a) := by
  have hfa := apply_mem_codomain H.hfun ha
  have hs := (mem_csIterP S hβ).mp hfa
  have hvS := (mem_csIterP S hβ).mp hv.mem_left
  have hinit := (csIterPoset_le_iff S hδ).mp (hva.trans (H.hres a ha))
  have hsq := (csIterPoset_le_iff S hβ).mp hv
  have hdom : dom (apply f a) ⊆ dom v := by
    intro ξ hx
    by_cases hd : ξ ∈ δ
    · have h := hinit.2.2.1 (show ξ ∈ dom (restrict (apply f a) δ) by
        rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hx, hd⟩)
      rw [dom_restrict] at h
      exact (ZFSet.mem_inter.mp h).1
    exact hsq.2.2.1 (Q.tail a ha ξ hx hd)
  refine (csIterPoset_le_iff S hβ).mpr ⟨hv.mem_left, hfa, hdom, ?_⟩
  intro ξ
  induction ξ using ZFSet.inductionOn with
  | h ξ ih =>
    intro hξβ hξf
    have hξv := hdom hξf
    by_cases hd : ξ ∈ δ
    · have h := hinit.2.2.2 ξ hd (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hξf, hd⟩)
      rw [apply_restrict hvS.2.1 hξv hd, apply_restrict hs.2.1 hξf hd,
        restrict_restrict_of_subset ((csIter_isOrdinal S hδ).isTransitive _ hd)] at h
      exact h
    have hξq := Q.tail a ha ξ hξf hd
    have hξ := csIter_subset_kappa S hβ hξβ
    have hξ' := ZFSet.mem_insert_of_mem κ hξ
    let P := csIterPoset M S hξ'
    let B := csIterStageQ M S hξ
    have hvP := (csIter_le_restrict S hξ' hβ hv).mem_left
    have hδξ := ordinal_subset S hδ hξ hd
    have hva' : P.Le (restrict v ξ) a := by
      have h := csIter_le_restrict_self S hδ hξ' hδξ hvP
      rw [restrict_restrict_of_subset hδξ] at h
      exact h.trans ((csIter_le_iff_of_mem S hδ hξ' hδξ hva.mem_left hva.mem_right).mpr hva)
    have hpref : P.Le (restrict v ξ) (restrict (apply f a) ξ) := by
      refine (csIterPoset_le_iff S hξ').mpr ⟨hvP,
        (csIter_le_restrict S hξ' hβ (ForcingPoset.Le.refl hfa)).mem_left, ?_, ?_⟩
      · rw [dom_restrict, dom_restrict]
        exact fun _ h => ZFSet.mem_inter.mpr ⟨hdom (ZFSet.mem_inter.mp h).1,
          (ZFSet.mem_inter.mp h).2⟩
      intro η hη h
      rw [dom_restrict] at h
      have hηf := (ZFSet.mem_inter.mp h).1
      rw [apply_restrict hvS.2.1 (hdom hηf) hη, apply_restrict hs.2.1 hηf hη,
        restrict_restrict_of_subset ((csIter_isOrdinal S hξ').isTransitive _ hη)]
      exact ih η hη (hs.2.2.1 hηf) hηf
    obtain ⟨hqB, hall⟩ := (mixed_iff S hξ).mp (Q.mixed ξ hξq hd)
    have hvB := (hvS.2.2.2.2 ξ hξβ hξv).1
    obtain ⟨hfB, hm⟩ := hs.2.2.2.2 ξ hξβ hξf
    have hpa := pair_apply_mem (isFunction_of_isFunc H.hfun)
      ((dom_eq_of_isFunc H.hfun).symm ▸ ha)
    have he := (hall _ hvP).2 a ha _ hfB
      ⟨_, mem_ran.mpr ⟨_, hpa⟩, hpa, pair_apply_mem hs.2.1 hξf⟩ hva' (hm.mono hpref)
    have hOp (σ) (hσ : σ ∈ B.B) := forcesMem_iff_forall_generic M P hvP
      (opairName_mem P.one_mem (M.model.trans B.B_mem hvB) (M.model.trans B.B_mem hσ))
      B.Q_le_mem (isName_opairName P.one_mem_P (B.B_names _ hvB) (B.B_names _ hσ)) B.Q_le_name
    refine (hOp _ hfB).mpr fun G hG hvG => ?_
    have e := (truth_eq hG (M.model.trans B.B_mem hqB) (M.model.trans B.B_mem hfB)
      (B.B_names _ hqB) (B.B_names _ hfB)).mpr ⟨_, hvG, he⟩
    have h := (hOp _ hqB).mp (hsq.2.2.2 ξ hξβ hξq) G hG hvG
    rw [val_opairName hG.one_mem, e] at h
    rw [val_opairName hG.one_mem]
    exact h

end CSIterMix

/-- Mix the tails of an internal family over a fixed prefix. The antichain
may be uncountable provided only countably many continuations occur. -/
theorem csIter_mix {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {δ β r A f : ZFSet.{u}} (hδ : δ ∈ insert κ κ) (hβ : β ∈ insert κ κ)
    (hδβ : δ ⊆ β) (hr : r ∈ (csIterPoset M spec hδ).P)
    (hA : A ∈ M.carrier) (ha : (csIterPoset M spec hδ).IsAntichain A)
    (hd : IsPredenseBelow (csIterPoset M spec hδ) A r)
    (hlow : ∀ a ∈ A, (csIterPoset M spec hδ).Le a r)
    (hf : f ∈ M.carrier) (hfun : ZFSet.IsFunc A (csIterPoset M spec hβ).P f)
    (hc : IsCountableIn M.carrier (ran f)) (hres : ∀ a ∈ A, restrict (apply f a) δ = r) :
    ∃ q ∈ (csIterPoset M spec hβ).P, restrict q δ = r ∧
      ∀ v, (csIterPoset M spec hβ).Le v q → ∀ a ∈ A,
        (csIterPoset M spec hδ).Le (restrict v δ) a →
          (csIterPoset M spec hβ).Le v (apply f a) := by
  have H : CSIterMix.Data spec hδ hβ r A f :=
    ⟨hδβ, hr, hA, hc, ha, hd, hf, hfun, fun a h => by rw [hres a h]; exact hlow a h⟩
  obtain ⟨q, Q⟩ := H.exists_selected
  exact ⟨q, H.valid Q, Q.res, fun _ hv _ ha => H.below_branch Q hv ha⟩

end TopologyByExample.Forcing
