/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductPrikry
public import TopologyByExample.Forcing.Extension.Decisions

/-!
# Functions on small sets in the extension

The Prikry property holds for fewer than `κ` families at once. Hence the forcing with small
tables adds no functions between members of `κ`, and regular cardinals below `κ` stay regular.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel CaptureHorizontal

namespace Setup

section Model

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S : Setup V}
  {F G A D X p q r s x y μ ξ : ZFSet.{u}}

/-- Fewer than `κ` dense properties for direct extensions have a common direct extension. -/
theorem exists_dir_all (hX : X ∈ S.κ) {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V Q)
    (h1 : ∀ x ∈ X, ∀ p, S.IsCond p → ∃ q, S.IsCond q ∧ Dir q p ∧ Q x q)
    (h2 : ∀ x ∈ X, ∀ p, S.IsCond p → Q x p → ∀ q, S.IsCond q → Dir q p → Q x q)
    (hp : S.IsCond p) : ∃ q, S.IsCond q ∧ Dir q p ∧ ∀ x ∈ X, Q x q := by
  have hv := S.definable_valid
  have hXV := trans S.kV hX
  have hXs := S.kO.isTransitive _ hX
  have hpt := hp.valid.tab
  have hF := hpt.mem
  have hn : ln p ∈ V := trans omega_mem hp.valid.nat
  obtain ⟨s, hs, hsf, hst, hsr⟩ := exists_chain (S := S)
    (R := fun x F₀ F' ↦ x ∈ X → fn p ⊆ F₀ → ∃ A ∈ S.U, S.Valid (ln p) F' A ∧ Q x (cd (ln p) F' A))
    (by zfdef [hv, hd]) (fun x _ F₀ hF₀ ↦ by
      by_cases h : x ∈ X ∧ fn p ⊆ F₀
      · obtain ⟨A, -, hA, -⟩ := hp.valid.enlarge hF₀ h.2 hp.valid.large
        obtain ⟨q, hq, hqp, hQ⟩ := h1 x h.1 _ (isCond_cd.2 hA)
        have hl : ln q = ln p := by simpa using hqp.len
        refine ⟨fn q, hq.valid.tab, by simpa using hqp.fn, fun _ _ ↦ ⟨lg q, hq.valid.large, ?_⟩⟩
        rw [← hl, ← hq.code]
        exact ⟨hq.valid, hQ⟩
      · exact ⟨F₀, hF₀, fun _ h ↦ h, fun h' h'' ↦ (h ⟨h', h''⟩).elim⟩) hpt
  have hfn := isFunction_of_isFunc hsf
  have hsub {ξ : ZFSet.{u}} (hξ : ξ ∈ S.κ) : apply s ξ ⊆ ZFSet.sUnion (ran s) := fun z hz ↦
    ZFSet.mem_sUnion.2 ⟨_, mem_ran.2 ⟨ξ, pair_apply_mem hfn (dom_eq_of_isFunc hsf ▸ hξ)⟩, hz⟩
  have h0 := S.wk ZFSet.omega_zero
  have hpG : fn p ⊆ ZFSet.sUnion (ran s) := by
    obtain ⟨G, -, h3, -, h4, -⟩ := hsr _ h0
    exact fun z hz ↦ hsub h0 (h4 (h3 hz))
  have hG := hst.mem
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hXV S.UV
    (P := fun x A ↦ S.Valid (ln p) (ZFSet.sUnion (ran s)) A ∧
      Q x (cd (ln p) (ZFSet.sUnion (ran s)) A)) (by zfdef [hv, hd]) fun x hx ↦ by
      obtain ⟨F₀, -, h3, -, -, h4⟩ := hsr x (hXs hx)
      obtain ⟨A, hA, hv, hQ⟩ := h4 hx h3
      obtain ⟨A', -, hv', hd'⟩ := hv.enlarge hst (hsub (hXs hx)) hA
      exact ⟨A', hv'.large, hv', h2 x hx _ (isCond_cd.2 hv) hQ _ (isCond_cd.2 hv') hd'⟩
  obtain ⟨A₀, -, hv₀, hd₀⟩ := hp.valid.enlarge hst hpG hp.valid.large
  rw [← hp.code] at hd₀
  obtain ⟨q, hq, hqp, hl, hf, hy⟩ := (isCond_cd.2 hv₀).shrink (S.base.ball_mem hX
    (R := fun x y ↦ y ∈ apply g x) (by zfdef) fun x hx ↦
      ⟨_, apply_mem_codomain hgf hx, fun _ h ↦ h⟩)
  rw [ln_cd] at hl
  rw [fn_cd] at hf
  refine ⟨q, hq, hqp.trans hd₀, fun x hx ↦ ?_⟩
  obtain ⟨hv, hQ⟩ := hgs x hx
  exact h2 x hx _ (isCond_cd.2 hv) hQ q hq
    ⟨by rw [hl, ln_cd], by rw [hf, fn_cd], by
      rw [lg_cd]; exact fun y hy' ↦ hy y hy' x hx⟩

