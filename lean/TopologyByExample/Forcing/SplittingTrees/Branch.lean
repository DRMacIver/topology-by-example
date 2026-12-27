/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingTrees.Catching
public import TopologyByExample.Forcing.SplittingTrees.ModelFusion
import TopologyByExample.Forcing.Unpredictable.Values

/-!
# The generic branch of a splitting tree

Forcing with splitting trees adds a branch through all trees in the generic filter, and so a real.
This real is new. No condition ties two different late values of it to each other, so the poset
catches the partial functions which copy the real.

* `forces b`: the relation between places and the conditions forcing the digit `b` there.
* `exists_untied_split`, `catching_split`: the real has no tied late values.
* `addsReal_split`: the real is new.
* `supplies_split_catching`, `supplies_split_addsReal`: the versions for the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.SplittingTrees

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.ProperIteration
open TrivialGluing (Catching Untied)

variable {M : CTM.{u}}

section Conditions

variable {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V) {c d : ZFSet.{u}}
  {w : List Bool} {b : Bool} {l : ℕ}

/-- The cone of a node of a condition is a stronger condition. -/
theorem cone_le (hc : c ∈ (split hV).P) (hw : w ∈ tree c) :
    (split hV).Le (co (cone (tree c) w)) c := by
  obtain ⟨hcV, hcc⟩ := (mem_split hV).mp hc
  have h1 : pre.{u} ∈ V := pre_mem
  have h2 : en.{u} w ∈ V := trans omega_mem (en_mem_omega w)
  have h3 : co.{u} (cone (tree c) w) = ZFSet.sep (fun t ↦ t ∈ c ∨
      (ZFSet.pair t (en w) ∉ pre ∧ ZFSet.pair (en w) t ∉ pre)) ZFSet.omega := by
    refine ZFSet.ext fun t ↦ ?_
    rw [ZFSet.mem_sep]
    by_cases ht : t ∈ ZFSet.omega
    · obtain ⟨t, rfl⟩ : ∃ s : List Bool, en s = t := ⟨_, en_de ht⟩
      simp only [en_mem_co, cone, mem_ofPred_eq, mem_tree, pair_mem_pre, ht, true_and]
      tauto
    · exact iff_of_false (fun h ↦ ht (co_subset h)) fun h ↦ ht h.1
  refine (split_le hV).mpr ⟨(mem_split hV).mpr ⟨?_, isCode_co (hcc.2.cone hw)⟩, hc,
    (subset_iff hcc.1).mpr (by rw [tree_co]; exact fun _ h ↦ h.1)⟩
  rw [h3]
  exact sep_mem_of_definable (by zfdef) omega_mem

/-- The relation between the places and the conditions which force the digit `b` there: no node of
the tree has the other digit there. -/
noncomputable def forces (b : Bool) : ZFSet.{u} :=
  ZFSet.pairSep (fun l c ↦ ∀ t ∈ ZFSet.omega.{u}, ZFSet.pair t l ∈ dig (!b) → t ∈ c)
    ZFSet.omega (split hV).P

theorem forces_mem (b : Bool) : forces hV b ∈ V := by
  have h1 : dig.{u} (!b) ∈ V := dig_mem _
  have h2 : ZFSet.omega.{u} ∈ V := omega_mem
  exact pairSep_mem (by zfdef) h2 (split hV).P_mem

theorem pair_mem_forces : ZFSet.pair (zfNat l) c ∈ forces hV b ↔
    c ∈ (split hV).P ∧ ∀ t ∈ tree c, t[l]? ≠ some (!b) := by
  have h : (∀ t ∈ ZFSet.omega.{u}, ZFSet.pair t (zfNat l) ∈ dig (!b) → t ∈ c) ↔
      ∀ t ∈ tree c, t[l]? ≠ some (!b) := by
    simp only [forall_omega, pair_mem_dig, mem_tree]
    exact forall_congr' fun t ↦ not_imp_not.symm
  constructor
  · intro h1
    obtain ⟨_, -, _, hc, he, h2⟩ := ZFSet.mem_pairSep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hc, h.mp h2⟩
  · exact fun ⟨hc, h1⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega l, c, hc, rfl, h.mpr h1⟩

/-- The cone of a node forces the digits of the node. -/
theorem cone_forces (hc : c ∈ (split hV).P) (hw : w ∈ tree c) (hl : w[l]? = some b) :
    ZFSet.pair (zfNat l) (co (cone (tree c) w)) ∈ forces hV b := by
  refine (pair_mem_forces hV).mpr ⟨(cone_le hV hc hw).mem_left, fun t ht h ↦ ?_⟩
  rw [tree_co] at ht
  have h1 : some b = some (!b) := by
    rcases ht.2 with ⟨r, rfl⟩ | ⟨r, rfl⟩
    · rw [← h, ← hl, List.getElem?_append_left (List.getElem?_eq_some_iff.mp h).1]
    · rw [← h, ← hl, List.getElem?_append_left (List.getElem?_eq_some_iff.mp hl).1]
  simp at h1

