/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.System.Reduct

/-!
# Fusion of coherent sets of conditions into a thread

Let `D` assign to each cut of a cofinal set `J` a set of conditions at this cut, such that the sets
for different cuts have the same projections. We prove that some thread is a lower bound: below the
thread the generic filter meets the sets for cofinally many cuts.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel

namespace Frame

variable {M : CTM.{u}} {F : Frame M} {B C D J h h' k p q q' ξ θ ν : ZFSet.{u}}

/-- The sets of conditions at the cuts in `J` given by `D` are closed downwards and have the same
projections, and one of them has full projection to the prefixes. -/
structure IsCoherent (F : Frame M) (C ξ J D : ZFSet.{u}) : Prop where
  mem : D ∈ M.carrier
  J_mem : J ∈ M.carrier
  cut : ∀ θ ∈ J, F.Cut ξ θ
  cofinal : ∀ ν ∈ ξ, ∃ θ ∈ J, ν ∈ θ
  sub : ∀ θ ∈ J, ∀ h q, ZFSet.pair θ (ZFSet.pair h q) ∈ D → InH C θ h ∧ F.Pre ξ q
  down : ∀ θ ∈ J, ∀ h q h' q', ZFSet.pair θ (ZFSet.pair h q) ∈ D → InH C θ h' → F.Pre ξ q' →
    F.LE C h' q' h q → ZFSet.pair θ (ZFSet.pair h' q') ∈ D
  up : ∀ θ ∈ J, ∀ θ' ∈ J, θ ∈ θ' → ∀ h q, ZFSet.pair θ (ZFSet.pair h q) ∈ D →
    ∃ h' q', ZFSet.pair θ' (ZFSet.pair h' q') ∈ D ∧ F.LE C h' q' h q
  back : ∀ θ ∈ J, ∀ θ' ∈ J, θ ∈ θ' → ∀ h q h' q', InH C θ h → F.Pre ξ q →
    ZFSet.pair θ' (ZFSet.pair h' q') ∈ D → F.LE C h' q' h q →
      ∃ k p, ZFSet.pair θ (ZFSet.pair k p) ∈ D ∧ F.LE C k p h q
  full : ∃ θ ∈ J, ∀ q, F.Pre ξ q → ∃ h' q', ZFSet.pair θ (ZFSet.pair h' q') ∈ D ∧ F.P.Le q' q

