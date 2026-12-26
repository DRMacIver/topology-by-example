/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.System.Posets
import TopologyByExample.Forcing.Iteration.MixName

/-!
# A mixed iteration at a stage of an iterand

At a stage `ξ` which is not in `Z`, the poset of a mixed iteration with the tails born at `ξ` or
before is a dense part of the two-step iteration of the poset for the earlier tails and the
iterand.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel

/-- Every name which is forced by `p` to be a condition is forced by `p` to be equal to a name
which is forced by all conditions to be a condition. -/
theorem exists_condName {M : CTM.{u}} {A : ForcingPoset M.carrier} (Q : ForcedPosetData M A)
    {p ρ : ZFSet.{u}} (hp : p ∈ A.P) (hρ : ρ ∈ Q.B) (h : ForcesMem A p ρ Q.qP) :
    ∃ σ, IsCondName Q σ ∧ ForcesEq A p σ ρ := by
  have hpM := trans A.P_mem hp
  have hρM := trans Q.B_mem hρ
  have ha : A.IsAntichain {p} := by
    refine ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hp, fun x hx y hy hxy ↦ ?_⟩
    exact (hxy ((ZFSet.mem_singleton.mp hx).trans (ZFSet.mem_singleton.mp hy).symm)).elim
  have hd : Definable2 M.carrier fun _ σ ↦ σ = ρ := by zfdef
  obtain ⟨σ, hσ, h₁, h₂⟩ := CSIterMix.name Q (singleton_mem hpM) ha hd
    fun _ _ _ _ h₁ h₂ ↦ h₁.trans h₂.symm
  exact ⟨σ, ⟨hσ, h₁⟩, h₂ p (ZFSet.mem_singleton.mpr rfl) ρ hρ rfl p hp (A.le_refl p hp) h⟩

namespace Frame

variable {M : CTM.{u}} {F : Frame M} {A A' : ForcingPoset M.carrier} {Q : ForcedPosetData M A}
  {C a a' h h' q q' ξ ρ ρ' : ZFSet.{u}}

theorem Seg.of_mem (hξ : ξ ∈ F.κ) : F.Seg ξ := ⟨F.κ_ord.isTransitive _ hξ, F.κ_ord.mem hξ⟩

theorem Seg.succ (hξ : ξ ∈ F.κ) : F.Seg (insert ξ ξ) :=
  ⟨fun _ hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hξ) (F.κ_ord.isTransitive _ hξ ·),
    ZFSet.isOrdinal_succ (F.κ_ord.mem hξ)⟩

namespace IsData

variable (hD : F.IsData C ξ A Q) (hC : F.IsSystem C) (hξ : ξ ∈ F.κ)

include hD hC hξ

theorem mem_twoStep (hq : F.Pre ξ q) (ha : InH C ξ a) (hρ : IsCondName Q ρ) :
    ZFSet.pair (q ∪ a) ρ ∈ twoStepP M A Q := by
  have hp := hD.mem_iff hC hξ hq ha
  exact mem_twoStepP.mpr ⟨hp, hρ.1, hρ.2.mono (A.le_one _ hp)⟩

