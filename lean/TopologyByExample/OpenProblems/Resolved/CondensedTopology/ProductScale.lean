/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductDominate
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitProducts

/-!
# The scale added by the forcing with small tables

In the generic extension the row of `l` is an increasing sequence of regular cardinals `L n`
below `κ`, and the other rows form an increasing and cofinal sequence of length `l` in their
product, modulo finite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel CaptureHorizontal OpenSplit

namespace Setup

section Ground

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S : Setup V} {H : Set ZFSet.{u}}
  {p q α n : ZFSet.{u}}

/-- Conditions have arbitrarily long extensions. -/
theorem IsCond.exists_long (hp : S.IsCond p) (k : ℕ) :
    ∃ q, S.IsCond q ∧ S.Ext q p ∧ zfNat k ⊆ ln q := by
  induction k with
  | zero => exact ⟨p, hp, .refl _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  | succ k ih =>
    obtain ⟨q, hq, hqp, hk⟩ := ih
    obtain ⟨y, hy⟩ := S.base.normal.nonempty_of_mem hq.valid.large
    obtain ⟨t, ht⟩ := hq.exists_step hy
    refine ⟨t, ht.cond, ht.ext.trans hqp ht.cond.len_sub, fun x hx ↦ ?_⟩
    rw [ht.len]
    rcases ZFSet.mem_insert_iff.1 hx with rfl | hx
    · rcases (isOrdinal_omega.mem (zfNat_mem_omega k)).mem_or_subset
        (isOrdinal_omega.mem hq.valid.nat) with h | h
      · exact ZFSet.mem_insert_of_mem _ h
      · have : zfNat k = ln q := ZFSet.ext fun z ↦ ⟨fun h ↦ hk h, fun h' ↦ h h'⟩
        exact this ▸ ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _ (hk hx)

/-- Some condition in the generic filter gives the entry of a row at a level. -/
theorem gen_entry (hH : IsGeneric S.poset H) (hα : α ∈ S.Λ) (hn : n ∈ ZFSet.omega) :
    ∃ p ∈ H, S.IsCond p ∧ α ∈ dd (fn p) ∧ n ∈ ln p := by
  have hαV := trans S.LV hα
  have hnV : n ∈ V := trans omega_mem hn
  obtain ⟨p, hp, hc⟩ := gen_cond hH
  obtain ⟨q, hq, hqc, -, h⟩ := gen_meets hH hp hc (Q := fun q ↦ α ∈ dd (fn q) ∧ n ∈ ln q)
    (by zfdef) fun q hq _ ↦ by
      obtain ⟨r, hr, hrq, h, -⟩ := hq.exists_row hα (φ := fun _ ↦ True)
        (S.base.all fun _ _ ↦ trivial)
      obtain ⟨k, rfl⟩ := mem_omega_iff.1 hn
      obtain ⟨t, ht, htr, hk⟩ := hr.exists_long (k + 1)
      exact ⟨t, ht, htr.trans (hrq.ext hr hq) ht.len_sub, htr.dom h, hk (ZFSet.mem_insert _ _)⟩
  exact ⟨q, hq, hqc, h⟩

/-- Conditions in the generic filter agree on their entries. -/
theorem gen_agree (hH : IsGeneric S.poset H) (hp : p ∈ H) (hq : q ∈ H) (hpc : S.IsCond p)
    (hqc : S.IsCond q) (h1 : α ∈ dd (fn p)) (h2 : α ∈ dd (fn q)) (h3 : n ∈ ln p)
    (h4 : n ∈ ln q) : vl (fn p) α n = vl (fn q) α n := by
  obtain ⟨r, -, -, hrp, hrq⟩ := gen_directed hH hp hq hpc hqc
  rw [← hrp.out α h1 n (hpc.len_sub h3) (.inl h3), hrq.out α h2 n (hpc.len_sub h3) (.inl h4)]

