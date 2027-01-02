/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductDecide

/-!
# Rows of a condition dominate named functions

Let `D n` be a family of conditions which gives the value at `n` of a function in the product of
the cardinals `L n`. Every condition has a direct extension with a row `β < l` which exceeds
the function at each new level. By fusion, the value at a level is decided by a one step
extension. By normality, it is then the entry of a fixed row. The rows of a condition are
bounded in `l`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel CaptureHorizontal

namespace Setup

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S : Setup V} {D p q r s α β j ξ : ZFSet.{u}}

/-- The row `β` exceeds the functions given by `D` at all new levels below `q`. -/
def Dom (S : Setup V) (D q β : ZFSet.{u}) : Prop :=
  β ∈ dd (fn q) ∧ (∀ y ∈ lg q, β ∈ y) ∧ ∀ r ∈ S.conds, S.Ext r q → ∀ j ∈ ln r, j ∉ ln q →
    ∀ ξ ∈ vl (fn r) S.l j, ZFSet.pair r ξ ∈ apply D j → ξ ∈ vl (fn r) β j

/-- A new row at almost all points. -/
theorem IsCond.exists_row (hp : S.IsCond p) (hα : α ∈ S.Λ) {φ : ZFSet.{u} → Prop}
    (h : Ae S.U φ) :
    ∃ q, S.IsCond q ∧ Dir q p ∧ α ∈ dd (fn q) ∧ ∀ y ∈ lg q, α ∈ y ∧ φ y := by
  obtain ⟨F', hF', hs, hαF⟩ := hp.valid.tab.exists_row hα
  obtain ⟨A', -, hv, hd⟩ := hp.valid.enlarge hF' hs hp.valid.large
  rw [← hp.code] at hd
  obtain ⟨q, hq, hqd, -, hf, hy⟩ := (isCond_cd.2 hv).shrink (S.base.and (S.base.ae_mem hα) h)
  rw [fn_cd] at hf
  exact ⟨q, hq, hqd.trans hd, hf ▸ hαF, hy⟩

