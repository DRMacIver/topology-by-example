/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductClosure

/-!
# Fusion for the forcing with small tables

Let `D` be a set of conditions which is dense for direct extensions and closed under direct
extensions. Then every condition has a direct extension `q` such that all extensions of `q`,
of any length, belong to `D`. The proof enlarges the table so that it meets all requirements
given by its small changes, and then takes a diagonal intersection. An extension of `q` changes
the table of `q` only at a set of entries which is coded below each point of its set of measure
one.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel CaptureHorizontal

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Overwriting a function by a partial function. -/
def over (F c : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun z ↦ fst z ∉ dom c) F ∪ c

theorem defTerm_over {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t) (hs : DefTerm V s) :
    DefTerm V fun ρ ↦ over (t ρ) (s ρ) := by
  unfold over
  zfdef [ht, hs, hs.shift]

macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible refine defTerm_over ?_ ?_)

namespace Setup

variable (S : Setup V) {n m k F F' G A B D p q r x X Y c t α i : ZFSet.{u}}

/-- Small changes of the table `F`, with a length. -/
def tasks (F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ IsFunction (snd t)) (ZFSet.prod ZFSet.omega
    (ZFSet.sep S.Sm (powersetIn V (ZFSet.prod (ZFSet.prod (dd F) ZFSet.omega) S.κ))))

variable {S}

theorem Tab.ent_mem (h : S.Tab F) : ZFSet.prod (ZFSet.prod (dd F) ZFSet.omega) S.κ ∈ V :=
  prod_mem (prod_mem (dom_mem (dom_mem h.mem)) omega_mem) S.kV

theorem mem_tasks (h : S.Tab F) : ZFSet.pair k c ∈ S.tasks F ↔ k ∈ ZFSet.omega ∧ c ∈ V ∧
    c ⊆ ZFSet.prod (ZFSet.prod (dd F) ZFSet.omega) S.κ ∧ S.Sm c ∧ IsFunction c := by
  rw [tasks, ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.mem_sep, mem_powersetIn h.ent_mem, snd_pair]
  tauto

theorem exists_of_mem_tasks (ht : t ∈ S.tasks F) : ∃ k c, t = ZFSet.pair k c := by
  obtain ⟨h, -⟩ := ZFSet.mem_sep.1 ht
  obtain ⟨k, -, c, -, rfl⟩ := ZFSet.mem_prod.1 h
  exact ⟨k, c, rfl⟩

theorem tasks_mem (h : S.Tab F) : S.tasks F ∈ V := by
  have hf := definable_isFunction (V := V)
  exact sep_mem_of_definable (by zfdef [hf]) (prod_mem omega_mem
    (sep_mem_of_definable S.definable_sm (powersetIn_mem h.ent_mem)))

/-- There are at most `κ` small changes. -/
theorem tasks_size (h : S.Tab F) : HasInjectionIn V (S.tasks F) S.κ := by
  have hk := S.kV
  have hc := S.base.reg.1
  have hw : HasInjectionIn V ZFSet.omega S.κ := hasInjectionIn_of_subset omega_mem S.wk
  have h1 := dom_mem (dom_mem h.mem)
  have h2 := hasInjectionIn_prod_of_bounds hk hc S.wk (prod_mem h1 omega_mem) hk
    (hasInjectionIn_prod_of_bounds hk hc S.wk h1 omega_mem h.size hw) (hasInjectionIn_refl hk)
  have h3 := sep_mem_of_definable S.definable_sm (powersetIn_mem h.ent_mem)
  exact hasInjectionIn_trans (tasks_mem h) (prod_mem omega_mem h3) hk
    (hasInjectionIn_of_subset (tasks_mem h) ZFSet.sep_subset)
    (hasInjectionIn_prod_of_bounds hk hc S.wk omega_mem h3 hw (S.small_subsets h.ent_mem h2))

/-- Overwriting a table gives a table with the expected entries. -/
theorem Tab.over (h : S.Tab F) (hcV : c ∈ V) (hc : IsFunction c)
    (hs : c ⊆ ZFSet.prod (ZFSet.prod (dd F) ZFSet.omega) S.κ) :
    S.Tab (over F c) ∧ dd (over F c) = dd F ∧ ∀ α ∈ dd F, ∀ i ∈ ZFSet.omega,
      (ZFSet.pair α i ∈ dom c → vl (ProductModel.over F c) α i = vl c α i) ∧
      (ZFSet.pair α i ∉ dom c → vl (ProductModel.over F c) α i = vl F α i) := by
  have hF := h.mem
  have hfn := isFunction_of_isFunc h.func
  have hm {z : ZFSet.{u}} (α i y) (hz : z = ZFSet.pair (ZFSet.pair α i) y) :
      z ∈ ProductModel.over F c ↔ (z ∈ F ∧ ZFSet.pair α i ∉ dom c) ∨ z ∈ c := by
    subst hz
    rw [ProductModel.over, ZFSet.mem_union, ZFSet.mem_sep, fst_pair]
  have hV : ProductModel.over F c ∈ V := union_mem (sep_mem_of_definable (by zfdef) hF) hcV
  have hf : ZFSet.IsFunc (ZFSet.prod (dd F) ZFSet.omega) S.κ (ProductModel.over F c) := by
    refine ⟨fun z hz ↦ ?_, fun w hw ↦ ?_⟩
    · exact (ZFSet.mem_union.1 hz).elim (fun h' ↦ h.func.1 (ZFSet.mem_sep.1 h').1) (hs ·)
    · obtain ⟨α, hα, i, hi, rfl⟩ := ZFSet.mem_prod.1 hw
      by_cases hd : ZFSet.pair α i ∈ dom c
      · refine ⟨_, (hm _ _ _ rfl).2 (.inr (pair_apply_mem hc hd)), fun y hy ↦ ?_⟩
        rcases (hm _ _ _ rfl).1 hy with hy | hy
        · exact (hy.2 hd).elim
        · exact (apply_eq_of_mem hc hy).symm
      · refine ⟨_, (hm _ _ _ rfl).2 (.inl ⟨pair_vl_mem h.func hα hi, hd⟩), fun y hy ↦ ?_⟩
        rcases (hm _ _ _ rfl).1 hy with hy | hy
        · exact (apply_eq_of_mem hfn hy.1).symm
        · exact (hd (mem_dom.2 ⟨_, hy⟩)).elim
  obtain ⟨ht, hd⟩ := h.of_func hV hf
  refine ⟨ht, hd, fun α hα i hi ↦ ⟨fun h' ↦ ?_, fun h' ↦ ?_⟩⟩
  · exact apply_eq_of_mem (isFunction_of_isFunc hf) ((hm _ _ _ rfl).2 (.inr (pair_apply_mem hc h')))
  · exact apply_eq_of_mem (isFunction_of_isFunc hf)
      ((hm _ _ _ rfl).2 (.inl ⟨pair_vl_mem h.func hα hi, h'⟩))

variable (S)

/-- A dense set for direct extensions. -/
def DirDense (D : ZFSet.{u}) : Prop := ∀ p, S.IsCond p → ∃ q ∈ D, S.IsCond q ∧ Dir q p

/-- A set closed under direct extensions. -/
def DirClosed (D : ZFSet.{u}) : Prop := ∀ p ∈ D, ∀ q, S.IsCond q → Dir q p → q ∈ D

/-- The table `F` meets the requirement given by a small change. -/
def Meets (D F t : ZFSet.{u}) : Prop :=
  (∃ A ∈ S.U, S.Valid (fst t) (over F (snd t)) A ∧ cd (fst t) (over F (snd t)) A ∈ D) ∨
    ∀ F' ∈ S.tabs, F ⊆ F' → ∀ A ∈ S.U, ¬ S.Valid (fst t) (over F' (snd t)) A

theorem definable_meets (hD : D ∈ V) : Definable2 V (S.Meets D) := by
  have hv := S.definable_valid
  have ht := S.tabs_mem
  unfold Meets
  zfdef [hv]

variable {S}

theorem tasks_mono (h : S.Tab F) (h' : S.Tab G) (hs : F ⊆ G) (ht : t ∈ S.tasks F) :
    t ∈ S.tasks G := by
  obtain ⟨k, c, rfl⟩ := exists_of_mem_tasks ht
  obtain ⟨h1, h2, h3, h4⟩ := (mem_tasks h).1 ht
  refine (mem_tasks h').2 ⟨h1, h2, fun z hz ↦ ?_, h4⟩
  obtain ⟨w, hw, y, hy, rfl⟩ := ZFSet.mem_prod.1 (h3 hz)
  obtain ⟨α, hα, i, hi, rfl⟩ := ZFSet.mem_prod.1 hw
  exact ZFSet.pair_mem_prod.2 ⟨ZFSet.pair_mem_prod.2 ⟨((h.sub_iff h').1 hs).1 hα, hi⟩, hy⟩

/-- Overwriting preserves inclusion. -/
theorem over_mono (h : S.Tab F) (hs : F ⊆ G)
    (ht : ZFSet.pair k c ∈ S.tasks F) : over F c ⊆ over G c := by
  obtain ⟨-, h2, h3, -, h4⟩ := (mem_tasks h).1 ht
  intro z hz
  rcases ZFSet.mem_union.1 hz with hz | hz
  · obtain ⟨hz, hn⟩ := ZFSet.mem_sep.1 hz
    exact ZFSet.mem_union.2 (.inl (ZFSet.mem_sep.2 ⟨hs hz, hn⟩))
  · exact ZFSet.mem_union.2 (.inr hz)

theorem tab_over (h : S.Tab F) (ht : ZFSet.pair k c ∈ S.tasks F) : S.Tab (over F c) := by
  obtain ⟨-, h2, h3, -, h4⟩ := (mem_tasks h).1 ht
  exact (h.over h2 h4 h3).1

/-- Requirements which are met stay met. -/
theorem Meets.mono (hD : S.DirClosed D) (h : S.Tab F) (h' : S.Tab G) (hs : F ⊆ G)
    (ht : t ∈ S.tasks F) (hm : S.Meets D F t) : S.Meets D G t := by
  obtain ⟨k, c, rfl⟩ := exists_of_mem_tasks ht
  unfold Meets at hm ⊢
  rw [fst_pair, snd_pair] at hm ⊢
  rcases hm with ⟨A, hA, hv, hm⟩ | hm
  · obtain ⟨A', -, hv', hd⟩ := hv.enlarge (tab_over h' (tasks_mono h h' hs ht))
      (over_mono h hs ht) hA
    exact .inl ⟨A', hv'.large, hv', hD _ hm _ (isCond_cd.2 hv') hd⟩
  · exact .inr fun F' hF' hs' ↦ hm F' hF' fun z hz ↦ hs' (hs hz)

/-- Each requirement can be met by a larger table. -/
theorem exists_meets (hD : S.DirDense D) (h : S.Tab F) (ht : t ∈ S.tasks F) :
    ∃ G, S.Tab G ∧ F ⊆ G ∧ S.Meets D G t := by
  have ht₀ := ht
  obtain ⟨k, c, rfl⟩ := exists_of_mem_tasks ht
  by_cases hn : ∀ F' ∈ S.tabs, F ⊆ F' → ∀ A ∈ S.U, ¬ S.Valid k (over F' c) A
  · refine ⟨F, h, fun _ h ↦ h, .inr ?_⟩
    rwa [fst_pair, snd_pair]
  push Not at hn
  obtain ⟨F', hF', hs, A, hA, hv⟩ := hn
  have hF' := mem_tabs.1 hF'
  have ht := tasks_mono h hF' hs ht
  obtain ⟨-, h2, h3, -, h4⟩ := (mem_tasks hF').1 ht
  obtain ⟨hot, hod, hov⟩ := hF'.over h2 h4 h3
  obtain ⟨q, hq, hqc, hqd⟩ := hD _ (isCond_cd.2 hv)
  have hqt := hqc.valid.tab
  have hsub := hqd.fn
  have hlen := hqd.len
  rw [fn_cd] at hsub
  rw [ln_cd] at hlen
  obtain ⟨hd, he⟩ := (hot.sub_iff hqt).1 hsub
  rw [hod] at hd he
  have hF'V := hF'.mem
  have hqV := hqt.mem
  have hk := S.kV
  have hdV := dom_mem (dom_mem hqV)
  obtain ⟨G, hG, hGf, hGv⟩ := exists_table hdV hk
    (R := fun α i y ↦ (α ∈ dd F' → y = vl F' α i) ∧ (α ∉ dd F' → y = vl (fn q) α i))
    (by zfdef) fun α hα i hi ↦ by
      by_cases hc : α ∈ dd F'
      · exact ⟨_, vl_mem hF'.func hc hi, fun _ ↦ rfl, fun h ↦ (h hc).elim⟩
      · exact ⟨_, vl_mem hqt.func hα hi, fun h ↦ (hc h).elim, fun _ ↦ rfl⟩
  obtain ⟨hGt, hGd⟩ := hqt.of_func hG hGf
  have hFG : F' ⊆ G := (hF'.sub_iff hGt).2 ⟨hGd ▸ hd, fun α hα i hi ↦ (hGv α (hd hα) i hi).1 hα⟩
  have hFG' : F ⊆ G := fun z hz ↦ hFG (hs hz)
  have ht' := tasks_mono hF' hGt hFG ht
  obtain ⟨-, h2', h3', -, h4'⟩ := (mem_tasks hGt).1 ht'
  obtain ⟨hot', hod', hov'⟩ := hGt.over h2' h4' h3'
  have heq : over G c = fn q := by
    have hf1 := hot'.func
    rw [hod', hGd] at hf1
    refine isFunc_ext hf1 hqt.func fun z hz ↦ ?_
    obtain ⟨α, hα, i, hi, rfl⟩ := ZFSet.mem_prod.1 hz
    change vl (over G c) α i = vl (fn q) α i
    by_cases hc : ZFSet.pair α i ∈ dom c
    · have hα' : α ∈ dd F' := by
        obtain ⟨y, hy⟩ := mem_dom.1 hc
        exact (ZFSet.pair_mem_prod.1 (ZFSet.pair_mem_prod.1 (h3 hy)).1).1
      rw [(hov' α (hGd.symm ▸ hα) i hi).1 hc, he α hα' i hi, (hov α hα' i hi).1 hc]
    · rw [(hov' α (hGd.symm ▸ hα) i hi).2 hc]
      by_cases hα' : α ∈ dd F'
      · rw [(hGv α hα i hi).1 hα', he α hα' i hi, (hov α hα' i hi).2 hc]
      · exact (hGv α hα i hi).2 hα'
  refine ⟨G, hGt, hFG', .inl ⟨lg q, hqc.valid.large, ?_⟩⟩
  rw [fst_pair, snd_pair, heq, ← hlen, ← hqc.code]
  exact ⟨hqc.valid, hq⟩

/-- A larger table meets all requirements of a given table. -/
theorem exists_meets_all (hDV : D ∈ V) (hD : S.DirDense D) (hc : S.DirClosed D) (h : S.Tab F) :
    ∃ G, S.Tab G ∧ F ⊆ G ∧ ∀ t ∈ S.tasks F, S.Meets D G t := by
  have hm := S.definable_meets hDV
  have htV := tasks_mem h
  have hne : ZFSet.pair ∅ ∅ ∈ S.tasks F := (mem_tasks h).2 ⟨ZFSet.omega_zero, empty_mem _,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, sm_mem S (S.wk ZFSet.omega_zero),
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn htV S.kV hne (tasks_size h)
  obtain ⟨s, hs, hsf, hst, hsr⟩ := exists_chain (S := S)
    (R := fun ξ F₀ F' ↦ F ⊆ F₀ → S.Meets D F' (apply e ξ)) (by
      have := h.mem
      zfdef [hm]) (fun ξ hξ F₀ hF₀ ↦ by
      by_cases hs : F ⊆ F₀
      · obtain ⟨G, hG, h1, h2⟩ := exists_meets hD hF₀
          (tasks_mono h hF₀ hs (apply_mem_codomain hef hξ))
        exact ⟨G, hG, h1, fun _ ↦ h2⟩
      · exact ⟨F₀, hF₀, fun _ h ↦ h, fun h ↦ (hs h).elim⟩) h
  have hfn := isFunction_of_isFunc hsf
  have hsub {ξ : ZFSet.{u}} (hξ : ξ ∈ S.κ) : apply s ξ ⊆ ZFSet.sUnion (ran s) := fun z hz ↦
    ZFSet.mem_sUnion.2 ⟨_, mem_ran.2 ⟨ξ, pair_apply_mem hfn (dom_eq_of_isFunc hsf ▸ hξ)⟩, hz⟩
  have hF (ξ) (hξ : ξ ∈ S.κ) : F ⊆ apply s ξ := by
    obtain ⟨G, -, h1, -, h2, -⟩ := hsr ξ hξ
    exact fun z hz ↦ h2 (h1 hz)
  refine ⟨_, hst, fun z hz ↦ hsub (S.wk ZFSet.omega_zero) (hF _ (S.wk ZFSet.omega_zero) hz),
    fun t ht ↦ ?_⟩
  obtain ⟨ξ, hξ, h'⟩ := hes t ht
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hef) h'
  obtain ⟨G, -, h1, -, -, h3⟩ := hsr ξ hξ
  have hsξ := mem_tabs.1 (apply_mem_codomain hsf hξ)
  exact (h3 h1).mono hc hsξ hst (hsub hξ) (tasks_mono h hsξ (hF ξ hξ) ht)

/-- A larger table meets all of its own requirements. -/
theorem exists_closed (hDV : D ∈ V) (hD : S.DirDense D) (hc : S.DirClosed D) (h : S.Tab F) :
    ∃ G, S.Tab G ∧ F ⊆ G ∧ ∀ t ∈ S.tasks G, S.Meets D G t := by
  have hm := S.definable_meets hDV
  have hsm := S.definable_sm
  have hfd := definable_isFunction (V := V)
  have hd : Definable3 V fun _ F₀ F' ↦ ∀ t ∈ S.tasks F₀, S.Meets D F' t := by
    unfold tasks
    zfdef [hm, hsm, hfd]
  obtain ⟨s, hs, hsf, hst, hsr⟩ := exists_chain (S := S) hd
    (fun _ _ F₀ hF₀ ↦ exists_meets_all hDV hD hc hF₀) h
  have hfn := isFunction_of_isFunc hsf
  have hsd := dom_eq_of_isFunc hsf
  have hsub {ξ : ZFSet.{u}} (hξ : ξ ∈ S.κ) : apply s ξ ⊆ ZFSet.sUnion (ran s) := fun z hz ↦
    ZFSet.mem_sUnion.2 ⟨_, mem_ran.2 ⟨ξ, pair_apply_mem hfn (hsd ▸ hξ)⟩, hz⟩
  have h0 := S.wk ZFSet.omega_zero
  refine ⟨_, hst, fun z hz ↦ ?_, fun t ht ↦ ?_⟩
  · obtain ⟨G, -, h1, -, h2, -⟩ := hsr _ h0
    exact hsub h0 (h2 (h1 hz))
  obtain ⟨k, c, rfl⟩ := exists_of_mem_tasks ht
  obtain ⟨h1, h2, h3, h4, h5⟩ := (mem_tasks hst).1 ht
  obtain ⟨β, hβ, hb⟩ := h4.bound h2 (P := fun z ξ ↦ fst (fst z) ∈ dd (apply s ξ)) (by zfdef)
    fun z hz ↦ by
      obtain ⟨w, hw, y, -, rfl⟩ := ZFSet.mem_prod.1 (h3 hz)
      obtain ⟨α, hα, i, -, rfl⟩ := ZFSet.mem_prod.1 hw
      rw [fst_pair, fst_pair]
      obtain ⟨i, hi⟩ := mem_dom.1 hα
      obtain ⟨y, hy⟩ := mem_dom.1 hi
      obtain ⟨G, hG, hy⟩ := ZFSet.mem_sUnion.1 hy
      obtain ⟨ξ, hξ, rfl⟩ := (mem_ran_iff hfn).1 hG
      exact ⟨ξ, hsd ▸ hξ, mem_dom.2 ⟨i, mem_dom.2 ⟨y, hy⟩⟩⟩
  obtain ⟨G, hG, -, h6, h7, h8⟩ := hsr β hβ
  have hsβ := mem_tabs.1 (apply_mem_codomain hsf hβ)
  have ht' : ZFSet.pair k c ∈ S.tasks G := (mem_tasks hG).2 ⟨h1, h2, fun z hz ↦ by
    obtain ⟨ξ, hξ, h⟩ := hb z hz
    obtain ⟨w, hw, y, hy, rfl⟩ := ZFSet.mem_prod.1 (h3 hz)
    obtain ⟨α, hα, i, hi, rfl⟩ := ZFSet.mem_prod.1 hw
    rw [fst_pair, fst_pair] at h
    have hsξ := mem_tabs.1 (apply_mem_codomain hsf (S.kO.isTransitive _ hβ hξ))
    exact ZFSet.pair_mem_prod.2 ⟨ZFSet.pair_mem_prod.2
      ⟨((hsξ.sub_iff hG).1 (h6 ξ hξ)).1 h, hi⟩, hy⟩, h4, h5⟩
  exact (h8 _ ht').mono hc hsβ hst (hsub hβ) (tasks_mono hG hsβ h7 ht')

/-- The new entries of an extension are bounded by a member of each point of its set. -/
theorem IsCond.exists_bound (hr : S.IsCond r) (h0 : ∀ y ∈ lg r, ∅ ∈ y) :
    ∃ δ ∈ S.κ, (∀ i ∈ ln r, vl (fn r) S.l i ∈ δ) ∧ ∀ y ∈ lg r, δ ∈ y := by
  have hv := hr.valid
  obtain ⟨m, hm⟩ := mem_omega_iff.1 hv.nat
  cases m with
  | zero =>
    rw [hm]
    exact ⟨∅, S.wk ZFSet.omega_zero, fun i hi ↦ (ZFSet.notMem_empty i hi).elim, h0⟩
  | succ j =>
    have hj : zfNat j ∈ ln r := hm ▸ ZFSet.mem_insert _ _
    have hw := isOrdinal_omega.isTransitive _ hv.nat
    have hκ := vl_mem hv.tab.func hv.tab.lmem (hw hj)
    have ho := S.kO.mem hκ
    refine ⟨_, (isLimitOrdinal_of_isCardinalIn S.kV S.base.reg.1 S.wk).2.2 _ hκ,
      fun i hi ↦ ?_, fun y hy ↦ (hv.good y hy).2.1 _ (hv.low y hy _ hj) hκ⟩
    rw [hm] at hi
    rcases ZFSet.mem_insert_iff.1 hi with rfl | hi
    · exact ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _ (ho.isTransitive _ (hv.lift _ hj) (hv.inc _ hj i hi))

/-- **Fusion.** For a set `D` which is dense and closed for direct extensions, each condition has
a direct extension all of whose extensions belong to `D`. -/
theorem exists_fusion (hDV : D ∈ V) (hD : S.DirDense D) (hc : S.DirClosed D) (hp : S.IsCond p) :
    ∃ q, S.IsCond q ∧ Dir q p ∧ ∀ r, S.IsCond r → S.Ext r q → r ∈ D := by
  have hk := S.kV
  have hU := S.UV
  obtain ⟨G, hG, hsG, hmeet⟩ := exists_closed hDV hD hc hp.valid.tab
  have hGV := hG.mem
  have hdV := dom_mem (dom_mem hGV)
  obtain ⟨A₀, -, hv₀, hd₀⟩ := hp.valid.enlarge hG hsG hp.valid.large
  obtain ⟨e, he, hef, hes, het⟩ := hv₀.trace
  have htV := tasks_mem hG
  -- a choice of sets of measure one for the requirements
  have hval := S.definable_valid
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable htV hU
    (P := fun t A ↦ (∃ B ∈ S.U, S.Valid (fst t) (over G (snd t)) B ∧
      cd (fst t) (over G (snd t)) B ∈ D) → S.Valid (fst t) (over G (snd t)) A ∧
        cd (fst t) (over G (snd t)) A ∈ D) (by zfdef [hval]) fun t ht ↦ by
      by_cases h : ∃ B ∈ S.U, S.Valid (fst t) (over G (snd t)) B ∧
          cd (fst t) (over G (snd t)) B ∈ D
      · obtain ⟨B, hB, h⟩ := h
        exact ⟨B, hB, fun _ ↦ h⟩
      · exact ⟨_, S.base.normal.top_mem, fun h' ↦ (h h').elim⟩
  -- the requirements coded below an ordinal
  let E (δ : ZFSet.{u}) := ZFSet.sep (fun α ↦ ∃ ξ ∈ δ, α = apply e ξ) (dd G)
  let N (δ : ZFSet.{u}) := ZFSet.prod (ZFSet.prod (E δ) ZFSet.omega) δ
  have hEV {δ : ZFSet.{u}} (hδ : δ ∈ S.κ) : E δ ∈ V := by
    have := trans hk hδ
    exact sep_mem_of_definable (by zfdef) hdV
  have hNV {δ : ZFSet.{u}} (hδ : δ ∈ S.κ) : N δ ∈ V :=
    prod_mem (prod_mem (hEV hδ) omega_mem) (trans hk hδ)
  have hNs {δ : ZFSet.{u}} (hδ : δ ∈ S.κ) : S.Sm (N δ) := by
    have hδV := trans hk hδ
    refine Sm.prod (Sm.prod ?_ (S.sm_mem S.base.omega) (hEV hδ) omega_mem) (S.sm_mem hδ)
      (prod_mem (hEV hδ) omega_mem) hδV
    refine (S.sm_mem hδ).of_inj (hEV hδ) hδV ?_
    exact hasInjectionIn_of_selector (hEV hδ) hδV (P := fun α ξ ↦ α = apply e ξ) (by zfdef)
      (fun α hα ↦ (ZFSet.mem_sep.1 hα).2) fun _ _ _ _ _ _ h h' ↦ h.trans h'.symm
  have hB : Ae S.U fun y ↦ ∅ ∈ y ∧ ∀ δ ∈ y, δ ∈ S.κ →
      ∀ t ∈ ZFSet.prod ZFSet.omega (powersetIn V (N δ)), t ∈ S.tasks G → y ∈ apply g t := by
    refine S.base.and (S.base.ae_mem (S.base.sub (S.wk ZFSet.omega_zero)))
      (S.base.diag (by unfold N E; zfdef) fun δ _ ↦ ?_)
    by_cases hδ : δ ∈ S.κ
    · have hW : ZFSet.prod ZFSet.omega (powersetIn V (N δ)) ∈ V :=
        prod_mem omega_mem (powersetIn_mem (hNV hδ))
      refine S.base.mono (S.base.ball hW (Sm.prod (S.sm_mem S.base.omega) ((hNs hδ).power (hNV hδ))
        omega_mem (powersetIn_mem (hNV hδ))) (R := fun t y ↦ t ∈ S.tasks G → y ∈ apply g t)
        (by zfdef) fun t _ ↦ ?_) fun y _ h _ ↦ h
      by_cases ht : t ∈ S.tasks G
      · exact ⟨_, apply_mem_codomain hgf ht, fun y hy _ ↦ hy⟩
      · exact S.base.all fun y _ h ↦ (ht h).elim
    · exact S.base.all fun y _ h ↦ (hδ h).elim
  obtain ⟨B, hB, hBs⟩ := hB
  have hv := hv₀.reduce (S.base.normal.inter_mem A₀ hv₀.large B hB)
    fun x hx ↦ (ZFSet.mem_inter.1 hx).1
  have hd₁ : Dir (cd (ln p) G A₀) p := by
    have h := hd₀
    rwa [← hp.code] at h
  refine ⟨_, isCond_cd.2 hv, Dir.trans ⟨by simp, by simp, ?_⟩ hd₁, fun r hr hrq ↦ ?_⟩
  · rw [lg_cd, lg_cd]
    exact fun x hx ↦ (ZFSet.mem_inter.1 hx).1
  -- an extension changes the table at a small set of entries
  have hrv := hr.valid
  have hrs : lg r ⊆ A₀ ∩ B := by simpa using hrq.sub
  have hrA : lg r ⊆ A₀ := fun y hy ↦ (ZFSet.mem_inter.1 (hrs hy)).1
  have hrB : lg r ⊆ B := fun y hy ↦ (ZFSet.mem_inter.1 (hrs hy)).2
  obtain ⟨δ, hδ, hb, hδy⟩ := hr.exists_bound fun y hy ↦ (hBs y (hrB hy)).1
  have hδo := S.kO.mem hδ
  have hδV := trans hk hδ
  have hrV := hrv.tab.mem
  have hlV := S.lV
  have hnV : ln p ∈ V := trans omega_mem hp.valid.nat
  have hkV : ln r ∈ V := trans omega_mem hrv.nat
  have hdr : dd G ⊆ dd (fn r) := by simpa using hrq.dom
  let c := ZFSet.sep (fun z ↦ ∃ α ∈ dd G, ∃ i ∈ ln r, i ∉ ln p ∧
    z = ZFSet.pair (ZFSet.pair α i) (vl (fn r) α i) ∧
      ∃ ξ ∈ vl (fn r) S.κ i, α = apply e ξ) (N δ)
  have hcV : c ∈ V := sep_mem_of_definable (by zfdef) (hNV hδ)
  have hcN : c ⊆ N δ := ZFSet.sep_subset
  have hcf : IsFunction c := by
    refine ⟨fun z hz ↦ ?_, fun w y y' hy hy' ↦ ?_⟩
    · obtain ⟨-, α, -, i, -, -, rfl, -⟩ := ZFSet.mem_sep.1 hz
      exact ⟨_, _, rfl⟩
    · obtain ⟨-, α, -, i, -, -, h, -⟩ := ZFSet.mem_sep.1 hy
      obtain ⟨-, α', -, i', -, -, h', -⟩ := ZFSet.mem_sep.1 hy'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 h
      obtain ⟨h'', rfl⟩ := ZFSet.pair_inj.1 h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 h''
      rfl
  have hcs : c ⊆ ZFSet.prod (ZFSet.prod (dd G) ZFSet.omega) S.κ := fun z hz ↦ by
    obtain ⟨w, hw, y, hy, rfl⟩ := ZFSet.mem_prod.1 (hcN hz)
    obtain ⟨α, hα, i, hi, rfl⟩ := ZFSet.mem_prod.1 hw
    exact ZFSet.pair_mem_prod.2 ⟨ZFSet.pair_mem_prod.2 ⟨(ZFSet.mem_sep.1 hα).1, hi⟩,
      S.kO.isTransitive _ hδ hy⟩
  have ht : ZFSet.pair (ln r) c ∈ S.tasks G := (mem_tasks hG).2
    ⟨hrv.nat, hcV, hcs, (hNs hδ).subset hcV (hNV hδ) hcN, hcf⟩
  obtain ⟨hot, hod, hov⟩ := hG.over hcV hcf hcs
  have hval {α i : ZFSet.{u}} (hα : α ∈ dd G) (hi : i ∈ ZFSet.omega) :
      vl (over G c) α i = vl (fn r) α i := by
    by_cases hcd : ZFSet.pair α i ∈ dom c
    · rw [(hov α hα i hi).1 hcd]
      obtain ⟨y, hy⟩ := mem_dom.1 hcd
      refine (apply_eq_of_mem hcf hy).trans ?_
      obtain ⟨-, α', -, i', -, -, h, -⟩ := ZFSet.mem_sep.1 hy
      obtain ⟨h', rfl⟩ := ZFSet.pair_inj.1 h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 h'
      rfl
    · rw [(hov α hα i hi).2 hcd]
      by_cases hin : i ∈ ln p
      · simpa using (hrq.out α (by simpa using hα) i hi (.inl (by simpa using hin))).symm
      by_cases hir : i ∈ ln r
      swap
      · simpa using (hrq.out α (by simpa using hα) i hi (.inr hir)).symm
      obtain ⟨x, hx, h1, h2, h3⟩ := hrq.exists_point (isCond_cd.2 hv) hir (by simpa using hin)
      rw [lg_cd] at hx
      have hxA := (ZFSet.mem_inter.1 hx).1
      have hxI := hv₀.idx hxA
      have h3 := h3 α (by simpa using hα)
      by_cases hαx : α ∈ x
      swap
      · simpa using (h3.2 hαx).symm
      have hlδ := hb i hir
      obtain ⟨ξ, hξ, hξx, hαe⟩ := (het x hxA α hα).1 hαx
      have hξi : ξ ∈ vl (fn r) S.κ i := h1 ▸ ZFSet.mem_inter.2 ⟨hξx, hξ⟩
      have hξδ : ξ ∈ δ := hδo.isTransitive _ (hδo.isTransitive _ hlδ (hrv.lift i hir)) hξi
      have hvδ : vl (fn r) α i ∈ δ := by
        rw [h3.1 hαx]
        rcases S.top α (hG.sub hα) with h | rfl
        · exact hδo.isTransitive _ hlδ (h2 ▸ S.types.ot_lt hxI S.lmem hαx h)
        · exact h2 ▸ hlδ
      exact (hcd (mem_dom.2 ⟨vl (fn r) α i, ZFSet.mem_sep.2 ⟨ZFSet.pair_mem_prod.2
        ⟨ZFSet.pair_mem_prod.2 ⟨ZFSet.mem_sep.2 ⟨hα, ξ, hξδ, hαe⟩, hi⟩, hvδ⟩,
        α, hα, i, hir, hin, rfl, ξ, hξi, hαe⟩⟩)).elim
  have hw := isOrdinal_omega.isTransitive _ hrv.nat
  have hvr : S.Valid (ln r) (over G c) (lg r) := hv₀.replace hrv hrA hot hod
    (fun i hi ↦ hval hG.lmem (hw hi)) fun i hi ↦ hval hG.kmem (hw hi)
  have hgt := hgs _ ht
  have hm := hmeet _ ht
  unfold Meets at hm
  rw [fst_pair, snd_pair] at hm hgt
  obtain ⟨hv', hD'⟩ := hgt (hm.resolve_right fun h ↦
    h G (mem_tabs.2 hG) (fun _ h ↦ h) _ hrv.large hvr)
  refine hc _ hD' r hr ⟨by simp, ?_, ?_⟩
  · rw [fn_cd]
    refine (hot.sub_iff hrv.tab).2 ⟨hod ▸ hdr, fun α hα i hi ↦ ?_⟩
    exact (hval (hod ▸ hα) hi).symm
  · rw [lg_cd]
    exact fun y hy ↦ (hBs y (hrB hy)).2 δ (hδy y hy) hδ _ (ZFSet.pair_mem_prod.2
      ⟨hrv.nat, (mem_powersetIn (hNV hδ)).2 ⟨hcV, hcN⟩⟩) ht

end Setup

end TopologyByExample.Forcing.ProductModel
