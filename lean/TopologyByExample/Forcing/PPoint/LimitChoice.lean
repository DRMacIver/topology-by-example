/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitPrefix

/-!
# Choosing the next approximation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ N W Y n u v k₀ m : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem Model.finite_part (h : Model M.carrier θ N) (hne : ∃ x, x ∈ N)
    (B : ZFSet.{u}) (hm : m ∈ ZFSet.omega) : B ∩ m ∈ N := by
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hm
  clear hm
  induction j with
  | zero =>
    have he : B ∩ zfNat 0 = ∅ := by
      ext i
      simp [zfNat]
    rw [he]
    exact elemSubmodel_empty_mem h.mem h.regular h.omega h.elem.2.2 hne
  | succ j ih =>
    by_cases hj : zfNat j ∈ B
    · have he : B ∩ zfNat (j + 1) = insert (zfNat j) (B ∩ zfNat j) := by
        ext i
        rw [zfNat, ZFSet.mem_inter, ZFSet.mem_insert_iff, ZFSet.mem_insert_iff, ZFSet.mem_inter]
        grind
      rw [he]
      exact elemSubmodel_insert_mem h.mem h.regular h.omega h.elem.2.2
        (elemSubmodel_omega_subset h.mem h.regular h.omega h.elem.2.2 hne (zfNat_mem_omega _)) ih
    have he : B ∩ zfNat (j + 1) = B ∩ zfNat j := by
      ext i
      rw [zfNat, ZFSet.mem_inter, ZFSet.mem_insert_iff, ZFSet.mem_inter]
      grind
    rwa [he]

theorem possible_initial (hb : k ⊆ β) (hr : r ∈ (P S hβ).P)
    (ht : (P S hk).Le t (restrict r k)) (ha : App (P S hβ) D k r B)
    (hm : m ∈ ZFSet.omega) : Possible (P S hβ) D r t (B ∩ m) := by
  obtain ⟨s, hs, hst, hd⟩ := (app_iff hk hb hr).mp ha _ hm _ ht
  refine ⟨s, hs.mem_left, hs,
    (csIter_le_restrict_self S hk hβ hb hs.mem_left).trans (lift_le hβ hb hst), ?_⟩
  exact fun i hi ↦ hd i (ZFSet.mem_inter.mp hi).1 (ZFSet.mem_inter.mp hi).2

theorem Candidate.covers (h : Candidate (P S hβ) D k l r t (B ∩ m) (Y \ m) s)
    (hn : n ⊆ m) : Covers D s B n :=
  fun _ hi hin ↦ h.2.2.1 _ (ZFSet.mem_inter.mpr ⟨hi, hn hin⟩)

theorem Candidate.app (h : Candidate (P S hβ) D k l r t (B ∩ m) (Y \ m) s)
    (hd : Table (P S hβ) D) (hb : B \ m ⊆ Y) : App (P S hβ) D l s B := by
  intro n hn u hu hus
  obtain ⟨q, hq, hqs, hqu, hc⟩ := h.2.2.2 n hn u hu hus
  refine ⟨q, hq, hqs, hqu, fun i hi hin ↦ ?_⟩
  by_cases him : i ∈ m
  · exact hd.mono hqs (h.2.2.1 i (ZFSet.mem_inter.mpr ⟨hi, him⟩))
  exact hc i (ZFSet.mem_sdiff.mpr ⟨hb (ZFSet.mem_sdiff.mpr ⟨hi, him⟩), him⟩) hin

/-- A ground member that is almost contained in each member of U in N. -/
structure Diagonal (N U B : ZFSet.{u}) : Prop where
  mem : B ∈ U
  below : ∀ Y ∈ U, Y ∈ N → AlmostSubset B Y

theorem Diagonal.cut (h : Diagonal N U B) (hb : B ⊆ ZFSet.omega)
    (hy : Y ∈ U) (hyN : Y ∈ N) (hn : n ∈ ZFSet.omega) :
    ∃ d ∈ ZFSet.omega, n ⊆ d ∧ ∀ m, d ⊆ m → B \ m ⊆ Y := by
  obtain ⟨a, ha, h⟩ := h.below _ hy hyN
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp ha
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
  let d := zfNat.{u} (max i j + 1)
  have hd : d ∈ ZFSet.omega := zfNat_mem_omega _
  have hi : zfNat i ∈ d := zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_max_left _ _))
  have hj : zfNat j ∈ d := zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_max_right _ _))
  refine ⟨d, hd, (isOrdinal_omega.mem hd).isTransitive _ hj, fun m hm k hk ↦ ?_⟩
  obtain ⟨hk, hkm⟩ := ZFSet.mem_sdiff.mp hk
  apply h _ hk
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hd)
    (isOrdinal_omega.mem (hb hk)) with h | rfl | h
  · exact (isOrdinal_omega.mem (hb hk)).isTransitive _ h hi
  · exact hi
  exact (hkm (hm h)).elim