/-- Each condition has a direct extension with a row exceeding a given function. -/
theorem exists_dominating (hD : D ∈ V) (hfam : ∀ j ∈ ZFSet.omega, S.Fam (apply D j))
    (hp : S.IsCond p) : ∃ q, S.IsCond q ∧ Dir q p ∧ ∃ β ∈ S.l, S.Dom D q β := by
  have hc := S.conds_mem
  have hext := S.definable_ext
  have hstep := S.definable_step
  have hk := S.kV
  -- the value at the last level is decided
  let K₁ (r : ZFSet.{u}) : Prop := ∀ j ∈ ln r, ln r = insert j j →
    ∃ ξ ∈ vl (fn r) S.l j, S.Only (apply D j) (vl (fn r) S.l j) r ξ
  have hK₁ : Definable1 V K₁ := by unfold K₁ Only; zfdef [hext]
  have hdir {p q j : ZFSet.{u}} (hp : S.IsCond p) (hq : S.IsCond q) (h : Dir q p)
      (hj : j ∈ ZFSet.omega) : vl (fn q) S.l j = vl (fn p) S.l j :=
    ((hp.valid.tab.sub_iff hq.valid.tab).1 h.fn).2 _ hp.valid.tab.lmem j hj
  obtain ⟨q₁, hq₁, hqp₁, h₁⟩ := exists_decide (sep_mem_of_definable hK₁ hc)
    (fun p hp q hq hqp ↦ by
      obtain ⟨hp, h⟩ := ZFSet.mem_sep.1 hp
      have hp := mem_conds.1 hp
      refine ZFSet.mem_sep.2 ⟨mem_conds.2 hq, fun j hj hl ↦ ?_⟩
      rw [hdir hp hq hqp (hq.len_sub hj)]
      obtain ⟨ξ, hξ, h⟩ := h j (hqp.len ▸ hj) (hqp.len ▸ hl)
      exact ⟨ξ, hξ, h.mono (hqp.ext hq hp)⟩) hp
  have h₁ {r : ZFSet.{u}} (hr : S.IsCond r) (hrq : S.Ext r q₁) : K₁ r := by
    refine (ZFSet.mem_sep.1 (h₁ r hr hrq ?_)).2
    by_cases hl : ∃ j ∈ ln r, ln r = insert j j
    · obtain ⟨j, hj, hl⟩ := hl
      have hjw := hr.len_sub hj
      have hμ := vl_mem hr.valid.tab.func hr.valid.tab.lmem hjw
      have h0 : ∅ ∈ vl (fn r) S.l j := (hr.valid.unc j hj).1.2.1 ZFSet.omega_zero
      obtain ⟨s, hs, hsr, ξ, hξ, h⟩ := (hfam j hjw).prikry hμ h0 hr
      refine ⟨s, ZFSet.mem_sep.2 ⟨mem_conds.2 hs, fun i hi hli ↦ ?_⟩, hs, hsr⟩
      have : i = j := by
        have e : (insert i i : ZFSet.{u}) = insert j j := hli.symm.trans (hsr.len.trans hl)
        have hi' : i ∈ (insert j j : ZFSet.{u}) := e ▸ ZFSet.mem_insert _ _
        have hj' : j ∈ (insert i i : ZFSet.{u}) := e ▸ ZFSet.mem_insert _ _
        rcases ZFSet.mem_insert_iff.1 hi' with h | h
        · exact h
        · exact (ZFSet.mem_insert_iff.1 hj').elim Eq.symm fun h' ↦ (ZFSet.mem_asymm h h').elim
      subst this
      rw [hdir hr hs hsr hjw]
      exact ⟨ξ, hξ, h⟩
    · exact ⟨r, ZFSet.mem_sep.2 ⟨mem_conds.2 hr, fun j hj h ↦ (hl ⟨j, hj, h⟩).elim⟩, hr, .refl _⟩
  -- the value is the entry of a row
  let K₂ (s : ZFSet.{u}) : Prop := ∃ β ∈ S.l, β ∈ dd (fn s) ∧ (∀ y ∈ lg s, β ∈ y) ∧
    ∀ r ∈ S.conds, S.Ext r s → ln s ∈ ln r → ∀ ξ ∈ vl (fn r) S.l (ln s),
      ZFSet.pair r ξ ∈ apply D (ln s) → ξ = vl (fn r) β (ln s)
  have hK₂ : Definable1 V K₂ := by unfold K₂; zfdef [hext]
  obtain ⟨q₂, hq₂, hqq₂, h₂⟩ := exists_decide (sep_mem_of_definable hK₂ hc)
    (fun p hp q hq hqp ↦ by
      obtain ⟨hp, β, hβ, h1, h2, h3⟩ := ZFSet.mem_sep.1 hp
      have hp := mem_conds.1 hp
      have he := hqp.ext hq hp
      refine ZFSet.mem_sep.2 ⟨mem_conds.2 hq, β, hβ, he.dom h1, fun y hy ↦ h2 y (hqp.sub hy), ?_⟩
      rw [hqp.len]
      exact fun r hr hrq ↦ h3 r hr (hrq.trans he (mem_conds.1 hr).len_sub)) hq₁
  have hqe₂ := hqq₂.ext hq₂ hq₁
  have h₂ {s : ZFSet.{u}} (hs : S.IsCond s) (hsq : S.Ext s q₂) : K₂ s := by
    refine (ZFSet.mem_sep.1 (h₂ s hs hsq ?_)).2
    have hsV := trans hc (mem_conds.2 hs)
    have hjw := hs.valid.nat
    have hlV := S.lV
    have hd : Definable2 V fun z y ↦ ∃ t ∈ S.conds, S.Step s y t ∧
        S.Only (apply D (ln s)) (ot S.T y S.l) t z := by
      unfold Only ot
      have hT := S.TV
      zfdef [hstep, hext]
    have hrep : Ae S.U fun y ↦ ∃ z ∈ ot S.T y S.l, ∃ t ∈ S.conds, S.Step s y t ∧
        S.Only (apply D (ln s)) (ot S.T y S.l) t z := by
      refine ⟨_, hs.valid.large, fun y hy ↦ ?_⟩
      obtain ⟨t, ht⟩ := hs.exists_step hy
      obtain ⟨ξ, hξ, h⟩ := h₁ ht.cond (ht.ext.trans (hsq.trans hqe₂ hs.len_sub) ht.cond.len_sub)
        (ln s) (ht.len ▸ ZFSet.mem_insert _ _) ht.len
      rw [(ht.new _ hs.valid.tab.lmem).1 (hs.valid.good y hy).2.2.2.1] at hξ h
      exact ⟨ξ, hξ, t, mem_conds.2 ht.cond, ht, h⟩
    obtain ⟨β, hβ, hae⟩ := S.base.ae_rep S.types S.lmem hd hrep
    obtain ⟨s', hs', hss, hβs, hy⟩ := hs.exists_row (S.base.ord.isTransitive _ S.lmem hβ) hae
    refine ⟨s', ZFSet.mem_sep.2 ⟨mem_conds.2 hs', β, hβ, hβs, fun y h ↦ (hy y h).1, ?_⟩, hs', hss⟩
    rw [hss.len]
    intro r hr hrs hlr ξ hξ h
    have hr' := mem_conds.1 hr
    obtain ⟨y, hyl, -, e1, e2, hb⟩ := hrs.exists_below hr' hs' hs hss hlr
    obtain ⟨hβy, -, t, -, ht, ho⟩ := hy y hyl
    rw [e2 β hβs hβy]
    exact ho r hr (hb t ht) ξ (e1 ▸ hξ) h
  -- a bound for the rows
  have hdV := dom_mem (dom_mem hq₂.valid.tab.mem)
  have hlω : ZFSet.omega ∈ S.l := S.reg.1.1.mem_trans S.base.omega S.above
  obtain ⟨b, hb, hbd⟩ := exists_bound_lt_of_regular S.lV S.reg hlω (inter_mem hdV S.lV)
    (fun _ h ↦ (ZFSet.mem_inter.1 h).2) ⟨S.κ, S.above, hasInjectionIn_trans
      (inter_mem hdV S.lV) hdV hk (hasInjectionIn_of_subset (inter_mem hdV S.lV)
        fun _ h ↦ (ZFSet.mem_inter.1 h).1) hq₂.valid.tab.size⟩
  have hbΛ := S.base.ord.isTransitive _ S.lmem hb
  obtain ⟨q₃, hq₃, hqq₃, hbq, hby⟩ := hq₂.exists_row hbΛ (φ := fun _ ↦ True)
    (S.base.all fun _ _ ↦ trivial)
  have hqe₃ := hqq₃.ext hq₃ hq₂
  refine ⟨q₃, hq₃, hqq₃.trans (hqq₂.trans hqp₁), b, hb, hbq, fun y hy ↦ (hby y hy).1, ?_⟩
  intro r hr hrq j hj hjq ξ hξ h
  have hr := mem_conds.1 hr
  have hrq₂ := hrq.trans hqe₃ hr.len_sub
  have hjw := hr.len_sub hj
  have hjo := isOrdinal_omega.mem hjw
  have hqj : ln q₂ ⊆ j := by
    rcases (isOrdinal_omega.mem hq₂.valid.nat).mem_or_subset hjo with h | h
    · exact hjo.isTransitive _ h
    · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hq₂.valid.nat) hjo with
        h' | h' | h'
      · exact hjo.isTransitive _ h'
      · exact h' ▸ fun _ h ↦ h
      · exact (hjq (hqq₃.len ▸ h')).elim
  obtain ⟨s, hs, hrs, hsq, hsl, hsd⟩ := hrq₂.interpolate hr hq₂ hjw hqj
    ((isOrdinal_omega.mem hr.valid.nat).isTransitive _ hj)
  obtain ⟨β, hβ, hβs, hβy, hdec⟩ := h₂ hs hsq
  have hdec := hdec r (mem_conds.2 hr) hrs (hsl ▸ hj)
  rw [hsl] at hdec
  have hξβ := hdec ξ hξ h
  rw [hsd] at hβs
  -- the points of `r` at the level `j` over `s` and over `q₃` agree on the rows of `q₂`
  obtain ⟨x', hx', e1, -, -⟩ := hrs.exists_point hs hj (hsl ▸ ZFSet.mem_irrefl _)
  obtain ⟨x, hx, e2, -, e3⟩ := hrq.exists_point hq₃ hj hjq
  obtain ⟨e, he, -, -, het⟩ := hq₂.valid.trace
  have hβx : β ∈ x := by
    obtain ⟨ζ, hζ, hζx, hβe⟩ := (het x' (hsq.sub hx') β hβs).1 (hβy x' hx')
    have : ζ ∈ x ∩ S.κ := by
      rw [← e2, e1]
      exact ZFSet.mem_inter.2 ⟨hζx, hζ⟩
    exact (het x (hqq₃.sub hx) β hβs).2 ⟨ζ, hζ, (ZFSet.mem_inter.1 this).1, hβe⟩
  rw [hξβ, (e3 β (hqe₃.dom hβs)).1 hβx, (e3 b hbq).1 (hby x hx).1]
  exact S.types.ot_lt (hq₃.valid.idx hx) hbΛ hβx (hbd β (ZFSet.mem_inter.2 ⟨hβs, hβ⟩))

end Setup

end TopologyByExample.Forcing.ProductModel