/-- Compatible conditions do not force different digits at the same place. -/
theorem not_forces_of_compat (h : (split hV).Compat c d)
    (hc : ZFSet.pair (zfNat l) c ∈ forces hV b) : ZFSet.pair (zfNat l) d ∉ forces hV (!b) := by
  intro hd
  obtain ⟨r, hr, hrc, hrd⟩ := h
  have hrs := ((mem_split hV).mp hr).2.2
  obtain ⟨hcP, h1⟩ := (pair_mem_forces hV).mp hc
  obtain ⟨hdP, h2⟩ := (pair_mem_forces hV).mp hd
  obtain ⟨t, ht, -, htl⟩ := hrs.exists_extension hrs.nil_mem (n := l + 1) (by simp)
  have h3 := h1 t fun h ↦ ht (((split_le hV).mp hrc).2.2 h)
  have h4 := h2 t fun h ↦ ht (((split_le hV).mp hrd).2.2 h)
  rw [List.getElem?_eq_getElem (by omega)] at h3 h4
  revert h3 h4
  cases t[l] <;> cases b <;> simp

end Conditions

section Name

variable {W : CTM.{u}} (h : M.carrier ⊆ W.carrier)

/-- The name for the generic real. -/
theorem exists_name : ∃ x ∈ W.carrier, IsName (split h).P x ∧ ∀ G, IsGeneric (split h) G →
    (∀ e ∈ val G x, e ∈ ZFSet.omega) ∧
      ∀ c ∈ G, ∀ l : ℕ, (ZFSet.pair (zfNat l) c ∈ forces h true → zfNat l ∈ val G x) ∧
        (ZFSet.pair (zfNat l) c ∈ forces h false → zfNat l ∉ val G x) := by
  have hsub : forces h true ⊆ ZFSet.prod ZFSet.omega (split h).P := fun z hz ↦ by
    obtain ⟨l, hl, c, hc, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hl, hc⟩
  obtain ⟨x, hx, hxn, hxv⟩ := Unpredictable.exists_set_name (split h) (W := ZFSet.omega)
    omega_mem (forces_mem h true) hsub
  refine ⟨x, hx, hxn, fun G hG ↦ ⟨fun e he ↦ ?_, fun c hc l ↦ ⟨fun hl ↦ ?_, fun hl hx ↦ ?_⟩⟩⟩
  · obtain ⟨c, -, hc⟩ := (hxv G hG e).mp he
    exact (ZFSet.pair_mem_prod.mp (hsub hc)).1
  · exact (hxv G hG _).mpr ⟨c, hc, hl⟩
  · obtain ⟨d, hd, hdl⟩ := (hxv G hG _).mp hx
    obtain ⟨r, hr, h1, h2⟩ := hG.directed hd hc
    exact not_forces_of_compat h ⟨r, hG.subset hr, h1, h2⟩ hdl hl

/-- **No condition ties two late values of the generic real.** -/
theorem exists_untied_split : ∃ x F, Untied (split h) x F := by
  obtain ⟨x, hx, hxn, hxv⟩ := exists_name h
  have hω : ZFSet.omega.{u} ∈ W.carrier := omega_mem
  have h1 : pre.{u} ∈ W.carrier := pre_mem
  have h2 : ext.{u} ∈ W.carrier := ext_mem
  have h3 : len.{u} ∈ W.carrier := len_mem
  have h4 : en.{u} ([] : List Bool) ∈ W.carrier := trans hω (en_mem_omega _)
  let F := ZFSet.pairSep (fun c n ↦ ∀ k ∈ ZFSet.omega.{u}, n ⊆ k → Srv c (en ([] : List Bool)) k)
    (split h).P ZFSet.omega
  have hF : F ∈ W.carrier := by
    have hS : Definable3 W.carrier Srv := by unfold Srv; zfdef
    exact pairSep_mem (by zfdef [hS]) (split h).P_mem hω
  have hFi {c : ZFSet.{u}} {n : ℕ} : ZFSet.pair c (en n) ∈ F ↔
      c ∈ (split h).P ∧ ∀ k ≥ n, Serves (tree c) [] k := by
    have h5 : (∀ k ∈ ZFSet.omega.{u}, zfNat n ⊆ k → Srv c (en ([] : List Bool)) k) ↔
        ∀ k ≥ n, Serves (tree c) [] k := by
      simp only [forall_mem_omega, srv_iff, zfNat_subset_iff, ge_iff_le]
    constructor
    · intro h6
      obtain ⟨_, hc, _, -, he, h7⟩ := ZFSet.mem_pairSep.mp h6
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hc, h5.mp h7⟩
    · exact fun ⟨hc, h6⟩ ↦ ZFSet.mem_pairSep.mpr ⟨c, hc, _, zfNat_mem_omega n, rfl, h5.mpr h6⟩
  refine ⟨x, F, hx, hxn, hF, fun p hp ↦ ?_, fun n p hp hpn l l' hl hl' hne ↦ ?_⟩
  · have hps := ((mem_split h).mp hp).2.2
    obtain ⟨K, hK⟩ := hps.serves [] hps.nil_mem
    exact ⟨p, hp, .refl hp, K, hFi.mpr ⟨hp, hK⟩⟩
  · obtain ⟨t, ht, b, h5, h6⟩ := IsSplitting.exists_ne (hFi.mp hpn).2 hl hl' hne
    have hr := cone_le h hp ht
    obtain ⟨G, hG, hrG⟩ := exists_generic W (split h) hr.mem_left
    have h7 := (hxv G hG).2 _ hrG l
    have h8 := (hxv G hG).2 _ hrG l'
    refine ⟨G, hG, hG.upward hrG hp hr, fun h9 ↦ ?_⟩
    have h10 : zfNat l ∈ val G x ↔ zfNat l' ∈ val G x := h9
    cases b
    · exact h7.2 (cone_forces h hp ht h5) (h10.mpr (h8.1 (cone_forces h hp ht h6)))
    · exact h8.2 (cone_forces h hp ht h6) (h10.mp (h7.1 (cone_forces h hp ht h5)))

