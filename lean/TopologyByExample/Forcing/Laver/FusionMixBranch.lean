/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.FusionMixFunction

/-!
# Agreement of the mixture on an antichain branch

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

/-- On a chosen branch the mixed name agrees with the corresponding tree, with the
top tree as the default value off that branch's support. -/
theorem Data.agrees {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier)
    (hξq : ξ ∈ dom q) (hne : ξ ∉ δ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hξ)) G)
    {a : ZFSet.{u}} (ha : a ∈ A) (haG : a ∈ G) :
    (ξ ∈ dom (apply f a) → val G (apply q ξ) = val G (apply (apply f a) ξ)) ∧
    (ξ ∉ dom (apply f a) → val G (apply q ξ) = finSeqs ZFSet.omega) := by
  let S := laverIterSpec M
  let P := csIterPoset M S (ZFSet.mem_insert_of_mem _ hξ)
  let B := csIterStageQ M S hξ
  obtain ⟨hqB, heq⟩ := (mixed_iff M hξ H.hA).mp (Q.mixed ξ hξq hne)
  have hval (σ) (hσ : σ ∈ B.B) (he : Entry (apply f a) ξ σ) :
      val G (apply q ξ) = val G σ := by
    have hpa := pair_apply_mem (isFunction_of_isFunc H.hfun)
      ((dom_eq_of_isFunc H.hfun).symm ▸ ha)
    exact (truth_eq hG (M.model.trans B.B_mem hqB) (M.model.trans B.B_mem hσ)
      (B.B_names _ hqB) (B.B_names _ hσ)).mpr ⟨a, haG, heq a ha σ hσ
        ⟨_, mem_ran.mpr ⟨_, hpa⟩, hpa, he⟩⟩
  constructor
  · intro h
    have hs := (mem_csIterP S hβ).mp (H.hle a ha).mem_left
    exact hval _ (hs.2.2.2.2 ξ (hs.2.2.1 h) h).1 (Or.inl (pair_apply_mem hs.2.1 h))
  · intro h
    have htop : check ∅ (finSeqs ZFSet.omega) ∈ B.B := by
      unfold B
      rw [csIterStageQ_B]
      exact check_finSeqs_mem_laverNiceB P rfl
    exact (hval _ htop (Or.inr ⟨h, rfl⟩)).trans (val_check (show (∅ : ZFSet.{u}) ∈ G
      from hG.one_mem) _)

/-- At any intermediate length, every extension of both the mixture and a branch
condition extends the corresponding restriction of that branch's continuation. -/
theorem Data.below_branch {γ a v : ZFSet.{u}}
    (hγ : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (ha : a ∈ A) (hv : (csIterPoset M (laverIterSpec M) hγ).Le v (restrict q γ))
    (hva : (csIterPoset M (laverIterSpec M) hγ).Le v a) :
    (csIterPoset M (laverIterSpec M) hγ).Le v (restrict (apply f a) γ) := by
  let S := laverIterSpec M
  have hs := (mem_csIterP S hβ).mp (H.hle a ha).mem_left
  have hres := H.hres a ha
  have hsa := (csIterPoset_le_iff S hγ).mp hva
  have hsq := (csIterPoset_le_iff S hγ).mp hv
  have hvS := (mem_csIterP S hγ).mp hv.mem_left
  have hpr := csIterP_restrict_mem S (csIter_isOrdinal S hγ) (csIter_mem_M S hγ)
    (csIter_mem_M S hβ) (H.hle a ha).mem_left
  have hinit (ξ) (hξ : ξ ∈ dom (apply f a)) (hd : ξ ∈ δ) : ξ ∈ dom a := by
    rw [← hres, dom_restrict]
    exact ZFSet.mem_inter.mpr ⟨hξ, hd⟩
  have hdom : dom (restrict (apply f a) γ) ⊆ dom v := by
    intro ξ hx
    rw [dom_restrict] at hx
    obtain ⟨hf, hg⟩ := ZFSet.mem_inter.mp hx
    by_cases hd : ξ ∈ δ
    · exact hsa.2.2.1 (hinit ξ hf hd)
    exact hsq.2.2.1 (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨Q.tail a ha ξ hf hd, hg⟩)
  refine (csIterPoset_le_iff S hγ).mpr ⟨hv.mem_left, hpr, hdom, fun ξ hξγ hx => ?_⟩
  have hξv := hdom hx
  rw [dom_restrict] at hx
  have hξf := (ZFSet.mem_inter.mp hx).1
  rw [apply_restrict hs.2.1 hξf hξγ]
  by_cases hd : ξ ∈ δ
  · have h := hsa.2.2.2 ξ hξγ (hinit ξ hξf hd)
    rw [← hres, apply_restrict hs.2.1 hξf hd] at h
    exact h
  have hξq := Q.tail a ha ξ hξf hd
  have hξ := csIter_subset_kappa S hγ hξγ
  have hξ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hξ
  let P := csIterPoset M S hξ'
  let B := csIterStageQ M S hξ
  have hBq := ((mixed_iff M hξ H.hA).mp (Q.mixed ξ hξq hd)).1
  have hBv := (hvS.2.2.2.2 ξ hξγ hξv).1
  have hBf := (hs.2.2.2.2 ξ (hs.2.2.1 hξf) hξf).1
  have hvP := csIter_le_restrict S hξ' hγ hva
  have har := (mem_csIterP S hδ).mp (H.ha.1 ha)
  have hδξ := ordinal_subset S hδ hξ hd
  rw [restrict_self har.2.1 (fun _ h => hδξ (har.2.2.1 h))] at hvP
  have hqle := hsq.2.2.2 ξ hξγ
    (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hξq, hξγ⟩)
  rw [apply_restrict Q.func hξq hξγ] at hqle
  have hOp (σ) (hσ : σ ∈ B.B) := forcesMem_iff_forall_generic M P hvP.mem_left
    (opairName_mem P.one_mem (M.model.trans B.B_mem hBv) (M.model.trans B.B_mem hσ)) B.Q_le_mem
    (isName_opairName P.one_mem_P (B.B_names _ hBv) (B.B_names _ hσ)) B.Q_le_name
  refine (hOp _ hBf).mpr fun G hG hvG => ?_
  have haG := hG.upward hvG hvP.mem_right hvP
  have heq := (H.agrees Q hξ hξq hd hG ha haG).1 hξf
  have h := (hOp _ hBq).mp hqle G hG hvG
  rw [val_opairName hG.one_mem, heq] at h
  rw [val_opairName hG.one_mem]
  exact h

end TopologyByExample.Forcing.LaverIterMix
