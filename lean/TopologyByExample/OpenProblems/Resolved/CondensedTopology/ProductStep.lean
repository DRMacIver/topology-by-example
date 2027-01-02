/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductPoset

/-!
# Extensions of conditions

This file has the basic extensions for the forcing with small tables: direct extensions, which
keep the length, extensions by one level, and intermediate conditions of each length between
two given conditions. The table of a condition can be changed at a small set of entries.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel CaptureHorizontal

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Setup

variable {S : Setup V} {n m k F F' G A B p q r x c α i : ZFSet.{u}}

/-- Direct extensions do not change the length. -/
structure Dir (q p : ZFSet.{u}) : Prop where
  len : ln q = ln p
  fn : fn p ⊆ fn q
  sub : lg q ⊆ lg p

theorem definable_dir : Definable2 V Dir.{u} := by
  have h : Definable2 V fun q p : ZFSet.{u} ↦ ln q = ln p ∧ ProductModel.fn p ⊆ ProductModel.fn q ∧
    lg q ⊆ lg p := by zfdef
  exact h.of_iff fun _ _ ↦ ⟨fun ⟨a, b, c⟩ ↦ ⟨a, b, c⟩, fun ⟨a, b, c⟩ ↦ ⟨a, b, c⟩⟩

theorem Dir.refl (p : ZFSet.{u}) : Dir p p := ⟨rfl, fun _ h ↦ h, fun _ h ↦ h⟩

theorem Dir.trans (h : Dir r q) (h' : Dir q p) : Dir r p :=
  ⟨h.len.trans h'.len, fun _ hx ↦ h.fn (h'.fn hx), fun _ hx ↦ h'.sub (h.sub hx)⟩

/-- Inclusion of tables in terms of the entries. -/
theorem Tab.sub_iff (h : S.Tab F) (h' : S.Tab G) :
    F ⊆ G ↔ dd F ⊆ dd G ∧ ∀ α ∈ dd F, ∀ i ∈ ZFSet.omega, vl G α i = vl F α i :=
  ProductModel.sub_iff h.func h'.func

/-- A direct extension is an extension. -/
theorem Dir.ext (h : Dir q p) (hq : S.IsCond q) (hp : S.IsCond p) : S.Ext q p := by
  obtain ⟨h1, h2⟩ := (hp.valid.tab.sub_iff hq.valid.tab).1 h.fn
  exact ⟨fun _ hx ↦ h.len ▸ hx, h1, h.sub, fun α hα i hi _ ↦ h2 α hα i hi,
    fun i hi hn ↦ (hn (h.len ▸ hi)).elim⟩

/-- Extensions of the same length are direct. -/
theorem Ext.dir (h : S.Ext q p) (hq : S.IsCond q) (hp : S.IsCond p) (hl : ln q = ln p) :
    Dir q p :=
  ⟨hl, (hp.valid.tab.sub_iff hq.valid.tab).2 ⟨h.dom, fun α hα i hi ↦ h.out α hα i hi
    ((em (i ∈ ln p)).imp id fun h ↦ hl ▸ h)⟩, h.sub⟩

variable (S) in
/-- Almost all small sets are good. -/
theorem ae_good : Ae S.U S.Good := by
  have hk := S.kV
  have hs := S.base.ae_closed (R := fun ξ η ↦ η = insert ξ ξ) (by zfdef) fun ξ hξ ↦
    ⟨_, (isLimitOrdinal_of_isCardinalIn hk S.base.reg.1 S.wk).2.2 ξ hξ, rfl⟩
  refine S.base.mono (S.base.and (S.base.and S.base.ae_initial hs) (S.base.and
    (S.base.and (S.base.ae_mem S.kL) (S.base.ae_mem S.lmem))
    (S.base.ae_regular S.types S.lmem S.reg S.above))) fun x _ h ↦ ?_
  refine ⟨h.1.1, fun ξ hξ hξκ ↦ ?_, h.2.1.1, h.2.1.2, h.2.2⟩
  obtain ⟨η, hη, -, rfl⟩ := h.1.2 ξ hξ hξκ
  exact hη

/-- Good sets are given as in the definition of the ultrafilter. -/
theorem Valid.idx (h : S.Valid n F A) (hx : x ∈ A) : x ∈ pKappaLambdaIn V S.κ S.Λ :=
  S.base.sub_idx h.large hx

/-- The order type at `κ` is the initial segment. -/
theorem Good.ot_kappa (h : S.Good x) (hx : x ∈ pKappaLambdaIn V S.κ S.Λ) :
    ot S.T x S.κ = x ∩ S.κ :=
  S.types.ot_kappa hx S.base.ord S.kL (S.kO.mem h.1).isTransitive

/-- Order types are members of `κ`. -/
theorem ot_mem (hx : x ∈ pKappaLambdaIn V S.κ S.Λ) (hα : α ∈ S.Λ) : ot S.T x α ∈ S.κ :=
  S.types.ot_mem hx S.kV S.LV hα

/-- A table is part of a condition after a suitable choice of the set of measure one. -/
theorem exists_valid (hn : n ∈ ZFSet.omega) (hF : S.Tab F) (hA : A ∈ S.U)
    (hg : ∀ y ∈ A, S.Good y) (hl : ∀ y ∈ A, ∀ i ∈ n, vl F S.l i ∈ y)
    (hi : ∀ i ∈ n, ∀ j ∈ i, vl F S.l j ∈ vl F S.κ i)
    (hk : ∀ i ∈ n, vl F S.κ i ∈ vl F S.l i)
    (hu : ∀ i ∈ n, IsRegularUncountableIn V (vl F S.l i)) :
    ∃ A', A' ⊆ A ∧ S.Valid n F A' := by
  have hd := dom_mem (dom_mem hF.mem)
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hd S.kV hF.kmem hF.size
  have hes' (α) (hα : α ∈ dd F) : ∃ ξ ∈ S.κ, α = apply e ξ := by
    obtain ⟨ξ, hξ, h⟩ := hes α hα
    exact ⟨ξ, hξ, (apply_eq_of_mem (isFunction_of_isFunc hef) h).symm⟩
  obtain ⟨C, hC, h⟩ := S.base.ae_enum hd hF.sub he hef hes'
  have hm := S.base.normal.inter_mem A hA C hC
  exact ⟨A ∩ C, fun x hx ↦ (ZFSet.mem_inter.1 hx).1, hn, hF, hm,
    ⟨e, he, hef, hes', fun y hy ↦ h y (ZFSet.mem_inter.1 hy).2⟩,
    fun y hy ↦ hg y (ZFSet.mem_inter.1 hy).1, fun y hy ↦ hl y (ZFSet.mem_inter.1 hy).1,
    hi, hk, hu⟩

/-- Direct extensions with a given larger table and inside a given set of measure one. -/
theorem Valid.enlarge (h : S.Valid n F A) (hF : S.Tab F') (hs : F ⊆ F') (hB : B ∈ S.U) :
    ∃ A', A' ⊆ B ∧ S.Valid n F' A' ∧ Dir (cd n F' A') (cd n F A) := by
  obtain ⟨-, hv⟩ := (h.tab.sub_iff hF).1 hs
  have hw := isOrdinal_omega.isTransitive _ h.nat
  have h1 {i} (hi : i ∈ n) : vl F' S.l i = vl F S.l i := hv _ h.tab.lmem i (hw hi)
  have h2 {i} (hi : i ∈ n) : vl F' S.κ i = vl F S.κ i := hv _ h.tab.kmem i (hw hi)
  obtain ⟨A', hA', hv'⟩ := exists_valid h.nat hF (S.base.normal.inter_mem A h.large B hB)
    (fun y hy ↦ h.good y (ZFSet.mem_inter.1 hy).1)
    (fun y hy i hi ↦ h1 hi ▸ h.low y (ZFSet.mem_inter.1 hy).1 i hi)
    (fun i hi j hj ↦ by
      rw [h2 hi, h1 ((isOrdinal_omega.mem h.nat).isTransitive _ hi hj)]
      exact h.inc i hi j hj)
    (fun i hi ↦ by rw [h1 hi, h2 hi]; exact h.lift i hi) fun i hi ↦ h1 hi ▸ h.unc i hi
  refine ⟨A', fun x hx ↦ (ZFSet.mem_inter.1 (hA' hx)).2, hv', by simp, by simpa using hs, ?_⟩
  rw [lg_cd, lg_cd]
  exact fun x hx ↦ (ZFSet.mem_inter.1 (hA' hx)).1

/-- The set of measure one of a condition can be reduced. -/
theorem Valid.reduce (h : S.Valid n F A) (hB : B ∈ S.U) (hs : B ⊆ A) : S.Valid n F B := by
  obtain ⟨e, he, h1, h2, h3⟩ := h.trace
  exact ⟨h.nat, h.tab, hB, ⟨e, he, h1, h2, fun y hy ↦ h3 y (hs hy)⟩,
    fun y hy ↦ h.good y (hs hy), fun y hy ↦ h.low y (hs hy), h.inc, h.lift, h.unc⟩

/-- A table on the rows of one condition with the lengths of another one gives a condition. -/
theorem Valid.replace (h : S.Valid n F A) (hr : S.Valid k G B) (hs : B ⊆ A) (hF : S.Tab F')
    (hd : dd F' = dd F) (hl : ∀ i ∈ k, vl F' S.l i = vl G S.l i)
    (hk : ∀ i ∈ k, vl F' S.κ i = vl G S.κ i) : S.Valid k F' B := by
  obtain ⟨e, he, h1, h2, h3⟩ := h.trace
  refine ⟨hr.nat, hF, hr.large, ⟨e, he, hd ▸ h1, hd ▸ h2, fun y hy ↦ hd ▸ h3 y (hs hy)⟩, hr.good,
    fun y hy i hi ↦ hl i hi ▸ hr.low y hy i hi, fun i hi j hj ↦ ?_, fun i hi ↦ ?_,
    fun i hi ↦ hl i hi ▸ hr.unc i hi⟩
  · rw [hk i hi, hl j ((isOrdinal_omega.mem hr.nat).isTransitive _ hi hj)]
    exact hr.inc i hi j hj
  · rw [hk i hi, hl i hi]
    exact hr.lift i hi

/-- Functions on the rows of a table are tables. -/
theorem Tab.of_func (h : S.Tab F) (hF : F' ∈ V)
    (hf : ZFSet.IsFunc (ZFSet.prod (dd F) ZFSet.omega) S.κ F') : S.Tab F' ∧ dd F' = dd F := by
  have hd := dd_of_func hf
  exact ⟨⟨hF, hd ▸ h.sub, hd ▸ h.size, hd ▸ hf, hd ▸ h.kmem, hd ▸ h.lmem⟩, hd⟩

/-- Each index can be added to a table. -/
theorem Tab.exists_row (h : S.Tab F) (hα : α ∈ S.Λ) : ∃ F', S.Tab F' ∧ F ⊆ F' ∧ α ∈ dd F' := by
  have hF := h.mem
  have hk := S.kV
  have hαV := trans S.LV hα
  have hd : dd F ∈ V := dom_mem (dom_mem hF)
  have hd' := insert_mem hαV hd
  obtain ⟨F', hF', hf, hv⟩ := exists_table hd' hk
    (R := fun β i y ↦ (β ∈ dd F → y = vl F β i) ∧ (β ∉ dd F → y = ∅)) (by zfdef)
    fun β _ i hi ↦ by
      by_cases hβ : β ∈ dd F
      · exact ⟨_, vl_mem h.func hβ hi, fun _ ↦ rfl, fun h ↦ (h hβ).elim⟩
      · exact ⟨∅, S.wk ZFSet.omega_zero, fun h ↦ (hβ h).elim, fun _ ↦ rfl⟩
  have he := dd_of_func hf
  have hs : HasInjectionIn V (insert α (dd F)) S.κ := by
    have : (insert α (dd F) : ZFSet.{u}) = {α} ∪ dd F := by
      ext x
      simp [ZFSet.mem_union, ZFSet.mem_insert_iff]
    rw [this]
    refine hasInjectionIn_union_of_card hk S.base.reg.1 S.wk (singleton_mem hαV) hd ?_ h.size
    exact hasInjectionIn_of_selector (singleton_mem hαV) hk (P := fun _ y ↦ y = ∅) (by zfdef)
      (fun _ _ ↦ ⟨∅, S.wk ZFSet.omega_zero, rfl⟩) fun x hx y hy _ _ _ _ ↦
        (ZFSet.mem_singleton.1 hx).trans (ZFSet.mem_singleton.1 hy).symm
  have ht : S.Tab F' := ⟨hF', he ▸ fun x hx ↦ (ZFSet.mem_insert_iff.1 hx).elim
    (fun e ↦ e ▸ hα) (h.sub ·), he ▸ hs, he ▸ hf, he ▸ ZFSet.mem_insert_of_mem _ h.kmem,
    he ▸ ZFSet.mem_insert_of_mem _ h.lmem⟩
  refine ⟨F', ht, (h.sub_iff ht).2 ⟨fun x hx ↦ he ▸ ZFSet.mem_insert_of_mem _ hx,
    fun β hβ i hi ↦ (hv β (ZFSet.mem_insert_of_mem _ hβ) i hi).1 hβ⟩, he ▸ ZFSet.mem_insert _ _⟩

/-- A condition of a given length can be extended by any point of its set of measure one. -/
theorem Valid.exists_step (h : S.Valid n F A) (hx : x ∈ A) : ∃ F' A',
    S.Valid (insert n n) F' A' ∧ S.Ext (cd (insert n n) F' A') (cd n F A) ∧ dd F' = dd F ∧
      (A' = ZFSet.sep (fun y ↦ ot S.T x S.l ∈ y) A) ∧ ∀ α ∈ dd F, ∀ i ∈ ZFSet.omega,
        (i = n ∧ α ∈ x → vl F' α i = ot S.T x α) ∧
          (¬ (i = n ∧ α ∈ x) → vl F' α i = vl F α i) := by
  have hxI := h.idx hx
  have hF := h.tab.mem
  have hk := S.kV
  have hT := S.TV
  have hnV : n ∈ V := trans omega_mem h.nat
  have hA := trans S.UV h.large
  have hxV := trans hA hx
  have hlV := S.lV
  have hd : dd F ∈ V := dom_mem (dom_mem hF)
  obtain ⟨F', hF', hf, hv⟩ := exists_table hd hk
    (R := fun α i y ↦ (i = n ∧ α ∈ x → y = ot S.T x α) ∧ (¬ (i = n ∧ α ∈ x) → y = vl F α i))
    (by zfdef) fun α hα i hi ↦ by
      by_cases hc : i = n ∧ α ∈ x
      · exact ⟨_, ot_mem hxI (h.tab.sub hα), fun _ ↦ rfl, fun h ↦ (h hc).elim⟩
      · exact ⟨_, vl_mem h.tab.func hα hi, fun h ↦ (hc h).elim, fun _ ↦ rfl⟩
  obtain ⟨hF', hd'⟩ := h.tab.of_func hF' hf
  have hg := h.good x hx
  have hno : n.IsOrdinal := isOrdinal_omega.mem h.nat
  have hw := isOrdinal_omega.isTransitive _ h.nat
  have hol := ot_mem hxI S.lmem
  have hB : ZFSet.sep (fun y ↦ ot S.T x S.l ∈ y) A ∈ S.U := by
    have h1 := S.base.normal.inter_mem A h.large _ (S.base.normal.fine _ (S.base.sub hol))
    refine S.base.normal.mem_of_superset hk S.LV h1 (sep_mem_of_definable (by zfdef) hA)
      (fun y hy ↦ h.idx (ZFSet.mem_sep.1 hy).1) fun y hy ↦ ?_
    obtain ⟨h1, h2⟩ := ZFSet.mem_inter.1 hy
    exact ZFSet.mem_sep.2 ⟨h1, (ZFSet.mem_sep.1 h2).2⟩
  have hold {α i} (hα : α ∈ dd F) (hi : i ∈ n) : vl F' α i = vl F α i :=
    (hv α hα i (hw hi)).2 fun h' ↦ ZFSet.mem_irrefl _ (h'.1 ▸ hi)
  have hnew {α} (hα : α ∈ dd F) (hαx : α ∈ x) : vl F' α n = ot S.T x α :=
    (hv α hα n h.nat).1 ⟨rfl, hαx⟩
  have hl := hnew h.tab.lmem hg.2.2.2.1
  have hκ := hnew h.tab.kmem hg.2.2.1
  have hκ' := hg.ot_kappa hxI
  refine ⟨F', _, ⟨ZFSet.omega_succ h.nat, hF', hB, ?_, fun y hy ↦ h.good y (ZFSet.mem_sep.1 hy).1,
    fun y hy i hi ↦ ?_, fun i hi j hj ↦ ?_, fun i hi ↦ ?_, fun i hi ↦ ?_⟩, ⟨?_, ?_, ?_, ?_, ?_⟩,
    hd', rfl, hv⟩
  · obtain ⟨e, he, h1, h2, h3⟩ := h.trace
    exact ⟨e, he, hd' ▸ h1, hd' ▸ h2, fun y hy ↦ hd' ▸ h3 y (ZFSet.mem_sep.1 hy).1⟩
  · obtain ⟨hy, hy'⟩ := ZFSet.mem_sep.1 hy
    rcases ZFSet.mem_insert_iff.1 hi with rfl | hi
    · rwa [hl]
    · rw [hold h.tab.lmem hi]
      exact h.low y hy i hi
  · rcases ZFSet.mem_insert_iff.1 hi with rfl | hi
    · rw [hold h.tab.lmem hj, hκ, hκ']
      exact ZFSet.mem_inter.2 ⟨h.low x hx j hj, vl_mem h.tab.func h.tab.lmem (hw hj)⟩
    · rw [hold h.tab.lmem (hno.isTransitive _ hi hj), hold h.tab.kmem hi]
      exact h.inc i hi j hj
  · rcases ZFSet.mem_insert_iff.1 hi with rfl | hi
    · rw [hl, hκ]
      exact S.types.ot_lt hxI S.lmem hg.2.2.1 S.above
    · rw [hold h.tab.lmem hi, hold h.tab.kmem hi]
      exact h.lift i hi
  · rcases ZFSet.mem_insert_iff.1 hi with rfl | hi
    · rw [hl]
      exact hg.2.2.2.2
    · rw [hold h.tab.lmem hi]
      exact h.unc i hi
  · rw [ln_cd, ln_cd]
    exact fun i hi ↦ ZFSet.mem_insert_of_mem _ hi
  · simp [hd']
  · simpa using ZFSet.sep_subset
  · simp only [ln_cd, fn_cd]
    refine fun α hα i hi hh ↦ (hv α hα i hi).2 fun h' ↦ ?_
    obtain ⟨rfl, -⟩ := h'
    exact hh.elim (ZFSet.mem_irrefl _) fun h ↦ h (ZFSet.mem_insert _ _)
  · simp only [ln_cd, fn_cd, lg_cd]
    intro i hi hn
    obtain rfl := (ZFSet.mem_insert_iff.1 hi).resolve_right hn
    exact ⟨x, hx, fun α hα ↦ ⟨hnew hα, fun h' ↦ (hv α hα _ h.nat).2 fun h ↦ h' h.2⟩⟩

/-- The new entries at `κ` determine the initial segment of the point chosen at the level. -/
theorem Ext.exists_point (h : S.Ext q p) (hp : S.IsCond p) (hi : i ∈ ln q) (hn : i ∉ ln p) :
    ∃ x ∈ lg p, vl (fn q) S.κ i = x ∩ S.κ ∧ vl (fn q) S.l i = ot S.T x S.l ∧
      ∀ α ∈ dd (fn p), (α ∈ x → vl (fn q) α i = ot S.T x α) ∧
        (α ∉ x → vl (fn q) α i = vl (fn p) α i) := by
  obtain ⟨x, hx, h'⟩ := h.new i hi hn
  have hg := hp.valid.good x hx
  refine ⟨x, hx, ?_, (h' _ hp.valid.tab.lmem).1 hg.2.2.2.1, h'⟩
  rw [(h' _ hp.valid.tab.kmem).1 hg.2.2.1, hg.ot_kappa (hp.valid.idx hx)]

/-- Between two conditions there are conditions of all intermediate lengths. -/
theorem Ext.interpolate (h : S.Ext r p) (hr : S.IsCond r) (hp : S.IsCond p)
    (hm : m ∈ ZFSet.omega) (h1 : ln p ⊆ m) (h2 : m ⊆ ln r) :
    ∃ s, S.IsCond s ∧ S.Ext r s ∧ S.Ext s p ∧ ln s = m ∧ dd (fn s) = dd (fn p) := by
  have hpt := hp.valid.tab
  have hrt := hr.valid.tab
  have hF := hpt.mem
  have hG := hrt.mem
  have hk := S.kV
  have hlV := S.lV
  have hmV : m ∈ V := TransitiveModel.trans omega_mem hm
  have hA := TransitiveModel.trans S.UV hp.valid.large
  have hd : dd (fn p) ∈ V := dom_mem (dom_mem hF)
  have hw := isOrdinal_omega.isTransitive _ hm
  obtain ⟨F', hF', hf, hv⟩ := exists_table hd hk
    (R := fun α i y ↦ (i ∈ m → y = vl (fn r) α i) ∧ (i ∉ m → y = vl (fn p) α i))
    (by zfdef) fun α hα i hi ↦ by
      by_cases hc : i ∈ m
      · exact ⟨_, vl_mem hrt.func (h.dom hα) hi, fun _ ↦ rfl, fun h ↦ (h hc).elim⟩
      · exact ⟨_, vl_mem hpt.func hα hi, fun h ↦ (hc h).elim, fun _ ↦ rfl⟩
  obtain ⟨hF', hd'⟩ := hpt.of_func hF' hf
  let A := ZFSet.sep (fun y ↦ ∀ i ∈ m, vl (fn r) S.l i ∈ y) (lg p)
  have hrA : lg r ⊆ A := fun y hy ↦
    ZFSet.mem_sep.2 ⟨h.sub hy, fun i hi ↦ hr.valid.low y hy i (h2 hi)⟩
  have hAU : A ∈ S.U := S.base.normal.mem_of_superset hk S.LV hr.valid.large
    (sep_mem_of_definable (by zfdef) hA) (fun y hy ↦ hp.valid.idx (ZFSet.mem_sep.1 hy).1) hrA
  have hold {α i} (hα : α ∈ dd (fn p)) (hi : i ∈ m) : vl F' α i = vl (fn r) α i :=
    (hv α hα i (hw hi)).1 hi
  have hs : S.IsCond (cd m F' A) := by
    obtain ⟨e, he, e1, e2, e3⟩ := hp.valid.trace
    refine isCond_cd.2 ⟨hm, hF', hAU, ⟨e, he, hd' ▸ e1, hd' ▸ e2,
      fun y hy ↦ hd' ▸ e3 y (ZFSet.mem_sep.1 hy).1⟩, fun y hy ↦
        hp.valid.good y (ZFSet.mem_sep.1 hy).1, fun y hy i hi ↦ ?_, fun i hi j hj ↦ ?_,
        fun i hi ↦ ?_, fun i hi ↦ ?_⟩
    · rw [hold hpt.lmem hi]
      exact (ZFSet.mem_sep.1 hy).2 i hi
    · rw [hold hpt.lmem ((isOrdinal_omega.mem hm).isTransitive _ hi hj), hold hpt.kmem hi]
      exact hr.valid.inc i (h2 hi) j hj
    · rw [hold hpt.lmem hi, hold hpt.kmem hi]
      exact hr.valid.lift i (h2 hi)
    · rw [hold hpt.lmem hi]
      exact hr.valid.unc i (h2 hi)
  refine ⟨_, hs, ⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_⟩, by simp, by simp [hd']⟩ <;>
    simp only [ln_cd, fn_cd, lg_cd, hd']
  · exact h2
  · exact h.dom
  · exact hrA
  · intro α hα i hi hh
    by_cases hc : i ∈ m
    · exact (hold hα hc).symm
    · rw [(hv α hα i hi).2 hc]
      exact h.out α hα i hi (.inr (hh.resolve_left hc))
  · intro i hi hc
    obtain ⟨x, hx, h3, -, h4⟩ := h.exists_point hp hi fun h ↦ hc (h1 h)
    have hiw := hr.len_sub hi
    refine ⟨x, ZFSet.mem_sep.2 ⟨hx, fun j hj ↦ ?_⟩, fun α hα ↦ ⟨(h4 α hα).1, fun h ↦ ?_⟩⟩
    · have hji : j ∈ i := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hiw)
          (isOrdinal_omega.mem hm) with h | h | h
        · exact (hc h).elim
        · exact h ▸ hj
        · exact (isOrdinal_omega.mem hiw).isTransitive _ h hj
      have := hr.valid.inc i hi j hji
      rw [h3] at this
      exact (ZFSet.mem_inter.1 this).1
    · rw [(h4 α hα).2 h, (hv α hα i hiw).2 hc]
  · exact h1
  · exact fun _ h ↦ h
  · exact ZFSet.sep_subset
  · intro α hα i hi hh
    by_cases hc : i ∈ m
    · rw [hold hα hc]
      exact h.out α hα i hi (.inl (hh.resolve_right fun h ↦ h hc))
    · exact (hv α hα i hi).2 hc
  · intro i hi hn
    obtain ⟨x, hx, h'⟩ := h.new i (h2 hi) hn
    refine ⟨x, hx, fun α hα ↦ ?_⟩
    rw [hold hα hi]
    exact h' α hα

end Setup

end TopologyByExample.Forcing.ProductModel
