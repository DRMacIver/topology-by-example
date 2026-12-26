/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Relations

public import TopologyByExample.Wip.EightModels.Mixed.System.Definable
public import TopologyByExample.Wip.EightModels.Mixed.Towers.Views

/-!
# Amalgamation of conditions at the stage of a thread

Let `σ` be a cut at which threads are formed. If at arbitrarily late cuts every extension of the
condition `x` has a common reduct with the condition `z`, then `x` and `z` are compatible. The
common extension is the thread of all common members of the views of `x` and `z`.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel

namespace Frame

variable {M : CTM.{u}} {F : Frame M} {C a e e' g h h' k k' p p' q q' r w θ ν σ : ZFSet.{u}}

/-- The pair of `k` and `p` belongs to the views at `θ` of both conditions. -/
def Common (F : Frame M) (C σ e q g r θ k p : ZFSet.{u}) : Prop :=
  F.Vw C σ e q θ k p ∧ F.Vw C σ g r θ k p

variable (hC : F.IsSystem C) (hσ : σ ∈ F.κ) (hZ : σ ∈ F.Z)

include hC hσ hZ

/-- Common members of late views exist below all conditions which are above an extension of the
first condition. -/
theorem exists_common (he : InH C (insert σ σ) e) (hg : InH C (insert σ σ) g) (hq : F.Pre σ q)
    (hr : F.Pre σ r) (H : ∀ e' q', InH C (insert σ σ) e' → F.Pre σ q' → F.LE C e' q' e q →
      ∀ ν ∈ σ, ∃ θ, F.Cut σ θ ∧ ν ∈ θ ∧ ∃ k p, F.Rd C σ θ k p e' q' ∧ F.Rd C σ θ k p g r) :
    ∃ ν ∈ σ, ∀ θ, F.Cut σ θ → ν ∈ θ →
      (∀ k p, F.Common C σ e q g r θ k p → ∃ h' q', InH C (insert σ σ) h' ∧ F.Pre σ q' ∧
        F.LE C h' q' e q ∧ F.LE C h' q' k p) ∧
      ∀ h' q' a w, InH C (insert σ σ) h' → F.Pre σ q' → InH C θ a → F.Pre σ w →
        F.LE C h' q' e q → F.LE C h' q' a w →
          ∃ k p, F.Common C σ e q g r θ k p ∧ F.LE C k p a w := by
  have hσo := F.κ_ord.mem hσ
  have hs := insert_subset_κ hσ
  obtain ⟨ν₁, hν₁, h₁⟩ := exists_views hC hσ hZ he hq
  obtain ⟨ν₂, hν₂, h₂⟩ := exists_views hC hσ hZ hg hr
  obtain ⟨ν, hν, h₃, h₄⟩ := exists_bound hσo hν₁ hν₂
  refine ⟨insert ν ν, (F.limit σ hZ).2 ν hν, fun θ hθ hνθ ↦ ?_⟩
  have hθo := hσo.mem hθ.1
  have hνθ' : ν ∈ θ := hθo.isTransitive _ hνθ (ZFSet.mem_insert _ _)
  have hlt {x : ZFSet.{u}} (hx : x ∈ σ) (hxν : x ⊆ ν) : x ∈ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hσo.mem hx) hθo with h | h | h
    · exact h
    · exact (ZFSet.mem_irrefl _ (hxν (h ▸ hνθ'))).elim
    · exact (ZFSet.mem_irrefl _ (hxν ((hσo.mem hx).isTransitive _ h hνθ'))).elim
  have h₁ := h₁ θ hθ (hlt hν₁ h₃)
  have h₂ := h₂ θ hθ (hlt hν₂ h₄)
  refine ⟨fun k p h ↦ h₁.1 k p h.1, fun h' q' a w hh' hq' ha hw h₅ h₆ ↦ ?_⟩
  -- a common reduct at a later cut
  obtain ⟨θ', hθ', hθθ', k, p, hk, hk'⟩ := H h' q' hh' hq' h₅ θ hθ.1
  have hθ's := hθ'.subset hσ
  have hθs := hθ.subset hσ
  obtain ⟨y, t, hy, ht, h₇, h₈⟩ := hk.2.2 k p hk.1 hk.2.1
    (LE.refl hC ((hk.1.mono hθ's).mono hs) hk.2.1.1)
  have haθ' := ha.mono ((hσo.mem hθ'.1).isTransitive _ hθθ')
  have h₉ := h₇.trans hC (hy.mono hs) (hh'.mono hs) ((ha.mono hθs).mono hs) h₆
  obtain ⟨k₁, p₁, hk₁, h₁₀, h₁₁⟩ := exists_rd hC hσ hθ' hy ht hk.1 haθ' hk.2.1 hw h₈ h₉
  -- its reduct at the given cut
  obtain ⟨k₂, p₂, hk₂, h₁₂, -⟩ := exists_rd hC hσ hθ (hk₁.1.mono hθ's) hk₁.2.1 ha ha hw hw h₁₁ h₁₁
  have hk₁g : F.Rd C σ θ' k₁ p₁ g r := hk'.mono hC hσ hθ' hk₁.1 hk₁.2.1 h₁₀
  have hup {x s : ZFSet.{u}} (hx : F.Rd C σ θ' k₁ p₁ x s) (hxs : InH C (insert σ σ) x) :
      F.Rd C σ θ k₂ p₂ x s := by
    refine ⟨hk₂.1, hk₂.2.1, fun k₃ p₃ hk₃ hp₃ hle ↦ ?_⟩
    obtain ⟨y₁, t₁, hy₁, ht₁, h₁₃, h₁₄⟩ := hk₂.2.2 k₃ p₃ hk₃ hp₃ hle
    obtain ⟨k₄, p₄, hk₄, h₁₅, h₁₆⟩ := exists_rd hC hσ hθ' hy₁ ht₁ hk₁.1
      (hk₃.mono ((hσo.mem hθ'.1).isTransitive _ hθθ')) hk₁.2.1 hp₃ h₁₃ h₁₄
    obtain ⟨y₂, t₂, hy₂, ht₂, h₁₇, h₁₈⟩ := hx.2.2 k₄ p₄ hk₄.1 hk₄.2.1 h₁₅
    exact ⟨y₂, t₂, hy₂, ht₂, h₁₇, h₁₈.trans hC (hy₂.mono hs) ((hk₄.1.mono hθ's).mono hs)
      ((hk₃.mono hθs).mono hs) h₁₆⟩
  obtain ⟨y₁, t₁, hy₁, ht₁, h₁₃, h₁₄⟩ := (hup hk₁ hy).2.2 k₂ p₂ hk₂.1 hk₂.2.1
    (LE.refl hC ((hk₂.1.mono hθs).mono hs) hk₂.2.1.1)
  obtain ⟨k₃, p₃, hk₃, h₁₅⟩ := h₁.2 y₁ t₁ k₂ p₂ hy₁ ht₁ hk₂.1 hk₂.2.1
    (h₁₃.trans hC (hy₁.mono hs) (hy.mono hs) (he.mono hs)
      (h₇.trans hC (hy.mono hs) (hh'.mono hs) (he.mono hs) h₅)) h₁₄
  obtain ⟨y₂, t₂, hy₂, ht₂, h₁₆, h₁₇⟩ := (hup hk₁g hg).2.2 k₃ p₃ hk₃.tail hk₃.pre h₁₅
  obtain ⟨k₄, p₄, hk₄, h₁₈⟩ := h₂.2 y₂ t₂ k₃ p₃ hy₂ ht₂ hk₃.tail hk₃.pre h₁₆ h₁₇
  have hκ {x : ZFSet.{u}} (hx : InH C θ x) := (hx.mono hθs).mono hs
  exact ⟨k₄, p₄, ⟨hk₃.down hC hσ he (fun B hB ↦ thread_of hC hσ hZ (hB ▸ he)) hθ hk₄.tail hk₄.pre
    h₁₈, hk₄⟩, h₁₈.trans hC (hκ hk₄.tail) (hκ hk₃.tail) (hκ ha)
      (h₁₅.trans hC (hκ hk₃.tail) (hκ hk₂.1) (hκ ha) h₁₂)⟩

/-- **Amalgamation.** If every extension of the first condition has, at arbitrarily late cuts, a
common reduct with the second one, then the two conditions are compatible. -/
theorem exists_amalgam (he : InH C (insert σ σ) e) (hg : InH C (insert σ σ) g) (hq : F.Pre σ q)
    (hr : F.Pre σ r) (H : ∀ e' q', InH C (insert σ σ) e' → F.Pre σ q' → F.LE C e' q' e q →
      ∀ ν ∈ σ, ∃ θ, F.Cut σ θ ∧ ν ∈ θ ∧ ∃ k p, F.Rd C σ θ k p e' q' ∧ F.Rd C σ θ k p g r) :
    ∃ h p, InH C (insert σ σ) h ∧ F.Pre σ p ∧ F.LE C h p e q ∧ F.LE C h p g r := by
  have hσo := F.κ_ord.mem hσ
  have hσM := trans F.κ_mem hσ
  have hs := insert_subset_κ hσ
  have hO := orders_κ hC
  obtain ⟨ν, hν, hlate⟩ := exists_common hC hσ hZ he hg hq hr H
  have heq : F.LE C e q e q := LE.refl hC (he.mono hs) hq.1
  have h1 : F.Pre σ ∅ := ⟨F.one ▸ F.P.one_mem_P, fun x hx ↦ by simp [mem_dom] at hx⟩
  obtain ⟨θ₀, hθ₀, hνθ₀⟩ := exists_cut hσ hZ hν
  obtain ⟨m, s, hm, -⟩ := (hlate θ₀ hθ₀ hνθ₀).2 e q ∅ ∅ he hq inH_empty h1 heq
    ⟨F.one ▸ F.P.le_one _ hq.1, hLe_empty⟩
  have hs' := hm.1.pre
  let Inc (p : ZFSet.{u}) : Prop := ∀ t ∈ F.P.P, F.P.Le t p → ¬ F.P.Le t s
  let Φ (z : ZFSet.{u}) : Prop := ∃ θ ∈ M.carrier, ∃ k ∈ M.carrier, ∃ p ∈ M.carrier,
    z = ZFSet.pair θ (ZFSet.pair k p) ∧ F.Cut σ θ ∧ ν ∈ θ ∧ InH C θ k ∧ F.Pre σ p ∧
      (Inc p ∨ F.Common C σ e q g r θ k p)
  let N := ZFSet.prod σ (ZFSet.prod (tails C σ) F.P.P)
  have hN : N ∈ M.carrier := prod_mem hσM (prod_mem (tails_mem hC.mem hσM) F.P.P_mem)
  have hΦ : Definable1 M.carrier Φ := by
    have hc := DefTerm.const (V := M.carrier) hC.mem
    have hx := DefTerm.const (V := M.carrier) hσM
    have hle := definable_le F.P
    have hv {a b : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier) :
        DefinablePred M.carrier fun ρ ↦ F.Vw C σ a b (ρ 2) (ρ 1) (ρ 0) :=
      ((definable_inH.app hc (.var 2) (.var 1)).and ((definable_pre hx (.var 0)).and
        ((hle.app (.var 0) (.const hb)).and (definable_inV hc hx (.const ha) (.var 2) (.var 1)
          (.var 0))))).of_iff fun _ _ ↦ ⟨fun h ↦ ⟨h.1, h.2.1, h.2.2.1, h.2.2.2⟩,
            fun h ↦ ⟨h.tail, h.pre, h.le, h.inV⟩⟩
    refine .ex' (.ex' (.ex' (.and (.eq' (.var 3) (.pair (.var 2) (.pair (.var 1) (.var 0))))
      (.and (definable_cut hx (.var 2)) (.and (.mem' (.const (trans hσM hν)) (.var 2)) (.and
        (definable_inH.app hc (.var 2) (.var 1)) (.and (definable_pre hx (.var 0)) (.or ?_
          (.and (hv (he.mem hC.mem) (trans F.P.P_mem hq.1)) (hv (hg.mem hC.mem)
            (trans F.P.P_mem hr.1)))))))))))
    exact .ball' (.const F.P.P_mem) (.imp (hle.app (.var 0) (.var 1)) (.not (hle.app (.var 0)
      (.const (trans F.P.P_mem hs'.1)))))
  let B := ZFSet.sep Φ N
  have hmem {θ k p : ZFSet.{u}} : ZFSet.pair θ (ZFSet.pair k p) ∈ B ↔ F.Cut σ θ ∧ ν ∈ θ ∧
      InH C θ k ∧ F.Pre σ p ∧ (Inc p ∨ F.Common C σ e q g r θ k p) := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, θ', -, h', -, q', -, he, H⟩
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact H
    · intro H
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨H.1.1, ZFSet.pair_mem_prod.mpr
        ⟨mem_tails.mpr (H.2.2.1.mono (hσo.isTransitive _ H.1.1)), H.2.2.2.1.1⟩⟩, θ,
          trans hσM H.1.1, k, H.2.2.1.mem hC.mem, p, trans F.P.P_mem H.2.2.2.1.1, rfl, H⟩
  have hκ {θ x : ZFSet.{u}} (hθ : F.Cut σ θ) (hx : InH C θ x) := (hx.mono (hθ.subset hσ)).mono hs
  have hinc {p p' : ZFSet.{u}} (h : Inc p) (hp : F.P.Le p' p) : Inc p' :=
    fun t ht htp ↦ h t ht (htp.trans hp)
  have hB : F.IsThread C σ B := by
    refine ⟨sep_mem_of_definable hΦ hN, fun z hz ↦ ?_, fun θ h q₁ h' q' hz hh' hq' hq hle ↦ ?_,
      fun θ h q₁ θ₁ hz hθθ₁ hθ₁ ↦ ?_, ⟨θ₀, hθ₀, fun q₁ hq₁ ↦ ?_⟩, θ₀, hθ₀,
      fun θ₁ θ hθ₁ hs₀ hθθ₁ h q₁ h' q' hh hq hz hle₁ hle₂ ↦ ?_⟩
    · obtain ⟨-, θ, -, h, -, q, -, he, h₁, -, h₂, h₃, -⟩ := ZFSet.mem_sep.mp hz
      exact ⟨θ, h, q, he, h₁, h₂, h₃⟩
    · obtain ⟨hθ, hν', hh, hq₁, h₁⟩ := hmem.mp hz
      refine hmem.mpr ⟨hθ, hν', hh', hq', h₁.imp (hinc · hq) fun h₂ ↦ ⟨?_, ?_⟩⟩
      · exact h₂.1.down hC hσ he (fun B hB ↦ thread_of hC hσ hZ (hB ▸ he)) hθ hh' hq' ⟨hq, hle⟩
      · exact h₂.2.down hC hσ hg (fun B hB ↦ thread_of hC hσ hZ (hB ▸ hg)) hθ hh' hq' ⟨hq, hle⟩
    · obtain ⟨hθ, hν', hh, hq₁, h₁⟩ := hmem.mp hz
      have hsub := (hσo.mem hθ₁.1).isTransitive _ hθθ₁
      rcases h₁ with h₁ | h₁
      · exact ⟨h, q₁, hmem.mpr ⟨hθ₁, hsub hν', hh.mono hsub, hq₁, .inl h₁⟩, F.P.le_refl _ hq₁.1,
          hO.refl h (hκ hθ hh) q₁ hq₁.1⟩
      · obtain ⟨h₂, q₂, hh₂, hq₂, h₃, h₄⟩ := (hlate θ hθ hν').1 h q₁ h₁
        obtain ⟨k, p, hkp, hle⟩ := (hlate θ₁ hθ₁ (hsub hν')).2 h₂ q₂ h q₁ hh₂ hq₂ (hh.mono hsub)
          hq₁ h₃ h₄
        exact ⟨k, p, hmem.mpr ⟨hθ₁, hsub hν', hkp.1.tail, hkp.1.pre, .inr hkp⟩, hle⟩
    · by_cases h : Inc q₁
      · exact ⟨∅, q₁, hmem.mpr ⟨hθ₀, hνθ₀, inH_empty, hq₁, .inl h⟩, F.P.le_refl _ hq₁.1⟩
      · simp only [Inc, not_forall, not_not] at h
        obtain ⟨t, ht, h₁, h₂⟩ := h
        have hr₁ := F.restrict_mono _ _ h₁ σ hσ
        have hr₂ := F.restrict_mono _ _ h₂ σ hσ
        rw [hq₁.restrict_eq] at hr₁
        rw [hs'.restrict_eq] at hr₂
        have ht' := pre_restrict hσ ht
        have hle := LE.of_le hC (hκ hθ₀ hm.1.tail) hr₂
        exact ⟨m, _, hmem.mpr ⟨hθ₀, hνθ₀, hm.1.tail, ht', .inr
          ⟨hm.1.down hC hσ he (fun B hB ↦ thread_of hC hσ hZ (hB ▸ he)) hθ₀ hm.1.tail ht' hle,
            hm.2.down hC hσ hg (fun B hB ↦ thread_of hC hσ hZ (hB ▸ hg)) hθ₀ hm.1.tail ht' hle⟩⟩,
              hr₁⟩
    · obtain ⟨hθ, -, hh', hq', h₁⟩ := hmem.mp hz
      have hν' := hs₀ hνθ₀
      rcases h₁ with h₁ | h₁
      · exact ⟨h, q', hmem.mpr ⟨hθ₁, hν', hh, hq', .inl h₁⟩, hle₁, hO.refl h (hκ hθ₁ hh) q' hq'.1⟩
      · obtain ⟨h₂, q₂, hh₂, hq₂, h₃, h₄⟩ := (hlate θ hθ
          ((hσo.mem hθ.1).isTransitive _ hθθ₁ hν')).1 h' q' h₁
        obtain ⟨k, p, hkp, hle⟩ := (hlate θ₁ hθ₁ hν').2 h₂ q₂ h q₁ hh₂ hq₂ hh hq h₃
          (h₄.trans hC (hh₂.mono hs) (hκ hθ hh') (hκ hθ₁ hh) ⟨hle₁, hle₂⟩)
        exact ⟨k, p, hmem.mpr ⟨hθ₁, hν', hkp.1.tail, hkp.1.pre, .inr hkp⟩, hle⟩
  have hnew : InH C (insert σ σ) (F.elt σ B) :=
    inH_succ.mpr (.inr ((hC.born σ hσ _).mpr ⟨B, rfl, .inl ⟨hZ, hB⟩⟩))
  have key {x t : ZFSet.{u}} (hx : InH C (insert σ σ) x) (hle : F.P.Le s t)
      (hv : ∀ θ k p, F.Common C σ e q g r θ k p → F.Vw C σ x t θ k p) :
      F.LE C (F.elt σ B) s x t := by
    refine ⟨hle, (hC.hLe_iff_rel' hσ (hC.orders (F.κ_ord.isTransitive _ hσ) hσo) hs'.1 hnew
      hx).mpr (.inl ⟨hZ, θ₀, hθ₀.1, fun θ hθ _ k p hk hp hps hin ↦ ?_⟩)⟩
    rw [hs'.restrict_eq] at hps
    rcases hin with ⟨B', he', hz⟩ | ⟨h, -⟩
    · obtain ⟨-, rfl⟩ := elt_inj.mp he'
      obtain ⟨-, -, -, -, h | h⟩ := hmem.mp hz
      · exact (h p hp.1 (F.P.le_refl p hp.1) hps).elim
      · exact (hv θ k p h).inV
    · exact (h B rfl).elim
  exact ⟨F.elt σ B, s, hnew, hs', key he hm.1.le fun _ _ _ h ↦ h.1,
    key hg hm.2.le fun _ _ _ h ↦ h.2⟩

end Frame

end TopologyByExample.Forcing.EightModels.Mixed