/-- **Fusion.** Coherent sets of conditions have a thread. At the cuts in `J` it consists of
conditions below which the given sets are dense. -/
theorem IsCoherent.exists_thread (hD : F.IsCoherent C ξ J D) (hC : F.IsSystem C) (hξ : ξ ∈ F.κ) :
    ∃ B, F.IsThread C ξ B ∧ (∀ θ ∈ J, ∀ h q, ZFSet.pair θ (ZFSet.pair h q) ∈ D →
      ZFSet.pair θ (ZFSet.pair h q) ∈ B) ∧ ∀ θ ∈ J, ∀ h q, ZFSet.pair θ (ZFSet.pair h q) ∈ B →
        ∃ h' q', ZFSet.pair θ (ZFSet.pair h' q') ∈ D ∧ F.LE C h' q' h q := by
  have hξo := F.κ_ord.mem hξ
  have hξs := F.κ_ord.isTransitive _ hξ
  have hξM := trans F.κ_mem hξ
  have hO := orders_κ hC
  have hsθ {θ : ZFSet.{u}} (hθ : F.Cut ξ θ) : θ ⊆ ξ := hξo.isTransitive _ hθ.1
  have hκ {θ h : ZFSet.{u}} (hθ : F.Cut ξ θ) (hh : InH C θ h) : InH C F.κ h :=
    hh.mono ((hsθ hθ).trans hξs)
  let Ψ (θ h q : ZFSet.{u}) : Prop := ∀ h' ∈ M.carrier, ∀ q' ∈ M.carrier, InH C θ h' →
    F.Pre ξ q' → F.P.Le q' q → F.HLe C q' h' h → ∃ θ' ∈ J, θ ⊆ θ' ∧ ∃ h₂ ∈ M.carrier,
      ∃ q₂ ∈ M.carrier, ZFSet.pair θ' (ZFSet.pair h₂ q₂) ∈ D ∧ F.P.Le q₂ q' ∧ F.HLe C q₂ h₂ h'
  let Φ (z : ZFSet.{u}) : Prop := ∃ θ ∈ M.carrier, ∃ h ∈ M.carrier, ∃ q ∈ M.carrier,
    z = ZFSet.pair θ (ZFSet.pair h q) ∧ F.Cut ξ θ ∧ InH C θ h ∧ F.Pre ξ q ∧ Ψ θ h q
  have hΦ : Definable1 M.carrier Φ := by
    have hc := DefTerm.const (V := M.carrier) hC.mem
    have hx := DefTerm.const (V := M.carrier) hξM
    have hj := DefTerm.const (V := M.carrier) hD.J_mem
    have hd := DefTerm.const (V := M.carrier) hD.mem
    have hle := definable_le F.P
    have hcut : DefinablePred M.carrier fun ρ ↦ F.Cut ξ (ρ 2) :=
      .and (.mem' (.var 2) hx) (.and (.subset' (.const (trans F.κ_mem F.b_mem)) (.var 2))
        (.not (.mem' (.var 2) (.const F.Z_mem))))
    have hpre (n : ℕ) : DefinablePred M.carrier fun ρ ↦ F.Pre ξ (ρ n) :=
      .and (.mem' (.var n) (.const F.P.P_mem)) (.subset' (.dom (.var n)) hx)
    refine .ex' (.ex' (.ex' (.and ?_ (.and hcut (.and (definable_inH.app hc (.var 2) (.var 1))
      (.and (hpre 0) ?_))))))
    · exact .eq' (.var 3) (.pair (.var 2) (.pair (.var 1) (.var 0)))
    refine .all' (.all' (.imp (definable_inH.app hc (.var 4) (.var 1)) (.imp (hpre 0)
      (.imp (hle.app (.var 0) (.var 2)) (.imp (definable_hLe hc (.var 0) (.var 1) (.var 3)) ?_)))))
    refine .bex' hj (.and (.subset' (.var 5) (.var 0)) (.ex' (.ex' (.and ?_ (.and ?_ ?_)))))
    · exact .mem' (.pair (.var 2) (.pair (.var 1) (.var 0))) hd
    · exact hle.app (.var 0) (.var 3)
    · exact definable_hLe hc (.var 0) (.var 1) (.var 4)
  have hΨ {θ h q : ZFSet.{u}} : Ψ θ h q ↔ ∀ h' q', InH C θ h' → F.Pre ξ q' → F.LE C h' q' h q →
      ∃ θ' ∈ J, θ ⊆ θ' ∧ ∃ h₂ q₂, ZFSet.pair θ' (ZFSet.pair h₂ q₂) ∈ D ∧ F.LE C h₂ q₂ h' q' := by
    refine ⟨fun H h' q' hh' hq' hle ↦ ?_, fun H h' _ q' _ hh' hq' h₁ h₂ ↦ ?_⟩
    · obtain ⟨θ', hθ', hs, h₂, -, q₂, -, h⟩ := H h' (hh'.mem hC.mem) q' (trans F.P.P_mem hq'.1) hh'
        hq' hle.1 hle.2
      exact ⟨θ', hθ', hs, h₂, q₂, h⟩
    · obtain ⟨θ', hθ', hs, h₂, q₂, h, h'⟩ := H h' q' hh' hq' ⟨h₁, h₂⟩
      have hm := of_pair_mem (of_pair_mem (trans hD.mem h)).2
      exact ⟨θ', hθ', hs, h₂, hm.1, q₂, hm.2, h, h'⟩
  let N := ZFSet.prod ξ (ZFSet.prod (tails C ξ) F.P.P)
  have hN : N ∈ M.carrier := prod_mem hξM (prod_mem (tails_mem hC.mem hξM) F.P.P_mem)
  have hmem {θ h q : ZFSet.{u}} : ZFSet.pair θ (ZFSet.pair h q) ∈ ZFSet.sep Φ N ↔
      F.Cut ξ θ ∧ InH C θ h ∧ F.Pre ξ q ∧ Ψ θ h q := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, θ', -, h', -, q', -, he, H⟩
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact H
    · intro H
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨H.1.1, ZFSet.pair_mem_prod.mpr
        ⟨mem_tails.mpr (H.2.1.mono (hsθ H.1)), H.2.2.1.1⟩⟩, θ, trans hξM H.1.1, h,
          H.2.1.mem hC.mem, q, trans F.P.P_mem H.2.2.1.1, rfl, H⟩
  have hDB {θ h q : ZFSet.{u}} (hθ : θ ∈ J) (hz : ZFSet.pair θ (ZFSet.pair h q) ∈ D) :
      ZFSet.pair θ (ZFSet.pair h q) ∈ ZFSet.sep Φ N := by
    obtain ⟨hh, hq⟩ := hD.sub θ hθ h q hz
    refine hmem.mpr ⟨hD.cut θ hθ, hh, hq, hΨ.mpr fun h' q' hh' hq' hle ↦
      ⟨θ, hθ, fun _ ↦ id, h', q', hD.down θ hθ _ _ _ _ hz hh' hq' hle,
        LE.refl hC (hκ (hD.cut θ hθ) hh') hq'.1⟩⟩
  -- Every member of the thread extends to members of `D` at arbitrarily late cuts.
  have hlate {θ h q ν : ZFSet.{u}} (hθ : F.Cut ξ θ) (hh : InH C θ h) (hq : F.Pre ξ q)
      (H : Ψ θ h q) (hν : ν ∈ ξ) : ∃ θ' ∈ J, ν ∈ θ' ∧ θ ∈ θ' ∧ ∃ h₂ q₂,
        ZFSet.pair θ' (ZFSet.pair h₂ q₂) ∈ D ∧ F.LE C h₂ q₂ h q := by
    obtain ⟨θ₁, hθ₁, -, h₁, q₁, hz₁, hle₁⟩ := hΨ.mp H h q hh hq (LE.refl hC (hκ hθ hh) hq.1)
    obtain ⟨ν₁, hν₁, hνν₁, hθν₁⟩ := exists_bound hξo hν hθ.1
    obtain ⟨θ₂, hθ₂, hν₂⟩ := hD.cofinal ν₁ hν₁
    obtain ⟨ν₃, hν₃, h₄, h₅⟩ := exists_bound hξo (hD.cut _ hθ₁).1 (hD.cut _ hθ₂).1
    obtain ⟨θ₃, hθ₃, hν₄⟩ := hD.cofinal ν₃ hν₃
    obtain ⟨θ', hθ', hθ₃'⟩ := hD.cofinal θ₃ (hD.cut _ hθ₃).1
    have ho := hξo.mem (hD.cut _ hθ').1
    have ho₃ := hξo.mem (hD.cut _ hθ₃).1
    have hlt {x : ZFSet.{u}} (hx : x ∈ ξ) (hxν : x ⊆ ν₃) : x ∈ θ' := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hξo.mem hx) ho with h | h | h
      · exact h
      · exact (ZFSet.mem_irrefl _ (ho₃.isTransitive _ hν₄ (hxν (h ▸ hθ₃')))).elim
      · exact (ZFSet.mem_irrefl _ (ho₃.isTransitive _ hν₄ (hxν ((hξo.mem hx).isTransitive _ h
          hθ₃')))).elim
    have h₆ : ν₁ ⊆ ν₃ := ((hξo.mem (hD.cut _ hθ₂).1).isTransitive _ hν₂).trans h₅
    obtain ⟨h₂, q₂, hz₂, hle₂⟩ := hD.up θ₁ hθ₁ θ' hθ' (hlt (hD.cut _ hθ₁).1 h₄) _ _ hz₁
    exact ⟨θ', hθ', hlt hν (hνν₁.trans h₆), hlt hθ.1 (hθν₁.trans h₆), h₂, q₂, hz₂,
      hle₂.trans hC (hκ (hD.cut _ hθ') (hD.sub _ hθ' _ _ hz₂).1)
        (hκ (hD.cut _ hθ₁) (hD.sub _ hθ₁ _ _ hz₁).1) (hκ hθ hh) hle₁⟩
  -- Reductions of members of `D` belong to the thread.
  have hproj {θ₁ θ' h q k p : ZFSet.{u}} (hθ₁ : F.Cut ξ θ₁) (hθ' : θ' ∈ J) (hθ₁θ' : θ₁ ∈ θ')
      (hh : InH C θ₁ h) (hq : F.Pre ξ q) (hkp : ZFSet.pair θ' (ZFSet.pair k p) ∈ D)
      (hle : F.LE C k p h q) : ∃ h₀ q₀, ZFSet.pair θ₁ (ZFSet.pair h₀ q₀) ∈ ZFSet.sep Φ N ∧
        F.LE C h₀ q₀ h q := by
    have hc' := hD.cut θ' hθ'
    have hs' := hsθ hc'
    obtain ⟨hk, hp⟩ := hD.sub _ hθ' _ _ hkp
    obtain ⟨h₀, q₀, ⟨hh₀, hq₀, hred⟩, hle₀, -⟩ := hC.exists_reduct (hs'.trans hξs) (hξo.mem hc'.1)
      ((hξo.mem hc'.1).isTransitive _ hθ₁θ') (hξo.mem hθ₁.1) hθ₁.2.1 hθ₁.2.2 hk hp.1 hh hh hle hle
    have hh₀ξ := hh₀.mono (hsθ hθ₁)
    have hle₁ := hle₀.restrict hC hξ hh₀ξ (hh.mono (hsθ hθ₁)) hq
    refine ⟨h₀, restrict q₀ ξ, hmem.mpr ⟨hθ₁, hh₀, pre_restrict hξ hq₀.mem_left,
      hΨ.mpr fun h' q' hh' hq' hle' ↦ ⟨θ', hθ', (hξo.mem hc'.1).isTransitive _ hθ₁θ', ?_⟩⟩, hle₁⟩
    have hb : F.b ⊆ ξ := hθ₁.2.1.trans (hsθ hθ₁)
    obtain ⟨s, hs₁, hs₂⟩ := F.glue ξ hξ hb q₀ hq₀.mem_left q' hq'.1 hq'.2 hle'.1
    obtain ⟨h₂, q₂, hh₂, h₃, h₄⟩ := hred h' s hh' ⟨hs₁, hO.mono _ _ hs₂ _ _ (hκ hθ₁ hh')
      (hκ hθ₁ hh₀) hle'.2⟩
    have h₅ : F.LE C h₂ q₂ h' q' := ⟨h₃.1.trans hs₂, h₃.2⟩
    have hh₂ξ := hh₂.mono hs'
    exact ⟨h₂, restrict q₂ ξ, hD.down _ hθ' _ _ _ _ hkp hh₂ (pre_restrict hξ h₃.1.mem_left)
      (h₄.restrict hC hξ hh₂ξ (hk.mono hs') hp),
      h₅.restrict hC hξ hh₂ξ (hh'.mono (hsθ hθ₁)) hq'⟩
  refine ⟨ZFSet.sep Φ N, ⟨sep_mem_of_definable hΦ hN, fun z hz ↦ ?_,
    fun θ h q h' q' hz hh' hq' hq hle ↦ ?_, fun θ h q θ₁ hz hθθ₁ hθ₁ ↦ ?_, ?_, ?_⟩,
    fun θ hθ h q hz ↦ hDB hθ hz, fun θ hθ h q hz ↦ ?_⟩
  · obtain ⟨-, θ, -, h, -, q, -, he, h₁, h₂, h₃, -⟩ := ZFSet.mem_sep.mp hz
    exact ⟨θ, h, q, he, h₁, h₂, h₃⟩
  · obtain ⟨hθ, hh, -, H⟩ := hmem.mp hz
    refine hmem.mpr ⟨hθ, hh', hq', hΨ.mpr fun h₂ q₂ hh₂ hq₂ hle₂ ↦ ?_⟩
    exact hΨ.mp H h₂ q₂ hh₂ hq₂ (hle₂.trans hC (hκ hθ hh₂) (hκ hθ hh') (hκ hθ hh) ⟨hq, hle⟩)
  · obtain ⟨hθ, hh, hq, H⟩ := hmem.mp hz
    obtain ⟨θ', hθ', hθ₁θ', -, k, p, hkp, hle⟩ := hlate hθ hh hq H hθ₁.1
    exact hproj hθ₁ hθ' hθ₁θ' (hh.mono ((hξo.mem hθ₁.1).isTransitive _ hθθ₁)) hq hkp hle
  · obtain ⟨θ, hθ, hf⟩ := hD.full
    refine ⟨θ, hD.cut θ hθ, fun q hq ↦ ?_⟩
    obtain ⟨h', q', hz, hle⟩ := hf q hq
    exact ⟨h', q', hDB hθ hz, hle⟩
  · obtain ⟨θ₀, hθ₀, -⟩ := hD.full
    refine ⟨θ₀, hD.cut _ hθ₀, fun θ₁ θ hθ₁ _ hθθ₁ h q h' q' hh hq hz hle₁ hle₂ ↦ ?_⟩
    obtain ⟨hθ, hh', hq', H⟩ := hmem.mp hz
    obtain ⟨θ', hθ', -, hθθ', k, p, hkp, hle⟩ := hlate hθ hh' hq' H hθ.1
    exact hproj hθ₁ hθ' ((hξo.mem (hD.cut θ' hθ').1).isTransitive _ hθθ' hθθ₁) hh hq hkp
      (hle.trans hC (hκ (hD.cut θ' hθ') (hD.sub _ hθ' _ _ hkp).1) (hκ hθ hh') (hκ hθ₁ hh)
        ⟨hle₁, hle₂⟩)
  · obtain ⟨hc, hh, hq, H⟩ := hmem.mp hz
    obtain ⟨θ', hθ', -, hθθ', k, p, hkp, hle⟩ := hlate hc hh hq H hc.1
    exact hD.back θ hθ θ' hθ' hθθ' h q k p hh hq hkp hle

/-! ### Conditions below a thread -/

/-- Every condition with a tail born at `ξ` or before has, at all sufficiently late cuts, a
reduction. If the condition is stronger than a thread, the reduction belongs to the thread. -/
theorem IsSystem.exists_late_reduct (hC : F.IsSystem C) (hξ : ξ ∈ F.κ) (hZ : ξ ∈ F.Z)
    (hh : InH C (insert ξ ξ) h) (hB : F.IsThread C ξ B) (hq : q ∈ F.P.P)
    (hle : F.HLe C q h (F.elt ξ B)) : ∃ ν ∈ ξ, ∀ θ, F.Cut ξ θ → ν ∈ θ → ∃ k p,
      ZFSet.pair θ (ZFSet.pair k p) ∈ B ∧ ∀ k' p', InH C θ k' → F.Pre ξ p' → F.LE C k' p' k p →
        ∃ h' q', InH C (insert ξ ξ) h' ∧ F.LE C h' q' h q ∧ F.LE C h' q' k' p' := by
  have hξo := F.κ_ord.mem hξ
  have hξs := F.κ_ord.isTransitive _ hξ
  have hO := orders_κ hC
  have hb : F.b ⊆ ξ := hξo.isTransitive _ (F.limit ξ hZ).1
  have hnew : InH C (insert ξ ξ) (F.elt ξ B) :=
    inH_succ.mpr (.inr ((hC.born ξ hξ _).mpr ⟨B, rfl, .inl ⟨hZ, hB⟩⟩))
  have hins : insert ξ ξ ⊆ F.κ := fun x hx ↦
    (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hξ) (hξs ·)
  have hqξ := pre_restrict hξ hq
  have hsθ {θ : ZFSet.{u}} (hθ : F.Cut ξ θ) : θ ⊆ ξ := hξo.isTransitive _ hθ.1
  rw [hC.hLe_iff_rel' hξ (hC.orders hξs hξo) hq hh hnew] at hle
  obtain ⟨-, η, hη, H⟩ := hle.resolve_right fun h ↦ h.1 hZ
  have hinV {θ k p : ZFSet.{u}} (h : F.InV C ξ (F.elt ξ B) θ k p) :
      ZFSet.pair θ (ZFSet.pair k p) ∈ B := by
    rcases h with ⟨D', he, h⟩ | ⟨h, -⟩
    · obtain ⟨-, rfl⟩ := elt_inj.mp he
      exact h
    · exact (h B rfl).elim
  -- A prefix below the restriction of `q` to `ξ` can be glued to `q`.
  have hglue {p' : ZFSet.{u}} (hp' : F.Pre ξ p') (h : F.P.Le p' (restrict q ξ)) :
      ∃ s, F.P.Le s q ∧ F.P.Le s p' := F.glue ξ hξ hb q hq p' hp'.1 hp'.2 h
  rcases inH_succ.mp hh with hhξ | hb'
  · obtain ⟨θ₀, hθ₀, hhθ₀⟩ := hhξ.exists_cut hξ hZ
    obtain ⟨ν, hν, h₁, h₂⟩ := exists_bound hξo hη hθ₀.1
    refine ⟨ν, hν, fun θ hθ hνθ ↦ ⟨h, restrict q ξ, ?_, fun k' p' hk' hp' hle' ↦ ?_⟩⟩
    · have hνs := (hξo.mem hθ.1).isTransitive _ hνθ
      exact hinV (H θ hθ (h₁.trans hνs) h _ (hhθ₀.mono (h₂.trans hνs)) hqξ
        (F.P.le_refl _ hqξ.1) ((inV_old hC hξ hhξ).mpr (hO.refl h (hh.mono hins) _ hqξ.1)))
    · obtain ⟨s, hs₁, hs₂⟩ := hglue hp' hle'.1
      have hk'κ := hk'.mono ((hsθ hθ).trans hξs)
      exact ⟨k', s, inH_succ.mpr (.inl (hk'.mono (hsθ hθ))), ⟨hs₁, hO.mono _ _ hs₂ _ _ hk'κ
        (hh.mono hins) hle'.2⟩, LE.of_le hC hk'κ hs₂⟩
  · obtain ⟨B', rfl, ⟨-, hB'⟩ | ⟨h, -⟩⟩ := (hC.born ξ hξ _).mp hb'
    swap
    · exact (h hZ).elim
    obtain ⟨θ₀, hθ₀, hf⟩ := hB'.full
    obtain ⟨ν, hν, h₁, h₂⟩ := exists_bound hξo hη hθ₀.1
    refine ⟨insert ν ν, (F.limit ξ hZ).2 ν hν, fun θ hθ hνθ ↦ ?_⟩
    have hθo := hξo.mem hθ.1
    have hνθ' : ν ∈ θ := hθo.isTransitive _ hνθ (ZFSet.mem_insert _ _)
    have hνs := hθo.isTransitive _ hνθ'
    have hθ₀θ : θ₀ ∈ θ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hξo.mem hθ₀.1) hθo with h | h | h
      · exact h
      · exact (ZFSet.mem_irrefl _ (h₂ (h ▸ hνθ'))).elim
      · exact (ZFSet.mem_irrefl _ (h₂ ((hξo.mem hθ₀.1).isTransitive _ h hνθ'))).elim
    have hfθ := hB'.full_mono hθ hθ₀θ hf
    obtain ⟨k, p, hkp, hpq⟩ := hfθ _ hqξ
    obtain ⟨-, hk, hp⟩ := hB'.pair hkp
    refine ⟨k, p, hinV (H θ hθ (h₁.trans hνs) k p hk hp hpq (.inl ⟨B', rfl, hkp⟩)),
      fun k' p' hk' hp' hle' ↦ ?_⟩
    have hz := hB'.down _ _ _ _ _ hkp hk' hp' hle'.1 hle'.2
    obtain ⟨B₂, hB₂, h₃, h₄⟩ := hB'.exists_below hC hξ hZ hθ hfθ hz
      fun ν ν' hν hν' hνν' h q k r k' r' hh hq hk hk' ↦ hC.exists_reduct
        ((hsθ hν').trans hξs) (hξo.mem hν'.1) ((hξo.mem hν'.1).isTransitive _ hνν') (hξo.mem hν.1)
          hν.2.1 hν.2.2 hh hq hk hk'
    obtain ⟨s, hs₁, hs₂⟩ := hglue hp' (hle'.1.trans hpq)
    have hnew₂ : InH C (insert ξ ξ) (F.elt ξ B₂) :=
      inH_succ.mpr (.inr ((hC.born ξ hξ _).mpr ⟨B₂, rfl, .inl ⟨hZ, hB₂⟩⟩))
    have hk'ξ := hk'.mono (hsθ hθ)
    have h₅ := h₄ k' hk'ξ (hO.refl k' (hk'ξ.mono hξs) p' hp'.1)
    exact ⟨F.elt ξ B₂, s, hnew₂, ⟨hs₁, hO.mono _ _ hs₂ _ _ (hnew₂.mono hins) (hh.mono hins) h₃⟩,
      hs₂, hO.mono _ _ hs₂ _ _ (hnew₂.mono hins) (hk'ξ.mono hξs) h₅⟩

/-- **Coherent sets of conditions have a lower bound.** There is a tail born at `ξ` such that every
stronger condition is compatible with a member of the given sets at cofinally many cuts. -/
theorem IsCoherent.exists_lower (hD : F.IsCoherent C ξ J D) (hC : F.IsSystem C) (hξ : ξ ∈ F.κ)
    (hZ : ξ ∈ F.Z) : ∃ h, InH C (insert ξ ξ) h ∧ ∀ h' q, InH C (insert ξ ξ) h' → q ∈ F.P.P →
      F.HLe C q h' h → ∀ ν ∈ ξ, ∃ θ ∈ J, ν ∈ θ ∧ ∃ k p, ZFSet.pair θ (ZFSet.pair k p) ∈ D ∧
        ∃ h₂ q₂, InH C (insert ξ ξ) h₂ ∧ F.LE C h₂ q₂ h' q ∧ F.LE C h₂ q₂ k p := by
  obtain ⟨B, hB, -, h₁⟩ := hD.exists_thread hC hξ
  have hξo := F.κ_ord.mem hξ
  refine ⟨F.elt ξ B, inH_succ.mpr (.inr ((hC.born ξ hξ _).mpr ⟨B, rfl, .inl ⟨hZ, hB⟩⟩)),
    fun h' q hh' hq hle ν hν ↦ ?_⟩
  obtain ⟨μ, hμ, H⟩ := hC.exists_late_reduct hξ hZ hh' hB hq hle
  obtain ⟨σ, hσ, h₂, h₃⟩ := exists_bound hξo hμ hν
  obtain ⟨θ, hθ, hσθ⟩ := hD.cofinal _ ((F.limit ξ hZ).2 σ hσ)
  have hθo := hξo.mem (hD.cut θ hθ).1
  have hσ' : σ ∈ θ := hθo.isTransitive _ hσθ (ZFSet.mem_insert _ _)
  have hlt {x : ZFSet.{u}} (hx : x ∈ ξ) (hxσ : x ⊆ σ) : x ∈ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hξo.mem hx) hθo with h | h | h
    · exact h
    · exact (ZFSet.mem_irrefl _ (hxσ (h ▸ hσ'))).elim
    · exact (ZFSet.mem_irrefl _ (hxσ ((hξo.mem hx).isTransitive _ h hσ'))).elim
  obtain ⟨k, p, hkp, hred⟩ := H θ (hD.cut θ hθ) (hlt hμ h₂)
  obtain ⟨k', p', hkp', hle'⟩ := h₁ θ hθ k p hkp
  obtain ⟨hk', hp'⟩ := hD.sub θ hθ _ _ hkp'
  obtain ⟨h₄, q₄, hh₄, h₅, h₆⟩ := hred k' p' hk' hp' hle'
  exact ⟨θ, hθ, hlt hν h₃, k', p', hkp', h₄, q₄, hh₄, h₅, h₆⟩

end Frame

end TopologyByExample.Forcing.EightModels.Mixed

end