/-- **The order at a stage of an iterand is the order of the two-step iteration.** -/
theorem le_iff_twoStep (hZ : ξ ∉ F.Z) (hA' : F.IsPoset C (insert ξ ξ) ξ A') (hq' : F.Pre ξ q')
    (hh' : InH C (insert ξ ξ) h') (hq : F.Pre ξ q) (hh : InH C (insert ξ ξ) h)
    (hv' : F.View C ξ h' a' ρ') (ha' : InH C ξ a') (hρ' : IsCondName Q ρ')
    (hv : F.View C ξ h a ρ) (ha : InH C ξ a) (hρ : IsCondName Q ρ) :
    A'.Le (q' ∪ h') (q ∪ h) ↔
      (twoStepPoset M A Q).Le (ZFSet.pair (q' ∪ a') ρ') (ZFSet.pair (q ∪ a) ρ) := by
  have hξs := Seg.of_mem hξ
  have ho := hC.orders hξs.subset hξs.ord
  rw [hA'.le_iff hC (.succ hξ) hq' hh' hq hh, twoStepPoset_le_iff, hD.le_iff hC hξ hq' ha' hq ha,
    forces_le_iff (hD.mem_iff hC hξ hq' ha') hρ' hρ, LE, hC.hLe_iff_rel' hξ ho hq'.1 hh' hh,
    hq'.restrict_eq]
  have hr : F.Rel C ξ q' h' h ↔ F.StepRel C ξ q' h' h :=
    ⟨fun h ↦ h.elim (fun h ↦ (hZ h.1).elim) And.right, fun h ↦ .inr ⟨hZ, h⟩⟩
  rw [hr, hD.stepRel_iff hC hξ hq' hv' ha' hv hρ' hρ]
  exact ⟨fun ⟨h₁, h₂, h₃⟩ ↦ ⟨hD.mem_twoStep hC hξ hq' ha' hρ', hD.mem_twoStep hC hξ hq ha hρ,
    ⟨h₁, h₂⟩, h₃⟩, fun ⟨_, _, ⟨h₁, h₂⟩, h₃⟩ ↦ ⟨h₁, h₂, h₃⟩⟩

/-- **Density.** Every condition of the two-step iteration is equivalent to one which comes from a
condition of the mixed iteration with the same first component. -/
theorem exists_of_twoStep (hZ : ξ ∉ F.Z) (hb : F.b ⊆ ξ) (hq : F.Pre ξ q) (ha : InH C ξ a)
    (h : ZFSet.pair (q ∪ a) ρ ∈ twoStepP M A Q) : ∃ h' ρ', InH C (insert ξ ξ) h' ∧
      F.View C ξ h' a ρ' ∧ IsCondName Q ρ' ∧
      (twoStepPoset M A Q).Le (ZFSet.pair (q ∪ a) ρ') (ZFSet.pair (q ∪ a) ρ) ∧
      (twoStepPoset M A Q).Le (ZFSet.pair (q ∪ a) ρ) (ZFSet.pair (q ∪ a) ρ') := by
  obtain ⟨hp, hρ, hf⟩ := mem_twoStepP.mp h
  obtain ⟨σ, hσ, he⟩ := exists_condName Q hp hρ hf
  have hρM := trans Q.B_mem hρ
  have hσM := trans Q.B_mem hσ.1
  have h1 : F.Pre ξ ∅ := ⟨F.one ▸ F.P.one_mem_P, fun x hx ↦ by simp [mem_dom] at hx⟩
  have hnew : InH C (insert ξ ξ) (F.elt ξ (ZFSet.pair a σ)) := by
    refine inH_succ.mpr (.inr ((hC.born ξ hξ _).mpr ⟨_, rfl, .inr ⟨hZ, hb, a, σ, rfl, ha,
      hD.B_eq ▸ hσ.1, ?_⟩⟩))
    rw [← hD.qP_eq, hD.frc_iff hC hξ h1 inH_empty hσM Q.Q_P_mem]
    have := hσ.2
    rw [hD.one_eq] at this
    rwa [show (∅ : ZFSet.{u}) ∪ ∅ = ∅ by ext; simp]
  have hval {G : Set ZFSet.{u}} (hG : IsGeneric A G) (hpG : q ∪ a ∈ G) : val G σ = val G ρ :=
    (truth_eq hG hσM hρM (Q.B_names σ hσ.1) (Q.B_names ρ hρ)).mpr ⟨_, hpG, he⟩
  have hmem := hD.mem_twoStep hC hξ hq ha hσ
  have hle {τ υ : ZFSet.{u}} (hτ : τ ∈ Q.B) (hυ : υ ∈ Q.B)
      (hv : ∀ G, IsGeneric A G → q ∪ a ∈ G → val G τ = val G σ ∧ val G υ = val G σ) :
      ForcesMem A (q ∪ a) (opairName A.one τ υ) Q.qLe := by
    rw [forcesMem_iff_forall_generic M A hp
      (opairName_mem A.one_mem (trans Q.B_mem hτ) (trans Q.B_mem hυ)) Q.Q_le_mem
      (isName_opairName A.one_mem_P (Q.B_names τ hτ) (Q.B_names υ hυ)) Q.Q_le_name]
    intro G hG hpG
    obtain ⟨h₁, h₂⟩ := hv G hG hpG
    rw [val_opairName hG.one_mem, ← Q.eval_le hG, h₁, h₂]
    exact (Q.eval hG).le_refl _ (hσ.val_mem hG)
  refine ⟨_, σ, hnew, .inl rfl, hσ, twoStepPoset_le_iff.mpr ⟨hmem, h, A.le_refl _ hp,
    hle hσ.1 hρ fun G hG hpG ↦ ⟨rfl, (hval hG hpG).symm⟩⟩, twoStepPoset_le_iff.mpr ⟨h, hmem,
      A.le_refl _ hp, hle hρ hσ.1 fun G hG hpG ↦ ⟨(hval hG hpG).symm, rfl⟩⟩⟩

end IsData

end Frame

end TopologyByExample.Forcing.EightModels.Mixed

end