/-- The combinatorial invariant needed from a continuation. -/
def Good (Q : ForcingPoset M.carrier) (D B N r k s n : ZFSet.{u}) : Prop :=
  s ∈ N ∧ Q.Le s r ∧ Covers D s B n ∧ App Q D k s B

/-- With an N-generic prefix we can extend an approximation in N,
advancing the prefix stage and the number of covered bits simultaneously. -/
theorem OneColour.choose_next (h : OneColour S hβ D U k₀ p)
    (hu : IsPPointIn M.carrier U) (hproper : CSIterAllProper M S) (he : Earlier S hβ U)
    (hm : Model M.carrier θ N)
    (hc : Closed N (P S hβ) β (TransitiveModel.powersetIn M.carrier ZFSet.omega) D U)
    (hd : Diagonal N U B) (hkN : k ∈ N) (hkn : k ∈ β) (hlN : l ∈ N) (hln : l ∈ β)
    (hl₀ : k₀ ⊆ l) (hrN : r ∈ N) (hr : (P S hβ).Le r p)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (hG : IsGeneric (P S hk) G) (hg : q ∈ G)
    (hrg : restrict r k ∈ G) (ha : App (P S hβ) D k r B) (hn : n ∈ ZFSet.omega) :
    ∃ s, restrict s k ∈ G ∧ Good (P S hβ) D B N r l s n := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hb := (csIter_isOrdinal S hβ).isTransitive _ hkn
  obtain ⟨u, hug, huN, Y, hy, hyN, hcof⟩ := h.first hu hproper he hm hc
    (TransitiveModel.powersetIn_mem hw) hkN hkn hlN hln hl₀ hrN hr hq hG hg
  obtain ⟨d, hdw, hnd, htail⟩ := hd.cut (hu.subset hd.mem) hy hyN hn
  obtain ⟨t, htg, htN, m, hmw, hdm, hready⟩ := hc.second_prefix hm hkN hkn hlN hln
    hrN hr.mem_left hq hG hg huN hug hy hyN hcof hdw
  have hbm := hm.finite_part ⟨_, hkN⟩ B hmw
  have hbw := (TransitiveModel.mem_powersetIn hw).mpr
    ⟨hm.trans hbm, fun _ hi ↦ hu.subset hd.mem (ZFSet.mem_inter.mp hi).1⟩
  have hth := ((prefix_iff (S := S) (hβ := hβ) hk hb).mp (hG.subset htg)).1
  have hmN := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hkN⟩ hmw
  have hf : ZFSet.sep (Candidate (P S hβ) D k l r t (B ∩ m) (Y \ m)) (P S hβ).P ∈ N :=
    hc.candidate [k,l,r,t,B ∩ m,Y,m] (.cons ⟨hkN, hkn⟩ (.cons ⟨hlN, hln⟩
      (.cons ⟨hrN, hr.mem_left⟩ (.cons ⟨htN, hth⟩ (.cons ⟨hbm, hbw⟩
        (.cons ⟨hyN, hy⟩ (.cons ⟨hmN, hmw⟩ .nil)))))))
  obtain ⟨w, -, hwt, hwr⟩ := hG.directed htg hrg
  have hposs := (possible_initial hb hr.mem_left hwr ha hmw).mono (lift_le hβ hb hwt)
  obtain ⟨s, hs, hreadyS⟩ := hready _ hbw (fun _ hi ↦ (ZFSet.mem_inter.mp hi).2) hposs
  obtain ⟨s, hsN, hsF⟩ := hm.pick hf ⟨s, ZFSet.mem_sep.mpr ⟨hs, hreadyS⟩⟩
  obtain ⟨hs, hcand⟩ := ZFSet.mem_sep.mp hsF
  have hts := (csIter_le_iff_of_mem S hk hβ hb (hG.subset htg) (res_mem hk hs)).mp hcand.2.1
  exact ⟨s, hG.upward htg hts.mem_right hts, hsN, hcand.1,
    hcand.covers (fun _ hi ↦ hdm (hnd hi)), hcand.app h.table (htail m hdm)⟩

end TopologyByExample.Forcing.PPointLimit