/-- **Forcing with splitting trees catches the partial functions copying its generic real.** -/
theorem catching_split : Catching W (split h) :=
  let ⟨_, _, hU⟩ := exists_untied_split h
  hU.catching (split_finitelyMeeting h).meeting

/-- **The generic real is new.** -/
theorem addsReal_split : AddsReal W (split h) := by
  intro H hH
  obtain ⟨x, hx, hxn, hxv⟩ := exists_name h
  obtain ⟨hxω, hxv⟩ := hxv H hH
  refine ⟨val H x, ⟨x, hx, hxn, rfl⟩, fun e he ↦ hxω e he, fun hX ↦ ?_⟩
  have h1 := forces_mem h true
  have h2 := forces_mem h false
  have hω : ZFSet.omega.{u} ∈ W.carrier := omega_mem
  generalize hXx : val H x = X at hX hxv
  let D := ZFSet.sep (fun c ↦ ∃ l ∈ ZFSet.omega.{u}, (ZFSet.pair l c ∈ forces h true ∧ l ∉ X) ∨
    (ZFSet.pair l c ∈ forces h false ∧ l ∈ X)) (split h).P
  have hD : D ∈ W.carrier := sep_mem_of_definable (by zfdef) (split h).P_mem
  obtain ⟨c, hcH, hcD⟩ := hH.meets_dense D hD fun p hp ↦ by
    have hps := ((mem_split h).mp hp).2.2
    obtain ⟨l, hl⟩ := hps.serves [] hps.nil_mem
    obtain ⟨t, -, htl, ht⟩ := hl l le_rfl
    have h3 (b : Bool) : (t ++ [b])[l]? = some b := by simp [← htl]
    by_cases hlX : zfNat l ∈ X
    · have h4 := cone_le h hp (ht false)
      exact ⟨_, ZFSet.mem_sep.mpr ⟨h4.mem_left, _, zfNat_mem_omega l,
        .inr ⟨cone_forces h hp (ht false) (h3 false), hlX⟩⟩, h4⟩
    · have h4 := cone_le h hp (ht true)
      exact ⟨_, ZFSet.mem_sep.mpr ⟨h4.mem_left, _, zfNat_mem_omega l,
        .inl ⟨cone_forces h hp (ht true) (h3 true), hlX⟩⟩, h4⟩
  obtain ⟨-, l, hl, h3⟩ := ZFSet.mem_sep.mp hcD
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  rcases h3 with ⟨h3, h4⟩ | ⟨h3, h4⟩
  · exact h4 ((hxv c hcH l).1 h3)
  · exact (hxv c hcH l).2 h3 h4

end Name

/-- The iterand catches the partial functions copying its generic real. -/
theorem supplies_split_catching : Supplies (splitSpec M) Catching :=
  supplies_split.mono fun _ _ ⟨h, he⟩ ↦ he ▸ catching_split h

/-- The iterand adds a real. -/
theorem supplies_split_addsReal : Supplies (splitSpec M) AddsReal :=
  supplies_split.mono fun _ _ ⟨h, he⟩ ↦ he ▸ addsReal_split h

end TopologyByExample.SplittingTrees
