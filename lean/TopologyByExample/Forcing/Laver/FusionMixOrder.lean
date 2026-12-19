/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.FusionMixCondition

/-!
# The order and protected coordinates of the mixture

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

/-- The mixture includes every coordinate of the original condition. -/
theorem Data.dom_subset : dom p ⊆ dom q := by
  intro ξ hξp
  by_cases hd : ξ ∈ δ
  · have h := ((csIterPoset_le_iff (laverIterSpec M) hδ).mp H.hr).2.2.1
      (show ξ ∈ dom (restrict p δ) by
        rw [dom_restrict]
        exact ZFSet.mem_inter.mpr ⟨hξp, hd⟩)
    rw [← Q.res, dom_restrict] at h
    exact (ZFSet.mem_inter.mp h).1
  obtain ⟨a, ha, _⟩ := H.hd r (ForcingPoset.Le.refl H.hr.mem_left)
  exact Q.tail a ha ξ
    (((csIterPoset_le_iff (laverIterSpec M) hβ).mp (H.hle a ha)).2.2.1 hξp) hd

/-- Every continuation strengthens the same base, hence so does the mixture. -/
theorem Data.le : (csIterPoset M (laverIterSpec M) hβ).Le q p := by
  let S := laverIterSpec M
  have hpS := (mem_csIterP S hβ).mp H.hp
  have hqP := H.valid Q
  have hqS := (mem_csIterP S hβ).mp hqP
  refine (csIterPoset_le_iff S hβ).mpr
    ⟨hqP, H.hp, H.dom_subset Q, fun ξ hξβ hξp => ?_⟩
  by_cases hd : ξ ∈ δ
  · have h := ((csIterPoset_le_iff S hδ).mp H.hr).2.2.2 ξ hd
      (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hξp, hd⟩)
    rw [← Q.res, apply_restrict Q.func (H.dom_subset Q hξp) hd, apply_restrict hpS.2.1 hξp hd,
      restrict_restrict_of_subset ((csIter_isOrdinal S hδ).isTransitive _ hd)] at h
    exact h
  have hξ := csIter_subset_kappa S hβ hξβ
  have hξ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hξ
  let P := csIterPoset M S hξ'
  let B := csIterStageQ M S hξ
  have hξq := H.dom_subset Q hξp
  have hBq := (hqS.2.2.2.2 ξ hξβ hξq).1
  have hBp := (hpS.2.2.2.2 ξ hξβ hξp).1
  have hresP : restrict q ξ ∈ P.P := csIterP_restrict_mem S (S.κ_ord.mem hξ)
    (csIter_mem_M S hξ') (csIter_mem_M S hβ) hqP
  refine (forcesMem_iff_forall_generic M P hresP (opairName_mem P.one_mem
    (M.model.trans B.B_mem hBq) (M.model.trans B.B_mem hBp)) B.Q_le_mem
    (isName_opairName P.one_mem_P (B.B_names _ hBq) (B.B_names _ hBp)) B.Q_le_name).mpr
      fun G hG hqG => ?_
  obtain ⟨a, ha, haG, hfaG⟩ := H.branch_in_generic Q hξ hd hG hqG
  have hle := (csIterPoset_le_iff S hβ).mp (H.hle a ha)
  have hξf := hle.2.2.1 hξp
  have hBf := (((mem_csIterP S hβ).mp hle.1).2.2.2.2 ξ hξβ hξf).1
  have h := (truth_mem hG (opairName_mem P.one_mem (M.model.trans B.B_mem hBf)
    (M.model.trans B.B_mem hBp)) B.Q_le_mem (isName_opairName P.one_mem_P
      (B.B_names _ hBf) (B.B_names _ hBp)) B.Q_le_name).mpr
        ⟨_, hfaG, hle.2.2.2 ξ hξβ hξp⟩
  rw [val_opairName hG.one_mem] at h
  rw [val_opairName hG.one_mem, (H.agrees Q hξ hξq hd hG ha haG).1 hξf]
  exact h

/-- Protected Laver levels survive mixing on every active tail coordinate. -/
theorem Data.keep {ξ n : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier)
    (hξp : ξ ∈ dom p) (hd : ξ ∉ δ)
    (hk : ∀ a ∈ A, LaverIterKeep M hξ n (apply f a) p) : LaverIterKeep M hξ n q p := by
  intro G hG hqG
  obtain ⟨a, ha, haG, hfaG⟩ := H.branch_in_generic Q hξ hd hG hqG
  have hξf := ((csIterPoset_le_iff (laverIterSpec M) hβ).mp (H.hle a ha)).2.2.1 hξp
  rw [(H.agrees Q hξ (H.dom_subset Q hξp) hd hG ha haG).1 hξf]
  exact hk a ha G hG hfaG

/-- Every extension below the mixture is compatible with a selected continuation. -/
theorem Data.compat {v : ZFSet.{u}} (hv : (csIterPoset M (laverIterSpec M) hβ).Le v q) :
    ∃ a ∈ A, (csIterPoset M (laverIterSpec M) hβ).Compat v (apply f a) := by
  let S := laverIterSpec M
  have hr := csIter_le_restrict S hδ hβ hv
  rw [Q.res] at hr
  obtain ⟨a, ha, w, hw, hwv, hwa⟩ := H.hd _ hr
  obtain ⟨hu, _, huv, huw⟩ := csIterConcat_props S hδ hβ H.sub hw hv.mem_left hwv
  have hua := huw.trans ((csIter_le_iff_of_mem S hδ hβ H.sub hw (H.ha.1 ha)).mpr hwa)
  have huq := huv.trans hv
  have hub := H.below_branch Q hβ ha
    (by rw [restrict_self Q.func Q.sub]; exact huq) hua
  have hs := (mem_csIterP S hβ).mp (H.hle a ha).mem_left
  rw [restrict_self hs.2.1 hs.2.2.1] at hub
  exact ⟨a, ha, _, hu, huv, hub⟩

end TopologyByExample.Forcing.LaverIterMix