variable (S) in
/-- There are conditions. -/
theorem exists_cond : ∃ p, S.IsCond p := by
  have hk := S.kV
  have hlV := S.lV
  have ha : ({S.κ, S.l} : ZFSet.{u}) ∈ V := insert_mem hk (singleton_mem hlV)
  obtain ⟨F, hF, hf, -⟩ := exists_table ha hk (R := fun _ _ _ ↦ True) (by zfdef)
    fun _ _ _ _ ↦ ⟨∅, S.wk ZFSet.omega_zero, trivial⟩
  have hd := dd_of_func hf
  have h01 : zfNat.{u} 1 ∈ S.κ := S.wk (zfNat_mem_omega 1)
  have hs : HasInjectionIn V ({S.κ, S.l} : ZFSet.{u}) S.κ := by
    refine hasInjectionIn_of_selector ha hk
      (P := fun x y ↦ (x = S.κ → y = ∅) ∧ (x ≠ S.κ → y = zfNat 1)) (by zfdef) (fun x _ ↦ ?_) ?_
    · by_cases h : x = S.κ
      · exact ⟨∅, S.wk ZFSet.omega_zero, fun _ ↦ rfl, fun h' ↦ (h' h).elim⟩
      · exact ⟨_, h01, fun h' ↦ (h h').elim, fun _ ↦ rfl⟩
    · intro x hx x' hx' y _ h h'
      have hne : (∅ : ZFSet.{u}) ≠ zfNat 1 := fun h ↦ by
        have := zfNat_injective.{u} (a₁ := 0) (a₂ := 1) h
        omega
      by_cases h1 : x = S.κ <;> by_cases h2 : x' = S.κ
      · exact h1.trans h2.symm
      · exact (hne ((h.1 h1).symm.trans (h'.2 h2))).elim
      · exact (hne ((h'.1 h2).symm.trans (h.2 h1))).elim
      · have e1 := (ZFSet.mem_pair.1 hx).resolve_left h1
        exact e1.trans ((ZFSet.mem_pair.1 hx').resolve_left h2).symm
  have ht : S.Tab F := ⟨hF, hd ▸ fun x hx ↦ (ZFSet.mem_pair.1 hx).elim (fun e ↦ e ▸ S.kL)
    fun e ↦ e ▸ S.lmem, hd ▸ hs, hd ▸ hf, hd ▸ ZFSet.mem_pair.2 (.inl rfl),
    hd ▸ ZFSet.mem_pair.2 (.inr rfl)⟩
  obtain ⟨A, hA, hg⟩ := S.ae_good
  have he {i : ZFSet.{u}} (h : i ∈ (∅ : ZFSet.{u})) : False := ZFSet.notMem_empty _ h
  obtain ⟨A', -, h⟩ := exists_valid ZFSet.omega_zero ht hA hg (fun _ _ _ h ↦ (he h).elim)
    (fun _ h ↦ (he h).elim) (fun _ h ↦ (he h).elim) fun _ h ↦ (he h).elim
  exact ⟨_, isCond_cd.2 h⟩

variable {H : Set ZFSet.{u}}

/-- Generic filters contain conditions. -/
theorem gen_cond (hH : IsGeneric S.poset H) : ∃ p ∈ H, S.IsCond p := by
  obtain ⟨p, hp, h, -⟩ := hH.meets_definable_denseBelow hH.one_mem S.definable_isCond
    fun q hq _ ↦ by
      rcases (S.mem_poset).1 hq with rfl | hq'
      · obtain ⟨p, hp⟩ := S.exists_cond
        exact ⟨p, (S.mem_poset).2 (.inr hp), S.poset_le.2 ⟨(S.mem_poset).2 (.inr hp), .inl rfl⟩, hp⟩
      · exact ⟨q, hq, .refl hq, hq'⟩
  exact ⟨p, hp, h⟩

/-- Members of the generic filter below a condition are conditions. -/
theorem le_iff (hp : S.IsCond p) : S.poset.Le q p ↔ S.IsCond q ∧ S.Ext q p :=
  S.poset_le_cond hp

theorem gen_directed (hH : IsGeneric S.poset H) (hp : p ∈ H) (hq : q ∈ H) (hpc : S.IsCond p)
    (hqc : S.IsCond q) : ∃ r ∈ H, S.IsCond r ∧ S.Ext r p ∧ S.Ext r q := by
  obtain ⟨r, hr, h1, h2⟩ := hH.directed hp hq
  have h1 := (le_iff hpc).1 h1
  exact ⟨r, hr, h1.1, h1.2, ((le_iff hqc).1 h2).2⟩

/-- A generic filter meets definable sets which are dense below one of its conditions. -/
theorem gen_meets (hH : IsGeneric S.poset H) (hp : p ∈ H) (hpc : S.IsCond p)
    {Q : ZFSet.{u} → Prop} (hQ : Definable1 V Q)
    (h : ∀ q, S.IsCond q → S.Ext q p → ∃ r, S.IsCond r ∧ S.Ext r q ∧ Q r) :
    ∃ r ∈ H, S.IsCond r ∧ S.Ext r p ∧ Q r := by
  obtain ⟨r, hr, hQr, hrp⟩ := hH.meets_definable_denseBelow hp hQ fun q _ hqp ↦ by
    obtain ⟨hq, hqp⟩ := (le_iff hpc).1 hqp
    obtain ⟨r, hr, hrq, hQ⟩ := h q hq hqp
    exact ⟨r, (S.mem_poset).2 (.inr hr), (le_iff hq).2 ⟨hr, hrq⟩, hQ⟩
  have := (le_iff hpc).1 hrp
  exact ⟨r, hr, this.1, this.2, hQr⟩

end Model

variable {M : CTM.{u}} {S : Setup M.carrier} {H : Set ZFSet.{u}} {X Y f μ : ZFSet.{u}}

/-- The values of a function in the extension are given by families of conditions in the
ground model. -/
theorem exists_fams (hH : IsGeneric S.poset H) (hX : X ∈ M.carrier) (hY : Y ∈ M.carrier)
    (hf : f ∈ (M.extend S.poset hH).carrier) (hff : ZFSet.IsFunc X Y f) :
    ∃ D ∈ M.carrier, IsFunction D ∧ dom D = X ∧ ∀ x ∈ X, S.Fam (apply D x) ∧
      ∃ p ∈ H, S.IsCond p ∧ ZFSet.pair p (apply f x) ∈ apply D x := by
  have hc := S.conds_mem
  have hext := S.definable_ext
  have hcY := prod_mem hc hY
  obtain ⟨E, hE, hmono, hEf⟩ := exists_decisions M S.poset hH hf (prod_mem hX hY)
  let R (x p y : ZFSet.{u}) : Prop := ZFSet.pair p (ZFSet.pair x y) ∈ E ∧
    ∀ q ∈ S.conds, S.Ext q p → ∀ y' ∈ Y, ZFSet.pair q (ZFSet.pair x y') ∈ E → y' = y
  have hR : Definable3 M.carrier R := by unfold R; zfdef [hext]
  obtain ⟨D, hD, hDf, hDs⟩ := exists_selector_of_definable hX (powersetIn_mem hcY)
    (P := fun x W ↦ ∀ p ∈ S.conds, ∀ y ∈ Y, ZFSet.pair p y ∈ W ↔ R x p y) (by zfdef [hR])
    fun x hx ↦ by
      have hxV := trans hX hx
      refine ⟨ZFSet.sep (fun w ↦ R x (fst w) (snd w)) (ZFSet.prod S.conds Y),
        (mem_powersetIn hcY).2 ⟨sep_mem_of_definable (by zfdef [hR]) hcY, ZFSet.sep_subset⟩,
        fun p hp y hy ↦ ?_⟩
      rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, fst_pair, snd_pair]
      exact and_iff_right ⟨hp, hy⟩
  refine ⟨D, hD, isFunction_of_isFunc hDf, dom_eq_of_isFunc hDf, fun x hx ↦ ?_⟩
  have hxV := trans hX hx
  obtain ⟨hW, hWs⟩ := (mem_powersetIn hcY).1 (apply_mem_codomain hDf hx)
  have hmonoE {p q z : ZFSet.{u}} (hp : S.IsCond p) (hq : S.IsCond q) (hqp : S.Ext q p)
      (h : ZFSet.pair p z ∈ E) : ZFSet.pair q z ∈ E := hmono p q z ((le_iff hp).2 ⟨hq, hqp⟩) h
  have hmem {p y : ZFSet.{u}} : ZFSet.pair p y ∈ apply D x ↔ p ∈ S.conds ∧ y ∈ Y ∧ R x p y := by
    constructor
    · intro h
      obtain ⟨hp, hy⟩ := ZFSet.pair_mem_prod.1 (hWs h)
      exact ⟨hp, hy, (hDs x hx p hp y hy).1 h⟩
    · rintro ⟨hp, hy, h⟩
      exact (hDs x hx p hp y hy).2 h
  refine ⟨⟨hW, fun p ξ q h hq hqp ↦ ?_, fun p ξ ξ' h h' ↦ ?_⟩, ?_⟩
  · obtain ⟨hp, hξ, h, h'⟩ := hmem.1 h
    exact hmem.2 ⟨mem_conds.2 hq, hξ, hmonoE (mem_conds.1 hp) hq hqp h, fun r hr hrq y' hy' hE ↦
      h' r hr (hrq.trans hqp (mem_conds.1 hr).len_sub) y' hy' hE⟩
  · obtain ⟨hp, hξ, h, -⟩ := hmem.1 h
    obtain ⟨-, -, -, h'⟩ := hmem.1 h'
    exact h' p hp (.refl _) ξ hξ h
  · have hy := apply_mem_codomain hff hx
    have hyV := trans hY hy
    have hin := pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hx)
    obtain ⟨p, hp, hpE⟩ := (hEf _ (ZFSet.pair_mem_prod.2 ⟨hx, hy⟩)).1 hin
    obtain ⟨p₀, hp₀, hc₀⟩ := gen_cond hH
    obtain ⟨p₁, hp₁, h1, h2⟩ := hH.directed hp₀ hp
    obtain ⟨hc₁, -⟩ := (le_iff hc₀).1 h1
    have hE₁ := hmono _ _ _ h2 hpE
    generalize hye : apply f x = y at hy hyV hin hpE hE₁ ⊢
    obtain ⟨q, hq, hqc, hqp, h⟩ := gen_meets hH hp₁ hc₁
      (Q := fun q ↦ (∀ r ∈ S.conds, S.Ext r q → ∀ y' ∈ Y, ZFSet.pair r (ZFSet.pair x y') ∈ E →
        y' = y) ∨ ∃ y' ∈ Y, y' ≠ y ∧ ZFSet.pair q (ZFSet.pair x y') ∈ E) (by zfdef [hext])
      fun q hq _ ↦ by
        by_cases h : ∃ r ∈ S.conds, S.Ext r q ∧ ∃ y' ∈ Y, y' ≠ y ∧
            ZFSet.pair r (ZFSet.pair x y') ∈ E
        · obtain ⟨r, hr, hrq, h⟩ := h
          exact ⟨r, mem_conds.1 hr, hrq, .inr h⟩
        · exact ⟨q, hq, .refl _, .inl fun r hr hrq y' hy' h' ↦ by_contra fun hne ↦
            h ⟨r, hr, hrq, y', hy', hne, h'⟩⟩
    refine ⟨q, hq, hqc, hmem.2 ⟨mem_conds.2 hqc, hy, hmonoE hc₁ hqc hqp hE₁,
      h.resolve_right ?_⟩⟩
    rintro ⟨y', hy', hne, h'⟩
    exact hne ((isFunction_of_isFunc hff).2 _ _ _
      ((hEf _ (ZFSet.pair_mem_prod.2 ⟨hx, hy'⟩)).2 ⟨q, hq, h'⟩) hin)

/-- No functions between members of `κ` are added. -/
theorem mem_ground (hH : IsGeneric S.poset H) (hX : X ∈ S.κ) (hμ : μ ∈ S.κ)
    (hf : f ∈ (M.extend S.poset hH).carrier) (hff : ZFSet.IsFunc X μ f) : f ∈ M.carrier := by
  have hk := S.kV
  have hXV := trans hk hX
  have hμV := trans hk hμ
  rcases ZFSet.eq_empty_or_nonempty X with rfl | ⟨x₀, hx₀⟩
  · have : f = ∅ := (ZFSet.eq_empty _).2 fun z hz ↦ by
      obtain ⟨x, hx, -⟩ := ZFSet.mem_prod.1 (hff.1 hz)
      exact ZFSet.notMem_empty _ hx
    exact this ▸ empty_mem _
  have h0 : ∅ ∈ μ := by
    have hy := apply_mem_codomain hff hx₀
    rcases (ZFSet.isOrdinal_empty).mem_or_subset (S.kO.mem hμ) with h | h
    · exact h
    · exact (ZFSet.notMem_empty _ (h hy)).elim
  obtain ⟨D, hD, -, -, hDx⟩ := exists_fams hH hXV hμV hf hff
  have hc := S.conds_mem
  have hext := S.definable_ext
  have hQ : Definable2 M.carrier fun x q ↦ ∃ ξ ∈ μ, S.Only (apply D x) μ q ξ := by
    unfold Only
    zfdef [hext]
  have hQ' : Definable1 M.carrier fun q ↦ ∀ x ∈ X, ∃ ξ ∈ μ, S.Only (apply D x) μ q ξ := by
    zfdef [hQ]
  obtain ⟨p₀, hp₀, hc₀⟩ := gen_cond hH
  obtain ⟨q, hq, hqc, -, h⟩ := gen_meets hH hp₀ hc₀ hQ' fun q hq _ ↦ by
    obtain ⟨r, hr, hrq, h⟩ := exists_dir_all hX hQ
      (fun x hx p hp ↦ (hDx x hx).1.prikry hμ h0 hp)
      (fun x _ p hp ⟨ξ, hξ, h⟩ q hq hqp ↦ ⟨ξ, hξ, h.mono (hqp.ext hq hp)⟩) hq
    exact ⟨r, hr, hrq.ext hr hq, h⟩
  have hqV := trans hc (mem_conds.2 hqc)
  have he : f = ZFSet.sep (fun w ↦ ∃ r ∈ S.conds, S.Ext r q ∧
      ZFSet.pair r (snd w) ∈ apply D (fst w)) (ZFSet.prod X μ) := by
    have key {x ξ : ZFSet.{u}} (hx : x ∈ X) (hξ : ξ ∈ μ) : ZFSet.pair x ξ ∈ f ↔
        ∃ r ∈ S.conds, S.Ext r q ∧ ZFSet.pair r ξ ∈ apply D x := by
      obtain ⟨hfam, p, hp, hpc, hpf⟩ := hDx x hx
      obtain ⟨r, -, hr, hrp, hrq⟩ := gen_directed hH hp hq hpc hqc
      have hrf := hfam.mono _ _ _ hpf hr hrp
      have hfn := isFunction_of_isFunc hff
      constructor
      · intro h
        exact ⟨r, mem_conds.2 hr, hrq, (apply_eq_of_mem hfn h) ▸ hrf⟩
      · rintro ⟨r', hr', hrq', h'⟩
        obtain ⟨ξ₀, -, ho⟩ := h x hx
        rw [ho r' hr' hrq' ξ hξ h',
          ← ho r (mem_conds.2 hr) hrq _ (apply_mem_codomain hff hx) hrf]
        exact pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hx)
    ext w
    constructor
    · intro hw
      obtain ⟨x, hx, ξ, hξ, rfl⟩ := ZFSet.mem_prod.1 (hff.1 hw)
      refine ZFSet.mem_sep.2 ⟨ZFSet.pair_mem_prod.2 ⟨hx, hξ⟩, ?_⟩
      rw [fst_pair, snd_pair]
      exact (key hx hξ).1 hw
    · intro hw
      obtain ⟨hw, h'⟩ := ZFSet.mem_sep.1 hw
      obtain ⟨x, hx, ξ, hξ, rfl⟩ := ZFSet.mem_prod.1 hw
      rw [fst_pair, snd_pair] at h'
      exact (key hx hξ).2 h'
  rw [he]
  exact sep_mem_of_definable (by zfdef [hext]) (prod_mem hXV hμV)

/-- Regular uncountable cardinals below `κ` stay regular. -/
theorem regular_below (hH : IsGeneric S.poset H) (hμ : μ ∈ S.κ)
    (hr : IsRegularUncountableIn M.carrier μ) :
    IsRegularUncountableIn (M.extend S.poset hH).carrier μ := by
  have hμs := S.kO.isTransitive _ hμ
  refine ⟨⟨⟨hr.1.1.1, fun α hα ⟨f, hf, hfi⟩ ↦ ?_⟩, hr.1.2.1, fun α hα f hf hff ↦ ?_⟩, hr.2⟩
  · exact hr.1.1.2 α hα ⟨f, mem_ground hH hμ (hμs hα) hf hfi.1, hfi⟩
  · exact hr.1.2.2 α hα f (mem_ground hH (hμs hα) hμ hf hff) hff

end Setup

end TopologyByExample.Forcing.ProductModel
