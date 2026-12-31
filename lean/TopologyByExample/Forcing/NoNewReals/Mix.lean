/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Mix
public import TopologyByExample.Forcing.NoNewReals.Base
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Mixing conditions with control in both directions

Given a condition `s` of the stage `b` and, densely below `s`, conditions `e` from a countable set
whose restriction to `b` is weaker, there is a condition `q` with `q ↾ b = s` which is locally
equivalent to these `e`: densely below `s` there is some `t` such that, for conditions `w` with
`w ↾ b ≤ t`, being below `q` is the same as being below `e`, provided that the domain of `w` is
large enough.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {a b c o p q r s t v w x y ξ C A f D W Y : ZFSet.{u}}

/-- Removing coordinates which are not needed from a selected mixture. -/
private theorem selected_trim {hb : b ∈ insert κ κ}
    (hf : ∀ a ∈ A, dom (apply f a) ⊆ D) (hD : D ∈ M.carrier)
    (Q : CSIterMix.Selected S b κ r A f q) :
    CSIterMix.Selected S b κ r A f (restrict q (b ∪ D)) := by
  have hU : b ∪ D ∈ M.carrier := union_mem (csIter_mem_M S hb) hD
  have hM := restrict_mem Q.mem hU
  refine ⟨hM, isFunction_restrict Q.func, fun x hx ↦ Q.sub (dom_restrict_subset' hx),
    isCountableIn_of_subset (dom_mem hM) (dom_mem Q.mem) dom_restrict_subset' Q.cnt, ?_,
    fun a ha x hx hn ↦ ?_, fun x hx hn ↦ ?_⟩
  · rw [restrict_restrict_of_subset fun x hx ↦ ZFSet.mem_union.mpr (.inl hx), Q.res]
  · rw [dom_restrict]
    exact ZFSet.mem_inter.mpr ⟨Q.tail a ha x hx hn, ZFSet.mem_union.mpr (.inr (hf a ha hx))⟩
  · rw [apply_restrict Q.func (dom_restrict_subset' hx) (dom_restrict_subset hx)]
    exact Q.mixed x (dom_restrict_subset' hx) hn

/-- Below a branch of the antichain, the mixture is as weak as the given condition. -/
private theorem below_mixture {hb : b ∈ insert κ κ}
    (H : CSIterMix.Data S hb (ZFSet.mem_insert κ κ) r A f)
    (Q : CSIterMix.Selected S b κ r A f q) (hq : q ∈ (full S).P) (ha : a ∈ A)
    (har : (csIterPoset M S hb).Le a r) (hd : dom q ⊆ b ∪ dom (apply f a))
    (hw : (full S).Le w (apply f a)) (hwa : (full S).Le (restrict w b) a) :
    (full S).Le w q := by
  have hra := (le_stage hb ((mem_stage hb).mp har.mem_left).2
    ((mem_stage hb).mp har.mem_right).2).mp har
  have hwr := hwa.trans hra
  have hws := spec_of hw.mem_left
  have hqs := spec_of hq
  have hrq (x) (hx : x ∈ dom q) (hxb : x ∈ b) : x ∈ dom r := by
    rw [← Q.res, dom_restrict]
    exact ZFSet.mem_inter.mpr ⟨hx, hxb⟩
  have hdw : dom q ⊆ dom w := fun x hx ↦ by
    rcases ZFSet.mem_union.mp (hd hx) with h | h
    · exact dom_restrict_subset' (dom_subset_of_le hwr (hrq x hx h))
    · exact dom_subset_of_le hw h
  refine le_of_entries hw.mem_left hq hdw fun ξ hξ hx _ ↦ ?_
  by_cases hxb : ξ ∈ b
  · have h := entry_le hwr hξ (hrq ξ hx hxb)
    rw [restrict_restrict_of_subset ((csIter_isOrdinal S hb).isTransitive _ hxb),
      apply_restrict hws.2.1 (hdw hx) hxb, ← Q.res, apply_restrict hqs.2.1 hx hxb] at h
    exact h
  have hxf : ξ ∈ dom (apply f a) := (ZFSet.mem_union.mp (hd hx)).resolve_left hxb
  let P := before S hξ
  let B := csIterStageQ M S hξ
  obtain ⟨hqB, hall⟩ := (CSIterMix.mixed_iff S hξ).mp (Q.mixed ξ hx hxb)
  have hfa := hw.mem_right
  have hbξ := ordinal_subset S hb hξ hxb
  have hξ' := ZFSet.mem_insert_of_mem κ hξ
  have hwP : restrict w ξ ∈ P.P :=
    (mem_stage hξ').mpr ⟨restrict_mem_P hξ' hw.mem_left, dom_restrict_subset⟩
  have hpref : P.Le (restrict w ξ) (restrict (apply f a) ξ) :=
    (le_stage hξ' dom_restrict_subset dom_restrict_subset).mpr (restrict_le hξ' hw)
  have hab : dom a ⊆ b := ((mem_stage hb).mp har.mem_left).2
  have hwa' : P.Le (restrict w ξ) a := by
    refine (le_stage hξ' dom_restrict_subset fun _ h ↦ hbξ (hab h)).mpr ?_
    refine (le_restrict hb (restrict_mem_P hξ' hw.mem_left)).trans ?_
    rwa [restrict_restrict_of_subset hbξ]
  obtain ⟨hfB, hm⟩ := entry hfa hξ hxf
  have hpa := pair_apply_mem (isFunction_of_isFunc H.hfun) ((dom_eq_of_isFunc H.hfun).symm ▸ ha)
  have he := (hall _ hwP).2 a ha _ hfB
    ⟨_, mem_ran.mpr ⟨_, hpa⟩, hpa, pair_apply_mem (spec_of hfa).2.1 hxf⟩ hwa' (hm.mono hpref)
  have hvB := (entry hw.mem_left hξ (hdw hx)).1
  have hOp (σ) (hσ : σ ∈ B.B) := forcesMem_iff_forall_generic M P hwP
    (opairName_mem P.one_mem (M.model.trans B.B_mem hvB) (M.model.trans B.B_mem hσ))
    B.Q_le_mem (isName_opairName P.one_mem_P (B.B_names _ hvB) (B.B_names _ hσ)) B.Q_le_name
  refine (hOp _ hqB).mpr fun G hG hvG ↦ ?_
  have e := (truth_eq hG (M.model.trans B.B_mem hqB) (M.model.trans B.B_mem hfB)
    (B.B_names _ hqB) (B.B_names _ hfB)).mpr ⟨_, hvG, he⟩
  have h := (hOp _ hfB).mp (entry_le hw hξ hxf) G hG hvG
  rw [val_opairName hG.one_mem] at h ⊢
  rwa [e]

/-- The function `p ↦ pad o C b p` on a set of conditions. -/
private theorem definable_pad (ho : o ∈ M.carrier) (hC : C ∈ M.carrier) (hb : b ∈ M.carrier) :
    Definable2 M.carrier (fun p y ↦ y = pad o C b p) := by
  let T := restrict o C
  let A (p z : ZFSet.{u}) := ∃ ξ τ, z = ZFSet.pair ξ τ ∧ ξ ∉ b ∧ ξ ∉ dom p
  have hT := restrict_mem ho hC
  have ha : Definable2 M.carrier A :=
    ((PureDelta0.bex_pair 1 ((PureDelta0.mem 1 4).not.and
      (PureDelta0.mem_dom 1 2).not)).toDefinable2 (M := M.carrier) [b] (by simp [hb])).of_iff
        fun _ _ ↦ Iff.rfl
  have h : Definable2 M.carrier fun p y ↦ p ⊆ y ∧
      (∀ z ∈ y, z ∈ p ∨ z ∈ T ∧ A p z) ∧ ∀ z ∈ T, A p z → z ∈ y := by
    change T ∈ M.carrier at hT
    zfdef [ha]
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h₁, h₂, h₃⟩ ↦ ZFSet.ext fun z ↦ ?_, fun e ↦ ?_⟩
  · rw [pad, ZFSet.mem_union, ZFSet.mem_sep]
    exact ⟨h₂ z, fun h ↦ h.elim (fun hz ↦ h₁ hz) fun hz ↦ h₃ z hz.1 hz.2⟩
  · rw [e]
    exact ⟨fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz),
      fun _ hz ↦ (ZFSet.mem_union.mp hz).imp_right ZFSet.mem_sep.mp,
      fun _ hz hu ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hz, hu⟩))⟩

/-- **Mixing.** Conditions from a countable set `Y`, given densely below the condition `s` of the
stage `b`, are combined to one condition with the initial segment `s`. -/
theorem exists_mix (ho : TopName S o) (hb : b ∈ insert κ κ) (hs : s ∈ (full S).P)
    (hsb : dom s ⊆ b) (hC : C ∈ M.carrier) (hCκ : C ⊆ κ) (hCc : IsCountableIn M.carrier C)
    (hY : Y ∈ M.carrier) (hYc : IsCountableIn M.carrier Y)
    (hYP : ∀ e ∈ Y, e ∈ (full S).P ∧ dom e ⊆ C)
    {Φ : ZFSet.{u} → ZFSet.{u} → Prop} (hΦ : Definable2 M.carrier Φ)
    (hd : ∀ t, (full S).Le t s → dom t ⊆ b → ∃ t', (full S).Le t' t ∧ dom t' ⊆ b ∧
      ∃ e ∈ Y, Φ t' e ∧ (full S).Le t' (restrict e b)) :
    ∃ q ∈ (full S).P, restrict q b = s ∧ dom q ⊆ b ∪ C ∧ (∀ x ∈ C, x ∉ b → x ∈ dom q) ∧
      ∀ t, (full S).Le t s → dom t ⊆ b → ∃ t' a, (full S).Le t' t ∧ dom t' ⊆ b ∧
        (full S).Le t' a ∧ ∃ e ∈ Y, Φ a e ∧ (full S).Le t' (restrict e b) ∧
          (∀ v, (full S).Le v q → (full S).Le (restrict v b) t' → (full S).Le v e) ∧
          ∀ w, (full S).Le w e → (full S).Le (restrict w b) t' →
            (∀ x ∈ C, x ∉ b → x ∈ dom w) → (full S).Le w q := by
  have ht := M.model.trans
  have hbM := csIter_mem_M S hb
  set P := csIterPoset M S hb with hP
  have hsP : s ∈ P.P := (mem_stage hb).mpr ⟨hs, hsb⟩
  have hPm {x} : x ∈ P.P ↔ x ∈ (full S).P ∧ dom x ⊆ b := mem_stage hb
  have hPl {x y} (h : P.Le x y) : (full S).Le x y :=
    (le_stage hb (hPm.mp h.mem_left).2 (hPm.mp h.mem_right).2).mp h
  let R (t e : ZFSet.{u}) := Φ t e ∧ (full S).Le t (restrict e b)
  have hR : Definable2 M.carrier R := hΦ.and
    (((pureDelta0_le_restrict 2 0 1 3).toDefinable2 (M := M.carrier) [(full S).le, b] (by
      simp [(full S).le_mem, hbM])).of_iff fun _ _ ↦ Iff.rfl)
  let W := ZFSet.sep (fun t ↦ P.Le t s ∧ ∃ e ∈ Y, R t e) P.P
  have hW : W ∈ M.carrier := by
    have h₁ : Definable1 M.carrier (fun t ↦ P.Le t s) :=
      ((P.delta0_le 1 0).spec (ht P.P_mem hsP)).toDefinable.of_iff fun _ _ ↦ Iff.rfl
    have h₂ : Definable1 M.carrier (fun t ↦ ∃ e ∈ Y, R t e) :=
      DefinablePred.bex_const ht hY (hR.reindex (fun | 0 => 1 | _ => 0))
    exact sep_mem_of_definable (P := fun t ↦ P.Le t s ∧ ∃ e ∈ Y, R t e) (h₁.and h₂) P.P_mem
  obtain ⟨A, hAI, hAW, hAm⟩ := exists_max_antichain_in_subset P hW ZFSet.sep_subset
  obtain ⟨hA, hAa⟩ := (mem_antichainsIn P).mp hAI
  have hAe (a) (ha : a ∈ A) : P.Le a s ∧ ∃ e ∈ Y, R a e := (ZFSet.mem_sep.mp (hAW ha)).2
  have hpad (e) (he : e ∈ Y) := pad_le ho hC hCκ hCc hb (hYP e he).1
  -- the padded conditions
  have hpd := definable_pad ho.mem hC hbM
  obtain ⟨Y', hY', hYm⟩ := replacement_of_definable hpd hY fun e he ↦
    ⟨_, ⟨ht (full S).P_mem (hpad e he).mem_left, rfl⟩, fun _ h ↦ h.2⟩
  have hY'm (y) : y ∈ Y' ↔ ∃ e ∈ Y, y = pad o C b e := by
    rw [hYm]
    exact ⟨And.right, fun ⟨e, he, h⟩ ↦
      ⟨h ▸ ht (full S).P_mem (hpad e he).mem_left, e, he, h⟩⟩
  have hY'c : IsCountableIn M.carrier Y' := by
    refine isCountableIn_of_hasSurjectionIn hY' hY ⟨_, pairSep_mem hpd hY hY', ⟨fun z hz ↦ ?_,
      fun e he ↦ ⟨_, pair_mem_pairSep.mpr ⟨he, (hY'm _).mpr ⟨e, he, rfl⟩, rfl⟩,
        fun y hy ↦ (pair_mem_pairSep.mp hy).2.2⟩⟩, fun y hy ↦ ?_⟩ hYc
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · obtain ⟨e, he, rfl⟩ := (hY'm y).mp hy
      exact ⟨e, he, pair_mem_pairSep.mpr ⟨he, hy, rfl⟩⟩
  let R' (a y : ZFSet.{u}) := ∃ e ∈ Y, R a e ∧ y = pad o C b e
  have hR' : Definable2 M.carrier R' := DefinablePred.bex_const ht hY
    ((hR.reindex (fun | 0 => 1 | _ => 0)).and (hpd.reindex (fun | 0 => 0 | _ => 2)))
  obtain ⟨f, hf, hff, hfR⟩ := Singular.select_rel hA hY' hR' fun a ha ↦ by
    obtain ⟨e, he, h⟩ := (hAe a ha).2
    exact ⟨_, (hY'm _).mpr ⟨e, he, rfl⟩, e, he, h, rfl⟩
  have hfa (a) (ha : a ∈ A) : ∃ e ∈ Y, R a e ∧ apply f a = pad o C b e :=
    hfR a _ (pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ ha))
  have hdf (e) (he : e ∈ Y) (x) : x ∈ dom (pad o C b e) ↔ x ∈ dom e ∨ (x ∈ C ∧ x ∉ b) :=
    mem_dom_pad.trans (or_congr_right (and_congr_right fun hx ↦
      ⟨And.left, fun h ↦ ⟨h, ho.dom_subset (hCκ hx)⟩⟩))
  have H : CSIterMix.Data S hb (ZFSet.mem_insert κ κ) s A f := by
    refine ⟨stage_subset S hb, hsP, hA, isCountableIn_of_subset (ran_mem hf) hY' ?_ hY'c, hAa,
      fun t hts ↦ ?_, hf, ⟨fun z hz ↦ ?_, hff.2⟩, fun a ha ↦ ?_⟩
    · intro y hy
      obtain ⟨a, h⟩ := mem_ran.mp hy
      exact (ZFSet.pair_mem_prod.mp (hff.1 h)).2
    · obtain ⟨t', h₁, h₂, e, he, h₃, h₄⟩ := hd t (hPl hts) (hPm.mp hts.mem_left).2
      have h₁' := (le_stage hb h₂ (hPm.mp hts.mem_left).2).mpr h₁
      obtain ⟨a, ha, w, hw, hwt, hwa⟩ := hAm t' (ZFSet.mem_sep.mpr
        ⟨h₁'.mem_left, h₁'.trans hts, e, he, h₃, h₄⟩)
      exact ⟨a, ha, w, hw, hwt.trans h₁', hwa⟩
    · obtain ⟨a, ha, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      obtain ⟨e, he, rfl⟩ := (hY'm y).mp hy
      exact ZFSet.pair_mem_prod.mpr ⟨ha, (hpad e he).mem_left⟩
    · obtain ⟨e, he, ⟨-, h⟩, h'⟩ := hfa a ha
      rw [h', restrict_pad]
      exact (le_stage hb (hPm.mp (hAa.1 ha)).2 dom_restrict_subset).mpr h
  obtain ⟨q₀, Q₀⟩ := H.exists_selected
  have hfD (a) (ha : a ∈ A) (x) : x ∈ dom (apply f a) ↔ x ∈ C ∧ (x ∈ b → x ∈ dom (apply f a)) := by
    obtain ⟨e, he, -, h'⟩ := hfa a ha
    rw [h', hdf e he]
    have := @(hYP e he).2 x
    tauto
  have Q := selected_trim (hb := hb) (fun a ha x hx ↦ ((hfD a ha x).mp hx).1) hC Q₀
  have hq := H.valid Q
  refine ⟨_, hq, Q.res, dom_restrict_subset, fun x hx hxb ↦ ?_, fun t hts htb ↦ ?_⟩
  · obtain ⟨a, ha, -⟩ := H.hd s (.refl hsP)
    exact Q.tail a ha x ((hfD a ha x).mpr ⟨hx, fun h ↦ (hxb h).elim⟩) hxb
  · obtain ⟨a, ha, t', ht', ht't, ht'a⟩ := H.hd t ((le_stage hb htb hsb).mpr hts)
    obtain ⟨e, he, ⟨hΦe, hae⟩, h'⟩ := hfa a ha
    have ht'd := (hPm.mp ht').2
    refine ⟨t', a, hPl ht't, ht'd, hPl ht'a, e, he, hΦe, (hPl ht'a).trans hae,
      fun v hv hvt ↦ ?_, fun w hw hwt hwC ↦ ?_⟩
    · have := H.below_branch Q hv ha ((le_stage hb dom_restrict_subset
        (hPm.mp (hAa.1 ha)).2).mpr (hvt.trans (hPl ht'a)))
      rw [h'] at this
      exact this.trans (hpad e he)
    · refine below_mixture H Q hq ha (hAe a ha).1 (fun x hx ↦ ?_)
        (h' ▸ le_pad ho hC hCκ hCc hb hw hwC) (hwt.trans (hPl ht'a))
      rcases ZFSet.mem_union.mp (dom_restrict_subset hx) with h | h
      · exact ZFSet.mem_union.mpr (.inl h)
      · by_cases hxb : x ∈ b
        · exact ZFSet.mem_union.mpr (.inl hxb)
        · exact ZFSet.mem_union.mpr (.inr ((hfD a ha x).mpr ⟨h, fun h ↦ (hxb h).elim⟩))

end TopologyByExample.Forcing.NoNewReals
