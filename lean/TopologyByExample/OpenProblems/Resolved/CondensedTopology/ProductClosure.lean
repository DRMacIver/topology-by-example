/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductStep
public import TopologyByExample.Forcing.Cardinals.ClosureOrdinals

/-!
# Closure of tables under small changes

A table with at most `κ` rows has only `κ` small changes, since `κ` is inaccessible. Chains of
tables of length `κ` have unions. So each table can be enlarged to one which meets all
requirements given by its own small changes.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel CaptureHorizontal

variable {V : Set ZFSet.{u}} [TransitiveModel V]

theorem definable_isFunction : Definable1 V IsFunction.{u} :=
  (Delta0Pred.isFunction trans nonempty 0).toDefinable

namespace Setup

variable (S : Setup V) {n m k F F' G A B p q r x X Y c t α i : ZFSet.{u}}

/-- Sets of size less than `κ` in the model. -/
def Sm (X : ZFSet.{u}) : Prop := ∃ γ ∈ S.κ, HasInjectionIn V X γ

theorem definable_sm : Definable1 V S.Sm := by
  have hi := definable_hasInjectionIn (V := V)
  unfold Sm
  zfdef [hi]

variable {S}

theorem Sm.subset (h : S.Sm Y) (hX : X ∈ V) (hY : Y ∈ V) (hs : X ⊆ Y) : S.Sm X := by
  obtain ⟨γ, hγ, h⟩ := h
  exact ⟨γ, hγ, hasInjectionIn_trans hX hY (trans S.kV hγ) (hasInjectionIn_of_subset hX hs) h⟩

theorem Sm.of_inj (h : S.Sm Y) (hX : X ∈ V) (hY : Y ∈ V) (hs : HasInjectionIn V X Y) :
    S.Sm X := by
  obtain ⟨γ, hγ, h⟩ := h
  exact ⟨γ, hγ, hasInjectionIn_trans hX hY (trans S.kV hγ) hs h⟩

variable (S) in
theorem sm_mem (h : X ∈ S.κ) : S.Sm X := ⟨X, h, hasInjectionIn_refl (trans S.kV h)⟩

theorem Sm.prod (hX : S.Sm X) (hY : S.Sm Y) (hXV : X ∈ V) (hYV : Y ∈ V) :
    S.Sm (ZFSet.prod X Y) := by
  obtain ⟨γ, hγ, h⟩ := hX
  obtain ⟨δ, hδ, h'⟩ := hY
  have hω := S.base.omega
  have hγV := trans S.kV hγ
  have hδV := trans S.kV hδ
  obtain ⟨μ, hμ, h1, h2, h3⟩ : ∃ μ ∈ S.κ, γ ⊆ μ ∧ δ ⊆ μ ∧ ZFSet.omega ⊆ μ := by
    have key {a b : ZFSet.{u}} (ha : a ∈ S.κ) (hb : b ∈ S.κ) :
        ∃ c ∈ S.κ, a ⊆ c ∧ b ⊆ c := by
      rcases (S.kO.mem ha).mem_or_subset (S.kO.mem hb) with h | h
      · exact ⟨b, hb, (S.kO.mem hb).isTransitive _ h, fun _ h ↦ h⟩
      · exact ⟨a, ha, fun _ h ↦ h, h⟩
    obtain ⟨c, hc, h1, h2⟩ := key hγ hδ
    obtain ⟨d, hd, h3, h4⟩ := key hc hω
    exact ⟨d, hd, fun _ h ↦ h3 (h1 h), fun _ h ↦ h3 (h2 h), h4⟩
  have hμV := trans S.kV hμ
  exact ⟨μ, hμ, hasInjectionIn_prod_of_infinite hμV (hasInjectionIn_of_subset omega_mem h3) hXV hYV
    (hasInjectionIn_trans hXV hγV hμV h (hasInjectionIn_of_subset hγV h1))
    (hasInjectionIn_trans hYV hδV hμV h' (hasInjectionIn_of_subset hδV h2))⟩

theorem Sm.power (hX : S.Sm X) (hXV : X ∈ V) : S.Sm (powersetIn V X) := by
  obtain ⟨γ, hγ, h⟩ := hX
  obtain ⟨δ, hδ, h'⟩ := S.base.power γ hγ
  have hγV := trans S.kV hγ
  exact ⟨δ, hδ, hasInjectionIn_trans (powersetIn_mem hXV) (powersetIn_mem hγV) (trans S.kV hδ)
    (hasInjectionIn_powersetIn_of_hasInjectionIn hXV hγV h) h'⟩

/-- A family of members of `κ` on a small set is bounded. -/
theorem Sm.bound (hX : S.Sm X) (hXV : X ∈ V) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 V P) (h : ∀ x ∈ X, ∃ y ∈ S.κ, P x y) :
    ∃ β ∈ S.κ, ∀ x ∈ X, ∃ y ∈ β, P x y := by
  obtain ⟨γ, hγ, hX⟩ := hX
  exact MillerReflect.regular_bound S.kV S.base.reg hγ hXV hX hd h

variable (S) in
/-- Sets of size at most `κ` have at most `κ` small subsets. -/
theorem small_subsets (hX : X ∈ V) (h : HasInjectionIn V X S.κ) :
    HasInjectionIn V (ZFSet.sep S.Sm (powersetIn V X)) S.κ := by
  obtain ⟨e, he, hei⟩ := h
  have hk := S.kV
  have hs := S.definable_sm
  have hP := powersetIn_mem (M := V) hX
  have hW : ZFSet.sep S.Sm (powersetIn V X) ∈ V := sep_mem_of_definable hs hP
  refine hasInjectionIn_of_cover hk S.base.reg.1 S.wk hW hk (hasInjectionIn_refl hk)
    (R := fun δ c ↦ ∀ x ∈ c, apply e x ∈ δ) (by zfdef) (fun c hc ↦ ?_) fun δ hδ ↦ ?_
  · obtain ⟨hc, hcs⟩ := ZFSet.mem_sep.1 hc
    obtain ⟨hcV, hcX⟩ := (mem_powersetIn hX).1 hc
    obtain ⟨β, hβ, h⟩ := hcs.bound hcV (P := fun x y ↦ y = apply e x) (by zfdef)
      fun x hx ↦ ⟨_, apply_mem_codomain hei.1 (hcX hx), rfl⟩
    refine ⟨β, hβ, fun x hx ↦ ?_⟩
    obtain ⟨y, hy, rfl⟩ := h x hx
    exact hy
  · have hδV := trans hk hδ
    have hW' := sep_mem_of_definable (P := fun c ↦ ∀ x ∈ c, apply e x ∈ δ) (by zfdef) hW
    obtain ⟨γ, hγ, hi⟩ := S.base.power δ hδ
    have hγV := trans hk hγ
    refine hasInjectionIn_trans hW' (powersetIn_mem hδV) hk ?_ (hasInjectionIn_trans
      (powersetIn_mem hδV) hγV hk hi (hasInjectionIn_of_subset hγV (S.kO.isTransitive _ hγ)))
    refine hasInjectionIn_of_selector hW' (powersetIn_mem hδV)
      (P := fun c d ↦ ∀ x ∈ X, x ∈ c ↔ apply e x ∈ d) (by zfdef) (fun c hc ↦ ?_)
      fun c hc c' hc' d _ h h' ↦ ?_
    · obtain ⟨hc, hcd⟩ := ZFSet.mem_sep.1 hc
      obtain ⟨hcV, hcX⟩ := (mem_powersetIn hX).1 (ZFSet.mem_sep.1 hc).1
      refine ⟨ZFSet.sep (fun ξ ↦ ∃ x ∈ c, ξ = apply e x) δ, (mem_powersetIn hδV).2
        ⟨sep_mem_of_definable (by zfdef) hδV, ZFSet.sep_subset⟩, fun x hx ↦
          ⟨fun h ↦ ZFSet.mem_sep.2 ⟨hcd x h, x, h, rfl⟩, fun h ↦ ?_⟩⟩
      obtain ⟨-, x', hx', he'⟩ := ZFSet.mem_sep.1 h
      exact hei.apply_inj hx (hcX hx') he' ▸ hx'
    · have h1 := ((mem_powersetIn hX).1 (ZFSet.mem_sep.1 (ZFSet.mem_sep.1 hc).1).1).2
      have h2 := ((mem_powersetIn hX).1 (ZFSet.mem_sep.1 (ZFSet.mem_sep.1 hc').1).1).2
      ext x
      exact ⟨fun hx ↦ (h' x (h1 hx)).2 ((h x (h1 hx)).1 hx),
        fun hx ↦ (h x (h2 hx)).2 ((h' x (h2 hx)).1 hx)⟩

/-- Unions of chains of at most `κ` tables are tables. -/
theorem tab_sUnion (hX : X ∈ V) (hne : F ∈ X) (hs : HasInjectionIn V X S.κ)
    (ht : ∀ F ∈ X, S.Tab F) (hc : ∀ F ∈ X, ∀ G ∈ X, F ⊆ G ∨ G ⊆ F) :
    S.Tab (ZFSet.sUnion X) := by
  have hk := S.kV
  have hU := sUnion_mem hX
  have hfn := isFunction_sUnion (fun F hF ↦ isFunction_of_isFunc (ht F hF).func) hc
  have hd (α) : α ∈ dd (ZFSet.sUnion X) ↔ ∃ G ∈ X, α ∈ dd G := by
    simp only [dd, mem_dom, ZFSet.mem_sUnion]
    exact ⟨fun ⟨i, y, G, hG, h⟩ ↦ ⟨G, hG, i, y, h⟩, fun ⟨G, hG, i, y, h⟩ ↦ ⟨i, y, G, hG, h⟩⟩
  have hdV : dd (ZFSet.sUnion X) ∈ V := dom_mem (dom_mem hU)
  refine ⟨hU, fun α hα ↦ ?_, ?_, ⟨fun z hz ↦ ?_, fun z hz ↦ ?_⟩, (hd _).2 ⟨F, hne, (ht F hne).kmem⟩,
    (hd _).2 ⟨F, hne, (ht F hne).lmem⟩⟩
  · obtain ⟨G, hG, h⟩ := (hd α).1 hα
    exact (ht G hG).sub h
  · refine hasInjectionIn_of_cover hk S.base.reg.1 S.wk hdV hX hs (R := fun G α ↦ α ∈ dd G)
      (by zfdef) (fun α hα ↦ (hd α).1 hα) fun G hG ↦ ?_
    have h := sep_mem_of_definable (P := fun α ↦ α ∈ dd G) (by
      have := (ht G hG).mem
      zfdef) hdV
    exact hasInjectionIn_trans h (dom_mem (dom_mem (ht G hG).mem)) hk
      (hasInjectionIn_of_subset h fun _ h ↦ (ZFSet.mem_sep.1 h).2) (ht G hG).size
  · obtain ⟨G, hG, hz⟩ := ZFSet.mem_sUnion.1 hz
    obtain ⟨w, hw, y, hy, rfl⟩ := ZFSet.mem_prod.1 ((ht G hG).func.1 hz)
    obtain ⟨α, hα, i, hi, rfl⟩ := ZFSet.mem_prod.1 hw
    exact ZFSet.pair_mem_prod.2 ⟨ZFSet.pair_mem_prod.2 ⟨(hd α).2 ⟨G, hG, hα⟩, hi⟩, hy⟩
  · obtain ⟨α, hα, i, hi, rfl⟩ := ZFSet.mem_prod.1 hz
    obtain ⟨G, hG, hα⟩ := (hd α).1 hα
    exact ⟨_, ZFSet.mem_sUnion.2 ⟨G, hG, pair_vl_mem (ht G hG).func hα hi⟩,
      fun y hy ↦ hfn.2 _ _ _ hy (ZFSet.mem_sUnion.2 ⟨G, hG, pair_vl_mem (ht G hG).func hα hi⟩)⟩

/-- A chain of tables of length `κ` in which each requirement is met. -/
theorem exists_chain {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable3 V R)
    (h : ∀ ξ ∈ S.κ, ∀ F, S.Tab F → ∃ F', S.Tab F' ∧ F ⊆ F' ∧ R ξ F F') (hF : S.Tab F) :
    ∃ s ∈ V, ZFSet.IsFunc S.κ S.tabs s ∧ S.Tab (ZFSet.sUnion (ran s)) ∧
      ∀ ξ ∈ S.κ, ∃ G, S.Tab G ∧ F ⊆ G ∧ (∀ η ∈ ξ, apply s η ⊆ G) ∧ G ⊆ apply s ξ ∧
        R ξ G (apply s ξ) := by
  have hk := S.kV
  have hFV := hF.mem
  let W (r : ZFSet.{u}) := ZFSet.sUnion (insert F (ran r))
  have hW {ξ r : ZFSet.{u}} (hξ : ξ ∈ S.κ) (hr : r ∈ V) (hrf : ZFSet.IsFunc ξ S.tabs r)
      (hs : ∀ η ∈ ξ, W (restrict r η) ⊆ apply r η) : S.Tab (W r) := by
    have hξV := trans hk hξ
    have hξo := S.kO.mem hξ
    have hfn := isFunction_of_isFunc hrf
    have hrd := dom_eq_of_isFunc hrf
    have hX := insert_mem hFV (ran_mem hr)
    have hmem {G : ZFSet.{u}} (hG : G ∈ insert F (ran r)) :
        G = F ∨ ∃ η ∈ ξ, G = apply r η := by
      refine (ZFSet.mem_insert_iff.1 hG).imp id fun h ↦ ?_
      obtain ⟨η, hη, h⟩ := (mem_ran_iff hfn).1 h
      exact ⟨η, hrd ▸ hη, h⟩
    have h1 {η : ZFSet.{u}} (hη : η ∈ ξ) : F ⊆ apply r η := fun z hz ↦
      hs η hη (ZFSet.mem_sUnion.2 ⟨F, ZFSet.mem_insert _ _, hz⟩)
    have h2 {η ζ : ZFSet.{u}} (hη : η ∈ ξ) (hζ : ζ ∈ η) : apply r ζ ⊆ apply r η := fun z hz ↦ by
      refine hs η hη (ZFSet.mem_sUnion.2 ⟨apply r ζ, ZFSet.mem_insert_of_mem _ ?_, hz⟩)
      have hζξ := hξo.isTransitive _ hη hζ
      exact mem_ran.2 ⟨ζ, pair_mem_restrict.2 ⟨pair_apply_mem hfn (hrd.symm ▸ hζξ), hζ⟩⟩
    refine tab_sUnion hX (ZFSet.mem_insert F _) ?_ (fun G hG ↦ ?_) fun G hG G' hG' ↦ ?_
    · have : (insert F (ran r) : ZFSet.{u}) = {F} ∪ ran r := by
        ext x
        simp [ZFSet.mem_union, ZFSet.mem_insert_iff]
      rw [this]
      refine hasInjectionIn_union_of_card hk S.base.reg.1 S.wk (singleton_mem hFV) (ran_mem hr) ?_
        (hasInjectionIn_trans (ran_mem hr) hξV hk (hasInjectionIn_ran_of_func hξV hr hrf)
          (hasInjectionIn_of_subset hξV (S.kO.isTransitive _ hξ)))
      exact hasInjectionIn_of_selector (singleton_mem hFV) hk (P := fun _ y ↦ y = ∅) (by zfdef)
        (fun _ _ ↦ ⟨∅, S.wk ZFSet.omega_zero, rfl⟩) fun x hx y hy _ _ _ _ ↦
          (ZFSet.mem_singleton.1 hx).trans (ZFSet.mem_singleton.1 hy).symm
    · rcases hmem hG with rfl | ⟨η, hη, rfl⟩
      · exact hF
      · exact mem_tabs.1 (apply_mem_codomain hrf hη)
    · rcases hmem hG with rfl | ⟨η, hη, rfl⟩ <;> rcases hmem hG' with rfl | ⟨ζ, hζ, rfl⟩
      · exact .inl fun _ h ↦ h
      · exact .inl (h1 hζ)
      · exact .inr (h1 hη)
      · rcases ZFSet.IsOrdinal.mem_trichotomous (hξo.mem hη) (hξo.mem hζ) with h | rfl | h
        · exact .inl (h2 hζ h)
        · exact .inl fun _ h ↦ h
        · exact .inr (h2 hη h)
  obtain ⟨s, hs, hst⟩ := exists_ord_seq_of_step hk S.kO S.tabs_mem (mem_tabs.2 hF)
    (Step := fun ξ r y ↦ W r ⊆ y ∧ R ξ (W r) y) (by unfold W; zfdef [hd])
    fun ξ hξ r hr hrf hstep ↦ by
      obtain ⟨F', hF', h1, h2⟩ := h ξ hξ (W r) (hW hξ hr hrf fun η hη ↦ (hstep η hη).1)
      exact ⟨F', mem_tabs.2 hF', h1, h2⟩
  obtain ⟨hs, hsf⟩ := (mem_funsIn hk S.tabs_mem).1 hs
  have hfn := isFunction_of_isFunc hsf
  have hsd := dom_eq_of_isFunc hsf
  have hrest {ξ : ZFSet.{u}} (hξ : ξ ∈ S.κ) : S.Tab (W (restrict s ξ)) := by
    have hξs := S.kO.isTransitive _ hξ
    have hr : ZFSet.IsFunc ξ S.tabs (restrict s ξ) := isFunc_restrict_of_subset hsf hξs
    refine hW hξ (restrict_mem hs (trans hk hξ)) hr fun η hη ↦ ?_
    rw [apply_restrict hfn (hsd.symm ▸ hξs hη) hη,
      restrict_restrict_of_subset ((S.kO.mem hξ).isTransitive _ hη)]
    exact (hst η (hξs hη)).1
  have hin {ξ η : ZFSet.{u}} (hξ : ξ ∈ S.κ) (hη : η ∈ ξ) : apply s η ⊆ W (restrict s ξ) :=
    fun z hz ↦ ZFSet.mem_sUnion.2 ⟨apply s η, ZFSet.mem_insert_of_mem _ (mem_ran.2 ⟨η,
      pair_mem_restrict.2 ⟨pair_apply_mem hfn (hsd.symm ▸ S.kO.isTransitive _ hξ hη), hη⟩⟩), hz⟩
  have hmono {ξ η : ZFSet.{u}} (hξ : ξ ∈ S.κ) (hη : η ∈ ξ) : apply s η ⊆ apply s ξ :=
    fun z hz ↦ (hst ξ hξ).1 (hin hξ hη hz)
  refine ⟨s, hs, hsf, ?_, fun ξ hξ ↦ ⟨W (restrict s ξ), hrest hξ, fun z hz ↦
    ZFSet.mem_sUnion.2 ⟨F, ZFSet.mem_insert _ _, hz⟩, fun η hη ↦ hin hξ hη, (hst ξ hξ).1,
      (hst ξ hξ).2⟩⟩
  have h0 := S.wk ZFSet.omega_zero
  refine tab_sUnion (F := apply s ∅) (ran_mem hs)
    (mem_ran.2 ⟨∅, pair_apply_mem hfn (hsd.symm ▸ h0)⟩)
    (hasInjectionIn_ran_of_func hk hs hsf) (fun G hG ↦ ?_) fun G hG G' hG' ↦ ?_
  · obtain ⟨η, hη, rfl⟩ := (mem_ran_iff hfn).1 hG
    exact mem_tabs.1 (apply_mem_codomain hsf (hsd ▸ hη))
  · obtain ⟨η, hη, rfl⟩ := (mem_ran_iff hfn).1 hG
    obtain ⟨ζ, hζ, rfl⟩ := (mem_ran_iff hfn).1 hG'
    rw [hsd] at hη hζ
    rcases ZFSet.IsOrdinal.mem_trichotomous (S.kO.mem hη) (S.kO.mem hζ) with h | rfl | h
    · exact .inl (hmono hζ h)
    · exact .inl fun _ h ↦ h
    · exact .inr (hmono hη h)

end Setup

end TopologyByExample.Forcing.ProductModel
