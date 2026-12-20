/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.Limit

/-!
# Reading an iteration comparison over a variable prefix

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {γ : ZFSet.{u}} {K : Set ZFSet.{u}}

/-- The part of a coordinatewise order assertion above k. -/
def TailOrder (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ)
    (k v s : ZFSet.{u}) : Prop :=
  ∀ γ (hg : γ ∈ β), γ ∉ k → γ ∈ dom s →
    let hi := csIter_subset_kappa S hβ hg
    ∀ K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem _ hi)) K), restrict v γ ∈ K →
      γ ∈ dom v ∧ ((csIterStageQ M S hi).eval hK).Le (val K (apply v γ)) (val K (apply s γ))

theorem eval_le {v : ZFSet.{u}} (h : (P S hβ).Le v s) (hg : γ ∈ β)
    (hd : γ ∈ dom s) (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem _
      (csIter_subset_kappa S hβ hg))) K) (hv : restrict v γ ∈ K) :
    γ ∈ dom v ∧ ((csIterStageQ M S (csIter_subset_kappa S hβ hg)).eval hK).Le
      (val K (apply v γ)) (val K (apply s γ)) := by
  have hi := csIter_subset_kappa S hβ hg
  let T := P S (ZFSet.mem_insert_of_mem _ hi)
  let A := csIterStageQ M S hi
  obtain ⟨hvP, hsP, hsub, hforce⟩ := (csIterPoset_le_iff S hβ).mp h
  have hb := (((mem_csIterP S hβ).mp hvP).2.2.2.2 γ hg (hsub hd)).1
  have hc := (((mem_csIterP S hβ).mp hsP).2.2.2.2 γ hg hd).1
  have hval := (truth_mem hK
    (opairName_mem T.one_mem (M.model.trans A.B_mem hb) (M.model.trans A.B_mem hc))
    A.Q_le_mem (isName_opairName T.one_mem_P (A.B_names _ hb) (A.B_names _ hc))
    A.Q_le_name).mpr ⟨_, hv, hforce γ hg hd⟩
  rw [val_opairName hK.one_mem, ← A.eval_le hK] at hval
  exact ⟨hsub hd, hval⟩

/-- A fixed prefix comparison and comparisons above it in every
relevant generic imply an actual inequality in the iteration order. -/
theorem le_of_tail {v : ZFSet.{u}} (hv : v ∈ (P S hβ).P) (hs : s ∈ (P S hβ).P)
    (hle : (P S hk).Le (restrict v k) (restrict s k))
    (ht : TailOrder S hβ k v s) : (P S hβ).Le v s := by
  have hs' := (mem_csIterP S hβ).mp hs
  have hv' := (mem_csIterP S hβ).mp hv
  have hd : dom s ⊆ dom v := by
    intro γ hg
    by_cases h : γ ∈ k
    · have he := (csIterPoset_le_iff S hk).mp hle
      have ha := he.2.2.1 (show γ ∈ dom (restrict s k) by
        rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hg, h⟩)
      rw [dom_restrict] at ha
      exact (ZFSet.mem_inter.mp ha).1
    have hi := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hβ (hs'.2.2.1 hg))
    obtain ⟨K, hK, hvg⟩ := exists_generic M (P S hi) (res_mem hi hv)
    exact (ht γ (((mem_csIterP S hβ).mp hs).2.2.1 hg) h hg K hK hvg).1
  refine (csIterPoset_le_iff S hβ).mpr ⟨hv, hs, hd, fun γ hg hgs ↦ ?_⟩
  by_cases h : γ ∈ k
  · have he := ((csIterPoset_le_iff S hk).mp hle).2.2.2 γ h (by
      rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hgs, h⟩)
    rw [restrict_restrict_of_subset ((csIter_isOrdinal S hk).isTransitive _ h),
      apply_restrict hv'.2.1 (hd hgs) h, apply_restrict hs'.2.1 hgs h] at he
    exact he
  have hi := csIter_subset_kappa S hβ hg
  let T := P S (ZFSet.mem_insert_of_mem _ hi)
  let A := csIterStageQ M S hi
  have hb := (hv'.2.2.2.2 γ hg (hd hgs)).1
  have hc := (hs'.2.2.2.2 γ hg hgs).1
  refine (forcesMem_iff_forall_generic M T (res_mem _ hv)
    (opairName_mem T.one_mem (M.model.trans A.B_mem hb) (M.model.trans A.B_mem hc))
    A.Q_le_mem (isName_opairName T.one_mem_P (A.B_names _ hb) (A.B_names _ hc))
    A.Q_le_name).mpr fun K hK hvg ↦ ?_
  rw [val_opairName hK.one_mem, ← A.eval_le hK]
  exact (ht γ hg h hgs K hK hvg).2

end TopologyByExample.Forcing.PPointLimit
