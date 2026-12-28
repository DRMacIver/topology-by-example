/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitDiagonal
public import TopologyByExample.Forcing.PPoint.LimitRelations

/-!
# Cofinal choices over a prefix

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {W Y m n u v k₀ : ZFSet.{u}}

theorem prefix_iff (hk : k ∈ insert κ κ) (hb : k ⊆ β) :
    t ∈ (P S hk).P ↔ t ∈ (P S hβ).P ∧ t = restrict t k := by
  constructor
  · intro ht
    exact ⟨(lift_le hβ hb ((P S hk).le_refl _ ht)).mem_left, (res_self ht).symm⟩
  rintro ⟨ht, he⟩
  exact he.symm ▸ res_mem hk ht

theorem cofinal_iff (hk : k ∈ insert κ κ) (hb : k ⊆ β) (hu : u ∈ (P S hk).P) :
    CofinalCuts (P S hβ) W D k l r u Y ↔
    ∀ n ∈ ZFSet.omega, ∀ v, (P S hk).Le v u →
      ∃ t, (P S hk).Le t v ∧ Cutoff (P S hβ) W D k l r t Y n := by
  constructor
  · intro h n hn v hv
    obtain ⟨hv', hr⟩ := (prefix_iff (S := S) (hβ := hβ) hk hb).mp hv.mem_left
    obtain ⟨t, ht, he, hl, hc⟩ := h n hn v hv' hr (lift_le hβ hb hv)
    have ht' := (prefix_iff (S := S) (hβ := hβ) hk hb).mpr ⟨ht, he⟩
    exact ⟨t, (csIter_le_iff_of_mem S hk hβ hb ht' hv.mem_left).mp hl, hc⟩
  intro h n hn v hv he hl
  have hv' := (prefix_iff (S := S) (hβ := hβ) hk hb).mpr ⟨hv, he⟩
  obtain ⟨t, ht, hc⟩ := h n hn v ((csIter_le_iff_of_mem S hk hβ hb hv' hu).mp hl)
  exact ⟨t, (lift_le hβ hb ht).mem_left, (res_self ht.mem_left).symm, lift_le hβ hb ht, hc⟩

theorem def_ready_at (Q : ForcingPoset M.carrier) (hW : W ∈ M.carrier)
    (hd : D ∈ M.carrier) (hk : k ∈ M.carrier) (hl : l ∈ M.carrier) (hr : r ∈ M.carrier) :
    Definable3 M.carrier (Ready Q W D k l r) :=
  (((def_ready Q hW hd).spec hk).spec hl).spec hr

theorem def_cutoff_at (Q : ForcingPoset M.carrier) (hW : W ∈ M.carrier)
    (hd : D ∈ M.carrier) (hk : k ∈ M.carrier) (hl : l ∈ M.carrier)
    (hr : r ∈ M.carrier) (hy : Y ∈ M.carrier) :
    Definable2 M.carrier (fun n t ↦ Cutoff Q W D k l r t Y n) :=
  (((((def_cutoff Q hW hd).spec hk).spec hl).spec hr).reindex
    (fun | 0 => 2 | 1 => 0 | _ => 1)).spec hy

theorem Cutoff.mono (h : Cutoff (P S hβ) W D k l r t Y n) (hv : (P S hβ).Le v t) :
    Cutoff (P S hβ) W D k l r v Y n := by
  obtain ⟨m, hm, hn, h⟩ := h
  exact ⟨m, hm, hn, h.mono hv (fun _ h ↦ h)⟩

/-- Arbitrarily large cutoffs for a common Y are obtained densely in P_k. -/
theorem OneColour.cofinal (h : OneColour S hβ D U k₀ p)
    (hu : IsPPointIn M.carrier U) (hproper : CSIterAllProper M S) (he : Earlier S hβ U)
    (hW : W ∈ M.carrier) (hkβ : k ∈ β) (hlβ : l ∈ β) (hl₀ : k₀ ⊆ l)
    (hr : (P S hβ).Le r p) (ht : t ∈ (P S hk).P) :
    ∃ u, (P S hk).Le u t ∧ ∃ Y ∈ U, CofinalCuts (P S hβ) W D k l r u Y := by
  have hb := (csIter_isOrdinal S hβ).isTransitive _ hkβ
  have hkM := csIter_mem_M S hk
  have hlM := M.model.trans (csIter_mem_M S hβ) hlβ
  have hrM := M.model.trans (P S hβ).P_mem hr.mem_left
  have hR := def_ready_at (P S hβ) hW h.table.mem hkM hlM hrM
  obtain ⟨G, hG, htg⟩ := exists_generic M (P S hk) ht
  have hp := csIter_isProper_of_shelahIH S hk (csIter_shelah_extension S hproper hk)
  have hhit (m) (hm : m ∈ ZFSet.omega) :
      ∃ v ∈ G, ∃ C ∈ U, Ready (P S hβ) W D k l r v m C := by
    have hmM := M.model.trans TransitiveModel.omega_mem hm
    have hd : Definable1 M.carrier (fun v ↦ ∃ C ∈ U, Ready (P S hβ) W D k l r v m C) :=
      DefinablePred.bex_const M.model.trans hu.mem
        ((hR.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).spec hmM)
    obtain ⟨v, hv, hc, -⟩ := hG.meets_definable_denseBelow htg hd fun v hv _ ↦ by
      obtain ⟨w, hw, hc⟩ := h.ready (W := W) hu hb hlβ hl₀ hr hv hm
      exact ⟨w, hw.mem_left, hw, hc⟩
    exact ⟨v, hv, hc⟩
  obtain ⟨Y, hy, hh⟩ := generic_diagonal hG hu hp (he _ hkβ _ hG) hR
    (fun v hv _ _ _ _ hr _ hb' ↦ hr.mono
      (lift_le hβ hb ((P S hk).le_refl v (hG.subset hv))) hb') hhit
  have hd := def_cutoff_at (P S hβ) hW h.table.mem hkM hlM hrM (hu.mem_model hy)
  obtain ⟨u, -, hu', hcof⟩ := simultaneous_dense hG htg TransitiveModel.omega_mem hd
    (fun _ _ _ h _ hv ↦ h.mono (lift_le hβ hb hv)) hh
  exact ⟨u, hu', Y, hy, (cofinal_iff hk hb hu'.mem_left).mpr hcof⟩

end TopologyByExample.Forcing.PPointLimit