/-- The generic filter has a condition with a given row at almost all points. -/
theorem gen_row (hH : IsGeneric S.poset H) (hα : α ∈ S.Λ) :
    ∃ p ∈ H, S.IsCond p ∧ α ∈ dd (fn p) ∧ ∀ y ∈ lg p, α ∈ y := by
  have hαV := trans S.LV hα
  obtain ⟨p, hp, hc⟩ := gen_cond hH
  obtain ⟨q, hq, hqc, -, h⟩ := gen_meets hH hp hc
    (Q := fun q ↦ α ∈ dd (fn q) ∧ ∀ y ∈ lg q, α ∈ y) (by zfdef) fun q hq _ ↦ by
      obtain ⟨r, hr, hrq, h, h'⟩ := hq.exists_row hα (φ := fun _ ↦ True)
        (S.base.all fun _ _ ↦ trivial)
      exact ⟨r, hr, hrq.ext hr hq, h, fun y hy ↦ (h' y hy).1⟩
  exact ⟨q, hq, hqc, h⟩

/-- Rows increase at the new levels. -/
theorem entry_lt {β j : ZFSet.{u}} (hp : S.IsCond p) (h : S.Ext q p)
    (hj : j ∈ ln q) (hjp : j ∉ ln p) (hβ : β ∈ S.Λ) (hαβ : α ∈ β) (h1 : α ∈ dd (fn p))
    (h2 : β ∈ dd (fn p)) (h3 : ∀ y ∈ lg p, α ∈ y) (h4 : ∀ y ∈ lg p, β ∈ y) :
    vl (fn q) α j ∈ vl (fn q) β j := by
  obtain ⟨x, hx, -, -, h5⟩ := h.exists_point hp hj hjp
  rw [(h5 α h1).1 (h3 x hx), (h5 β h2).1 (h4 x hx)]
  exact S.types.ot_lt (hp.valid.idx hx) hβ (h3 x hx) hαβ

end Ground

variable {M : CTM.{u}} {S : Setup M.carrier} {H : Set ZFSet.{u}}

/-- **The generic scale.** -/
theorem exists_scale (hH : IsGeneric S.poset H) :
    ∃ L ∈ (M.extend S.poset hH).carrier, ∃ s, ZFSet.IsFunc ZFSet.omega S.κ L ∧
      (∀ n ∈ ZFSet.omega, IsRegularUncountableIn M.carrier (apply L n)) ∧
      (∀ n ∈ ZFSet.omega, ∀ m ∈ n, apply L m ∈ apply L n) ∧
      ∀ κ', S.κ ⊆ κ' → ScaleIn (M.extend S.poset hH).carrier κ' L S.l s := by
  have hsub : M.carrier ⊆ (M.extend S.poset hH).carrier :=
    subset_genericExtension S.poset hH.one_mem
  have hκN := hsub S.kV
  have hlN := hsub S.lV
  have hcN := hsub S.conds_mem
  have hhN : genericSet S.poset H ∈ (M.extend S.poset hH).carrier :=
    genericSet_mem_genericExtension _ hH.toIsFilter
  have hhm {p : ZFSet.{u}} : p ∈ genericSet S.poset H ↔ p ∈ H := mem_genericSet hH.subset
  -- the sequence of cardinals
  obtain ⟨L, hL, hLf, hLs⟩ := exists_selector_of_definable
    (M := (M.extend S.poset hH).carrier) omega_mem hκN
    (P := fun n y ↦ ∃ p ∈ genericSet S.poset H, p ∈ S.conds ∧ n ∈ ln p ∧ y = vl (fn p) S.l n)
    (by zfdef) fun n hn ↦ by
      obtain ⟨p, hp, hpc, h1, h2⟩ := gen_entry hH S.lmem hn
      exact ⟨_, vl_mem hpc.valid.tab.func h1 hn, p, hhm.2 hp, mem_conds.2 hpc, h2, rfl⟩
  have hLv {p n : ZFSet.{u}} (hp : p ∈ H) (hpc : S.IsCond p) (hn : n ∈ ln p) :
      apply L n = vl (fn p) S.l n := by
    obtain ⟨q, hq, hqc, hnq, h⟩ := hLs n (hpc.len_sub hn)
    have hqc := mem_conds.1 hqc
    rw [h]
    exact gen_agree hH (hhm.1 hq) hp hqc hpc hqc.valid.tab.lmem hpc.valid.tab.lmem hnq hn
  have hreg (n) (hn : n ∈ ZFSet.omega) : IsRegularUncountableIn M.carrier (apply L n) := by
    obtain ⟨p, hp, hpc, -, h2⟩ := gen_entry hH S.lmem hn
    rw [hLv hp hpc h2]
    exact hpc.valid.unc n h2
  -- the array
  obtain ⟨s, hs, hsf, hss⟩ := exists_selector_of_definable
    (M := (M.extend S.poset hH).carrier) (prod_mem hlN omega_mem) hκN
    (P := fun w y ↦ ∃ p ∈ genericSet S.poset H, p ∈ S.conds ∧ fst w ∈ dd (fn p) ∧
      snd w ∈ ln p ∧ (vl (fn p) (fst w) (snd w) ∈ apply L (snd w) →
        y = vl (fn p) (fst w) (snd w)) ∧
      (vl (fn p) (fst w) (snd w) ∉ apply L (snd w) → y = ∅)) (by zfdef) fun w hw ↦ by
      obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.1 hw
      obtain ⟨p, hp, hpc, h1, h2⟩ := gen_entry hH (S.base.ord.isTransitive _ S.lmem hα) hn
      simp only [fst_pair, snd_pair]
      by_cases h : vl (fn p) α n ∈ apply L n
      · exact ⟨_, vl_mem hpc.valid.tab.func h1 hn, p, hhm.2 hp, mem_conds.2 hpc, h1, h2,
          fun _ ↦ rfl, fun h' ↦ (h' h).elim⟩
      · exact ⟨∅, S.wk ZFSet.omega_zero, p, hhm.2 hp, mem_conds.2 hpc, h1, h2,
          fun h' ↦ (h h').elim, fun _ ↦ rfl⟩
  have hsv {p α n : ZFSet.{u}} (hα : α ∈ S.l) (hp : p ∈ H) (hpc : S.IsCond p)
      (h1 : α ∈ dd (fn p)) (h2 : n ∈ ln p) (h : vl (fn p) α n ∈ vl (fn p) S.l n) :
      apply s (ZFSet.pair α n) = vl (fn p) α n := by
    obtain ⟨q, hq, hqc, h3, h4, h5, -⟩ := hss _ (ZFSet.pair_mem_prod.2 ⟨hα, hpc.len_sub h2⟩)
    simp only [fst_pair, snd_pair] at h3 h4 h5
    have he := gen_agree hH (hhm.1 hq) hp (mem_conds.1 hqc) hpc h3 h1 h4 h2
    rw [he, hLv hp hpc h2] at h5
    exact h5 h
  refine ⟨L, hL, s, hLf, hreg, fun n hn m hm ↦ ?_, fun κ' hκ' ↦ ⟨hs, isFunc_mono hsf hκ',
    fun α hα n hn ↦ ?_, fun β hβ α hα ↦ ?_, fun f hf hff hfl ↦ ?_⟩⟩
  · obtain ⟨p, hp, hpc, -, h2⟩ := gen_entry hH S.lmem hn
    have hm' := (isOrdinal_omega.mem hpc.valid.nat).isTransitive _ h2 hm
    rw [hLv hp hpc h2, hLv hp hpc hm']
    exact (S.kO.mem (vl_mem hpc.valid.tab.func hpc.valid.tab.lmem hn)).isTransitive _
      (hpc.valid.lift n h2) (hpc.valid.inc n h2 m hm)
  · obtain ⟨p, hp, hpc, h1, h2, h3, h4⟩ := hss _ (ZFSet.pair_mem_prod.2 ⟨hα, hn⟩)
    simp only [fst_pair, snd_pair] at h1 h2 h3 h4
    by_cases h : vl (fn p) α n ∈ apply L n
    · exact (h3 h).symm ▸ h
    · exact (h4 h).symm ▸ (hreg n hn).1.2.1 ZFSet.omega_zero
  · have hα' := S.reg.1.1.isTransitive _ hβ hα
    have hl {α : ZFSet.{u}} (h : α ∈ S.l) := S.base.ord.isTransitive _ S.lmem h
    obtain ⟨p, hp, hpc, h1, h2⟩ := gen_row hH (hl hβ)
    obtain ⟨q, hq, hqc, h3, h4⟩ := gen_row hH (hl hα')
    obtain ⟨r, hr, hrc, hrp, hrq⟩ := gen_directed hH hp hq hpc hqc
    refine ⟨ln r, hrc.valid.nat, fun n hn hrn ↦ ?_⟩
    obtain ⟨t, ht, htc, -, hnt⟩ := gen_entry hH S.lmem hn
    obtain ⟨u, hu, huc, hut, hur⟩ := gen_directed hH ht hr htc hrc
    have hnu := hut.len hnt
    have hnr : n ∉ ln r := fun h ↦ ZFSet.mem_asymm h hrn
    have e1 := entry_lt hrc hur hnu hnr S.lmem hβ (hrp.dom h1) hrc.valid.tab.lmem
      (fun y hy ↦ h2 y (hrp.sub hy)) fun y hy ↦ (hrc.valid.good y hy).2.2.2.1
    have e2 := entry_lt hrc hur hnu hnr S.lmem hα' (hrq.dom h3) hrc.valid.tab.lmem
      (fun y hy ↦ h4 y (hrq.sub hy)) fun y hy ↦ (hrc.valid.good y hy).2.2.2.1
    rw [hsv hβ hu huc (hur.dom (hrp.dom h1)) hnu e1, hsv hα' hu huc (hur.dom (hrq.dom h3)) hnu e2]
    exact entry_lt hrc hur hnu hnr (hl hβ) hα (hrq.dom h3) (hrp.dom h1)
      (fun y hy ↦ h4 y (hrq.sub hy)) fun y hy ↦ h2 y (hrp.sub hy)
  · have hff' : ZFSet.IsFunc ZFSet.omega S.κ f := by
      refine isFunc_of_apply_mem (isFunction_of_isFunc hff) (dom_eq_of_isFunc hff) fun n hn ↦ ?_
      exact S.kO.isTransitive _ (apply_mem_codomain hLf hn) (hfl n hn)
    obtain ⟨D, hD, -, -, hDx⟩ := exists_fams hH omega_mem S.kV hf hff'
    have hext := S.definable_ext
    have hc := S.conds_mem
    obtain ⟨p₀, hp₀, hc₀⟩ := gen_cond hH
    obtain ⟨q, hq, hqc, -, β, hβ, hβq, hβy, hdom⟩ := gen_meets hH hp₀ hc₀
      (Q := fun q ↦ ∃ β ∈ S.l, S.Dom D q β) (by unfold Dom; zfdef [hext]) fun q hq _ ↦ by
        obtain ⟨r, hr, hrq, h⟩ := exists_dominating hD (fun j hj ↦ (hDx j hj).1) hq
        exact ⟨r, hr, hrq.ext hr hq, h⟩
    refine ⟨β, hβ, ln q, hqc.valid.nat, fun n hn hqn ↦ ?_⟩
    obtain ⟨hfam, p, hp, hpc, hpf⟩ := hDx n hn
    obtain ⟨t, ht, htc, -, hnt⟩ := gen_entry hH S.lmem hn
    obtain ⟨u, hu, huc, hut, huq⟩ := gen_directed hH ht hq htc hqc
    obtain ⟨r, hr, hrc, hru, hrp⟩ := gen_directed hH hu hp huc hpc
    have hrq := hru.trans huq hrc.len_sub
    have hnr := hru.len (hut.len hnt)
    have hnq : n ∉ ln q := fun h ↦ ZFSet.mem_asymm h hqn
    have hrf := hfam.mono _ _ _ hpf hrc hrp
    have hfn := hfl n hn
    rw [hLv hr hrc hnr] at hfn
    have e1 := entry_lt hqc hrq hnr hnq S.lmem hβ hβq hqc.valid.tab.lmem hβy
      fun y hy ↦ (hqc.valid.good y hy).2.2.2.1
    rw [hsv hβ hr hrc (hrq.dom hβq) hnr e1]
    exact hdom r (mem_conds.2 hrc) hrq n hnr hnq _ hfn hrf

end Setup

end TopologyByExample.Forcing.ProductModel
