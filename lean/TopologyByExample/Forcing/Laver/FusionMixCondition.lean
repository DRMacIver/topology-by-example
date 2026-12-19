/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.FusionMixBranch

/-!
# The mixed function is an iteration condition

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverIterMix

variable {M : CTM.{u}} {δ β p r A f q : ZFSet.{u}}
  {hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  (H : Data M hδ hβ p r A f)
  (Q : Selected M δ β r A f q)

include H Q

/-- A generic containing a prefix of the mixed function also contains the corresponding
prefix of a continuation on one of the antichain branches. -/
theorem Data.branch_in_generic {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier) (hne : ξ ∉ δ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hξ)) G)
    (hqG : restrict q ξ ∈ G) :
    ∃ a ∈ A, a ∈ G ∧ restrict (apply f a) ξ ∈ G := by
  let S := laverIterSpec M
  let P := csIterPoset M S hδ
  have hδξ := ordinal_subset S hδ hξ hne
  have hξ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hξ
  have hrG : r ∈ G := by
    have h := csIter_le_restrict_self S hδ hξ' hδξ (hG.subset hqG)
    rw [restrict_restrict_of_subset hδξ, Q.res] at h
    exact hG.upward hqG h.mem_right h
  have hK := csIter_generic_restrict S hδ hξ' hδξ hG
  let E := ZFSet.sep (fun w => ∃ a ∈ A, P.Le w a) P.P
  have hEM : E ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex_const M.model.trans H.hA (P.delta0_le 1 0)).toDefinable.of_iff
      fun _ _ => Iff.rfl) P.P_mem
  have hed : P.IsDenseBelow r E := fun u _ hu => by
    obtain ⟨a, ha, w, hw, hwu, hwa⟩ := H.hd u hu
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, a, ha, hwa⟩, hwu⟩
  obtain ⟨w, hwK, hwE, _⟩ := hK.meets_denseBelow ⟨H.hr.mem_left, hrG⟩ hEM hed
  obtain ⟨_, a, ha, hwa⟩ := ZFSet.mem_sep.mp hwE
  have haG : a ∈ G := (hK.upward hwK (H.ha.1 ha) hwa).2
  obtain ⟨v, hvG, hvq, hva⟩ := hG.directed hqG haG
  have hle := H.below_branch Q hξ' ha hvq hva
  exact ⟨a, ha, haG, hG.upward hvG hle.mem_right hle⟩

private theorem Data.entry {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier)
    (hξq : ξ ∈ dom q)
    (hresP : restrict q ξ ∈
      (csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hξ)).P) :
    let P := csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hξ)
    let B := csIterStageQ M (laverIterSpec M) hξ
    apply q ξ ∈ B.B ∧ ForcesMem P (restrict q ξ) (apply q ξ) B.qP := by
  let S := laverIterSpec M
  let P := csIterPoset M S (ZFSet.mem_insert_of_mem _ hξ)
  let B := csIterStageQ M S hξ
  by_cases hd : ξ ∈ δ
  · have hξr : ξ ∈ dom r := by
      rw [← Q.res, dom_restrict]
      exact ZFSet.mem_inter.mpr ⟨hξq, hd⟩
    have h := ((mem_csIterP S hδ).mp H.hr.mem_left).2.2.2.2 ξ hd hξr
    rw [← Q.res, apply_restrict Q.func hξq hd,
      restrict_restrict_of_subset ((csIter_isOrdinal S hδ).isTransitive _ hd)] at h
    exact h
  have hBq := ((mixed_iff M hξ H.hA).mp (Q.mixed ξ hξq hd)).1
  refine ⟨hBq, (forcesMem_iff_forall_generic M P hresP (M.model.trans B.B_mem hBq)
    B.Q_P_mem (B.B_names _ hBq) B.Q_P_name).mpr fun G hG hqG => ?_⟩
  obtain ⟨a, ha, haG, hfaG⟩ := H.branch_in_generic Q hξ hd hG hqG
  have heq := H.agrees Q hξ hξq hd hG ha haG
  by_cases h : ξ ∈ dom (apply f a)
  · have hs := (mem_csIterP S hβ).mp (H.hle a ha).mem_left
    obtain ⟨hBf, hF⟩ := hs.2.2.2.2 ξ (hs.2.2.1 h) h
    rw [heq.1 h]
    exact (truth_mem hG (M.model.trans B.B_mem hBf) B.Q_P_mem
      (B.B_names _ hBf) B.Q_P_name).mpr ⟨_, hfaG, hF⟩
  · rw [heq.2 h, ← B.eval_P hG, ← (laverIterStageQ_eval M hξ hG).2.2]
    exact (B.eval hG).one_mem_P

/-- The internal mixture satisfies all stage requirements. -/
theorem Data.valid : q ∈ (csIterPoset M (laverIterSpec M) hβ).P := by
  let S := laverIterSpec M
  have hpref (γ : ZFSet.{u}) (hγ : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
      restrict q γ ∈ (csIterPoset M S hγ).P := by
    induction γ using ZFSet.inductionOn with
    | h γ ih =>
      have hM := restrict_mem Q.mem (csIter_mem_M S hγ)
      have hsub : dom (restrict q γ) ⊆ dom q := by
        rw [dom_restrict]
        exact fun _ h => (ZFSet.mem_inter.mp h).1
      have hγsub : dom (restrict q γ) ⊆ γ := by
        rw [dom_restrict]
        exact fun _ h => (ZFSet.mem_inter.mp h).2
      refine (mem_csIterP S hγ).mpr ⟨hM, isFunction_restrict Q.func, hγsub,
        isCountableIn_of_subset (dom_mem hM) (dom_mem Q.mem) hsub Q.cnt, fun ξ hξγ hx => ?_⟩
      have hξ := csIter_subset_kappa S hγ hξγ
      rw [apply_restrict Q.func (hsub hx) hξγ,
        restrict_restrict_of_subset ((csIter_isOrdinal S hγ).isTransitive _ hξγ)]
      exact H.entry Q hξ (hsub hx) (ih ξ hξγ (ZFSet.mem_insert_of_mem _ hξ))
  simpa only [restrict_self Q.func Q.sub] using hpref β hβ

end TopologyByExample.Forcing.LaverIterMix
