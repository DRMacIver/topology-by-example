/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitCodes
public import TopologyByExample.Forcing.PPoint.LimitCofinal

/-!
# Reflecting a cofinal family of choices into the elementary submodel

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ N W Y n u v k₀ : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem Closed.first_mem (hc : Closed N (P S hβ) β W D U)
    (hkN : k ∈ N) (hkn : k ∈ β) (hlN : l ∈ N) (hln : l ∈ β)
    (hrN : r ∈ N) (hr : r ∈ (P S hβ).P) :
    ZFSet.sep (First (P S hβ) W D U k l r) (P S hβ).P ∈ N :=
  hc.first [k,l,r] (.cons ⟨hkN, hkn⟩ (.cons ⟨hlN, hln⟩ (.cons ⟨hrN, hr⟩ .nil)))

/-- In a generic through an N-generic condition we can arrange
cofinality for some single Y in N. -/
theorem OneColour.first (h : OneColour S hβ D U k₀ p)
    (hu : IsPPointIn M.carrier U) (hproper : CSIterAllProper M S) (he : Earlier S hβ U)
    (hm : Model M.carrier θ N) (hc : Closed N (P S hβ) β W D U)
    (hW : W ∈ M.carrier) (hkN : k ∈ N) (hkn : k ∈ β) (hlN : l ∈ N) (hln : l ∈ β)
    (hl₀ : k₀ ⊆ l) (hrN : r ∈ N) (hr : (P S hβ).Le r p)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (hG : IsGeneric (P S hk) G) (hg : q ∈ G) :
    ∃ u ∈ G, u ∈ N ∧ ∃ Y ∈ U, Y ∈ N ∧ CofinalCuts (P S hβ) W D k l r u Y := by
  have hb := (csIter_isOrdinal S hβ).isTransitive _ hkn
  let F := ZFSet.sep (First (P S hβ) W D U k l r) (P S hβ).P
  have hf : F ∈ N := hc.first_mem hkN hkn hlN hln hrN hr.mem_left
  have hf' : F ⊆ (P S hk).P := by
    intro u hu
    obtain ⟨hu, h, -⟩ := ZFSet.mem_sep.mp hu
    exact (prefix_iff (S := S) (hβ := hβ) hk hb).mpr ⟨hu, h⟩
  have hd : (P S hk).IsDense F := by
    intro t ht
    obtain ⟨u, hu, hy⟩ := h.cofinal hu hproper he hW hkn hln hl₀ hr ht
    exact ⟨u, ZFSet.mem_sep.mpr ⟨(lift_le hβ hb hu).mem_left,
      (res_self hu.mem_left).symm, hy⟩, hu⟩
  obtain ⟨u, hug, h⟩ := generic_meets_dense_inter_submodel _ hm.elem.1 (hm.trans hf) hf
    hf' hd hq hG hg
  obtain ⟨h, huN⟩ := ZFSet.mem_inter.mp h
  obtain ⟨hu, -, Y, hy, hh⟩ := ZFSet.mem_sep.mp h
  have ht : ZFSet.sep (CofinalCuts (P S hβ) W D k l r u) U ∈ N :=
    hc.witness [k,l,r,u] (.cons ⟨hkN, hkn⟩ (.cons ⟨hlN, hln⟩
      (.cons ⟨hrN, hr.mem_left⟩ (.cons ⟨huN, hu⟩ .nil))))
  obtain ⟨Y, hyN, hy⟩ := hm.pick ht ⟨Y, ZFSet.mem_sep.mpr ⟨hy, hh⟩⟩
  exact ⟨u, hug, huN, Y, (ZFSet.mem_sep.mp hy).1, hyN, (ZFSet.mem_sep.mp hy).2⟩

/-- Every desired lower bound on the cutoff is attainable at a prefix
in both the generic and the elementary submodel. -/
theorem Closed.second_prefix (hc : Closed N (P S hβ) β W D U) (hm : Model M.carrier θ N)
    (hkN : k ∈ N) (hkn : k ∈ β) (hlN : l ∈ N) (hln : l ∈ β)
    (hrN : r ∈ N) (hr : r ∈ (P S hβ).P)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (hG : IsGeneric (P S hk) G) (hg : q ∈ G)
    (huN : u ∈ N) (hug : u ∈ G) (hy : Y ∈ U) (hyN : Y ∈ N)
    (hcof : CofinalCuts (P S hβ) W D k l r u Y) (hn : n ∈ ZFSet.omega) :
    ∃ t ∈ G, t ∈ N ∧ Cutoff (P S hβ) W D k l r t Y n := by
  have hb := (csIter_isOrdinal S hβ).isTransitive _ hkn
  have hu := hG.subset hug
  have hu' := ((prefix_iff (S := S) (hβ := hβ) hk hb).mp hu).1
  have hnN := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨k, hkN⟩ hn
  let F := ZFSet.sep (Second (P S hβ) W D k l r u Y n) (P S hβ).P
  have hf : F ∈ N := hc.second [k,l,r,u,Y,n] (.cons ⟨hkN, hkn⟩ (.cons ⟨hlN, hln⟩
    (.cons ⟨hrN, hr⟩ (.cons ⟨huN, hu'⟩ (.cons ⟨hyN, hy⟩ (.cons ⟨hnN, hn⟩ .nil))))))
  have hf' : F ⊆ (P S hk).P := by
    intro t ht
    obtain ⟨ht, h, -⟩ := ZFSet.mem_sep.mp ht
    exact (prefix_iff (S := S) (hβ := hβ) hk hb).mpr ⟨ht, h⟩
  have hd : (P S hk).IsDense F := by
    intro v hv
    have h := (prefix_iff (S := S) (hβ := hβ) hk hb).mp hv
    by_cases hvu : (P S hβ).Compat v u
    · obtain ⟨w, -, hwv, hwu⟩ := hvu
      obtain ⟨t, ht, hcut⟩ := (cofinal_iff hk hb hu).mp hcof n hn _ (proj_le hk hwu hu)
      exact ⟨t, ZFSet.mem_sep.mpr ⟨(lift_le hβ hb ht).mem_left,
        (res_self ht.mem_left).symm, .inr ⟨lift_le hβ hb (ht.trans (proj_le hk hwu hu)), hcut⟩⟩,
        ht.trans (proj_le hk hwv hv)⟩
    exact ⟨v, ZFSet.mem_sep.mpr ⟨h.1, h.2, .inl hvu⟩, (P S hk).le_refl v hv⟩
  obtain ⟨t, htg, h⟩ := generic_meets_dense_inter_submodel _ hm.elem.1 (hm.trans hf) hf
    hf' hd hq hG hg
  obtain ⟨h, htN⟩ := ZFSet.mem_inter.mp h
  obtain ⟨-, -, h⟩ := ZFSet.mem_sep.mp h
  rcases h with hn | ⟨-, hcut⟩
  · obtain ⟨w, -, hwt, hwu⟩ := hG.directed htg hug
    exact (hn ⟨w, (lift_le hβ hb hwt).mem_left, lift_le hβ hb hwt, lift_le hβ hb hwu⟩).elim
  exact ⟨t, htg, htN, hcut⟩

end TopologyByExample.Forcing.PPointLimit
