/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStageRemap
public import TopologyByExample.Forcing.CaptureWideModels.WideStageFanCompat
public import TopologyByExample.Forcing.CaptureWideModels.RemapBorelSplice
public import TopologyByExample.Forcing.CaptureIteration.Table
public import TopologyByExample.Forcing.CaptureIteration.Names

/-!
# Maximal-antichain preservation and coherent `FanTableLevel` sequences

Mirroring `RemapBorelBuild.lean` for Laver-fan (`L`) coordinates:

1. `mapName_mem_laverNiceB` and `def_mapName_on_laverNiceB`: `i.mapName`
   preserves `laverNiceB` and is depth-1 definable on it.
2. `fan_max_antichain_stays_max`: any maximal antichain `A` of `F₀.poset`
   in `V₀` remains maximal in `F₁.poset` in any outer transitive model
   `V₁ ⊇ V₀` whenever `F₀.fan t ⊆ F₁.fan t` for all `t ∈ finSeqs ω`,
   proved via the cumulative rank sequence `B_α` along `aleph1In V₀`.
3. `FanTableLevel`: bundles a `CaptureIteration.Table` together with its
   domain witness and full-cone fallback outside `InSliceUpTo n` (and on
   slice `0`, so `apply X (pair r P_tag.baseTag)` is always the full cone!).
4. `build_fan_table_base` and `build_fan_table_step`: construct level `0`
   (constant full cones) and extend level `n` to level `n + 1` along any
   complete embedding `i : CompleteEmbedding Q P` with `hext` on the
   ultrafilter family names `U₀, U₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureFan CaptureTheta
open CreatureQSet (definable_snoc snoc_mem_model)

/-! ### 1. `i.mapName` on `laverNiceB` -/

/-- Exact characterization of `i.mapName a` for `a ∈ laverNiceB M.carrier Q.P Q.le`. -/
theorem mem_mapName_of_laverNiceB {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (i : CompleteEmbedding Q P) (hQ0 : Q.one = ∅) (hP0 : P.one = ∅)
    {a z : ZFSet.{u}} (ha : a ∈ laverNiceB M.carrier Q.P Q.le) :
    z ∈ i.mapName a ↔
      ∃ c ∈ finSeqsCkImg M.carrier, ∃ q ∈ Q.P,
        ZFSet.pair c q ∈ a ∧ z = ZFSet.pair c (apply i.fn q) := by
  have hasub := ((mem_laverNiceB Q.P_mem).mp ha).2.1
  rw [i.mem_mapName]
  constructor
  · rintro ⟨σ, q, hσq, hqQ, rfl⟩
    obtain ⟨hσc, _⟩ := ZFSet.pair_mem_prod.mp (hasub hσq)
    obtain ⟨s, hs, rfl⟩ := mem_finSeqsCkImg.mp hσc
    rw [mapName_check_eq i hQ0 hP0 s]
    exact ⟨check ∅ s, mem_finSeqsCkImg.mpr ⟨s, hs, rfl⟩, q, hqQ, hσq, rfl⟩
  · rintro ⟨c, hc, q, hqQ, hcq, rfl⟩
    obtain ⟨s, _, rfl⟩ := mem_finSeqsCkImg.mp hc
    exact ⟨check ∅ s, q, hcq, hqQ, by rw [mapName_check_eq i hQ0 hP0 s]⟩

/-- `i.mapName` preserves membership in `laverNiceB`. -/
theorem mapName_mem_laverNiceB {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (i : CompleteEmbedding Q P) (hQ0 : Q.one = ∅) (hP0 : P.one = ∅)
    {a : ZFSet.{u}} (ha : a ∈ laverNiceB M.carrier Q.P Q.le) :
    i.mapName a ∈ laverNiceB M.carrier P.P P.le := by
  obtain ⟨ham, hasub, hanti⟩ := (mem_laverNiceB Q.P_mem).mp ha
  refine (mem_laverNiceB P.P_mem).mpr ⟨i.mapName_mem ham, fun z hz ↦ ?_, ?_⟩
  · obtain ⟨c, hc, q, hqQ, _, rfl⟩ := (mem_mapName_of_laverNiceB i hQ0 hP0 ha).mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hc, i.apply_mem_P hqQ⟩
  · intro c _ p₁ hp₁ p₂ hp₂ hm₁ hm₂ hne ⟨w, hw, hw₁, hw₂⟩
    obtain ⟨c₁, _, q₁, hq₁, hq₁a, he₁⟩ := (mem_mapName_of_laverNiceB i hQ0 hP0 ha).mp hm₁
    obtain ⟨c₂, _, q₂, hq₂, hq₂a, he₂⟩ := (mem_mapName_of_laverNiceB i hQ0 hP0 ha).mp hm₂
    obtain ⟨hc₁e, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨hc₂e, rfl⟩ := ZFSet.pair_inj.mp he₂
    rw [← hc₁e] at hq₁a; rw [← hc₂e] at hq₂a
    have hqne : q₁ ≠ q₂ := fun h ↦ hne (congrArg (apply i.fn) h)
    exact hanti c ((ZFSet.pair_mem_prod.mp (hasub hq₁a)).1) q₁ hq₁ q₂ hq₂ hq₁a hq₂a hqne
      (by
        by_contra hnc
        exact i.incompat q₁ hq₁ q₂ hq₂ hnc ⟨w, hw, hw₁, hw₂⟩)

/-- `y = i.mapName a` is definable on `a ∈ laverNiceB M.carrier Q.P Q.le`. -/
theorem def_mapName_on_laverNiceB {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (i : CompleteEmbedding Q P) (hQ0 : Q.one = ∅) (hP0 : P.one = ∅) :
    Definable2 M.carrier fun y a ↦ a ∈ laverNiceB M.carrier Q.P Q.le ∧ y = i.mapName a := by
  have _ : laverNiceB M.carrier Q.P Q.le ∈ M.carrier := laverNiceB_mem Q.P_mem Q.le_mem
  have _ : finSeqsCkImg M.carrier ∈ M.carrier := finSeqsCkImg_mem M.carrier
  have _ := Q.P_mem; have _ := P.P_mem; have _ := i.fn_mem
  have h : Definable2 M.carrier fun y a ↦
      a ∈ laverNiceB M.carrier Q.P Q.le ∧
      (∀ z ∈ M.carrier, z ∈ y ↔ ∃ c ∈ finSeqsCkImg M.carrier, ∃ q ∈ Q.P,
        ZFSet.pair c q ∈ a ∧ ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧ z = ZFSet.pair c r) := by
    zfdef
  exact h.of_iff fun ρ hρ ↦ and_congr_right fun ha ↦ by
    have hm1 := hρ 0
    have hm2 := i.mapName_mem ((mem_laverNiceB Q.P_mem).mp ha).1
    have hiff : ∀ z ∈ M.carrier,
        (∃ c ∈ finSeqsCkImg M.carrier, ∃ q ∈ Q.P, ZFSet.pair c q ∈ ρ 1 ∧
          ∃ r ∈ P.P, ZFSet.pair q r ∈ i.fn ∧ z = ZFSet.pair c r) ↔
        z ∈ i.mapName (ρ 1) := fun z _ ↦ by
      rw [mem_mapName_of_laverNiceB i hQ0 hP0 ha]
      refine exists_congr fun c ↦ and_congr_right fun _ ↦
        exists_congr fun q ↦ and_congr_right fun hqQ ↦ and_congr_right fun _ ↦ ?_
      exact ⟨fun ⟨r, _, hqr, hz⟩ ↦
          hz.trans (by rw [apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hqr]),
        fun hz ↦ ⟨apply i.fn q, i.apply_mem_P hqQ, CaptureVertices.graph i.isFunc hqQ, hz⟩⟩
    constructor
    · intro hz
      refine ZFSet.ext fun z ↦ ?_
      by_cases hzm : z ∈ M.carrier
      · rw [hz z hzm, hiff z hzm]
      · exact ⟨fun h1 ↦ (hzm (TransitiveModel.trans hm1 h1)).elim,
          fun h1 ↦ (hzm (TransitiveModel.trans hm2 h1)).elim⟩
    · intro he z hzm; rw [he, hiff z hzm]

/-! ### 2. Maximal-antichain preservation for ultrafilter Laver forcing -/

/-- Monotone rank step for `fan_max_antichain_stays_max`. -/
private def fanBadStep {V₀ : Set ZFSet.{u}} [TransitiveModel V₀]
    (F₀ : System V₀) (S B s : ZFSet.{u}) : Prop :=
  s ∉ S ∨ ∃ A ∈ F₀.fan s, ∀ k ∈ A, snoc s k ∈ B

/-- `IsFanBadSeq F₀ S β f`: `β` is transitive for membership and `f` is the
cumulative rank hierarchy on `β` computing nodes with no `F₀`-large Laver
subtree inside `S`. -/
private def IsFanBadSeq {V₀ : Set ZFSet.{u}} [TransitiveModel V₀]
    (F₀ : System V₀) (S β f : ZFSet.{u}) : Prop :=
  (∀ α ∈ β, ∀ γ ∈ α, γ ∈ β) ∧
  ZFSet.IsFunc β (powersetIn V₀ (finSeqs ZFSet.omega.{u})) f ∧
  ∀ α ∈ β, apply f α = ZFSet.sep (fun s ↦
    s ∉ S ∨ ∃ γ ∈ α, s ∈ apply f γ ∨
      ∃ A ∈ F₀.fan s, ∀ k ∈ A, snoc s k ∈ apply f γ) (finSeqs ZFSet.omega.{u})

private theorem isFanBadSeq_unique {V₀ : Set ZFSet.{u}} [TransitiveModel V₀]
    {F₀ : System V₀} {S β f₁ f₂ : ZFSet.{u}}
    (h₁ : IsFanBadSeq F₀ S β f₁) (h₂ : IsFanBadSeq F₀ S β f₂) : f₁ = f₂ := by
  have heq : ∀ α, α ∈ β → apply f₁ α = apply f₂ α := fun α ↦ by
    induction α using ZFSet.mem_wf.induction with
    | h α ih =>
      intro hα
      rw [h₁.2.2 α hα, h₂.2.2 α hα]
      refine ZFSet.ext fun s ↦ ?_
      simp only [ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ or_congr_right ?_
      refine exists_congr fun γ ↦ and_congr_right fun hγα ↦ ?_
      rw [ih γ hγα (h₁.1 α hα γ hγα)]
  exact func_ext h₁.2.1 h₂.2.1 heq

private theorem isFanBadSeq_mem_ext {V₀ : Set ZFSet.{u}} [TransitiveModel V₀]
    {F₀ : System V₀} {S β γ f g : ZFSet.{u}}
    (hγ : ZFSet.IsOrdinal γ) (hγβ : γ ⊆ β)
    (hf : IsFanBadSeq F₀ S β f) (hg : IsFanBadSeq F₀ S γ g) :
    ∀ α ∈ γ, apply f α = apply g α := by
  have hfg : IsFanBadSeq F₀ S γ (restrict f γ) := by
    have hfr : ZFSet.IsFunc γ (powersetIn V₀ (finSeqs ZFSet.omega.{u})) (restrict f γ) :=
      ⟨fun z hz ↦ by
          obtain ⟨hzf, α, hαγ, y, he⟩ := mem_restrict.mp hz
          rw [he] at hzf ⊢
          exact ZFSet.pair_mem_prod.mpr ⟨hαγ, (ZFSet.pair_mem_prod.mp (hf.2.1.1 hzf)).2⟩,
       fun α hαγ ↦ by
          obtain ⟨y, hy, hu⟩ := hf.2.1.2 α (hγβ hαγ)
          exact ⟨y, pair_mem_restrict.mpr ⟨hy, hαγ⟩,
            fun y' hy' ↦ hu y' (mem_restrict.mp hy').1⟩⟩
    have happ : ∀ α ∈ γ, apply (restrict f γ) α = apply f α := fun α hαγ ↦
      apply_eq_of_mem (isFunction_of_isFunc hfr)
        (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hf.2.1)
          ((dom_eq_of_isFunc hf.2.1).symm ▸ hγβ hαγ), hαγ⟩)
    refine ⟨fun α hα δ hδ ↦ hγ.isTransitive α hα hδ, hfr, fun α hαγ ↦ ?_⟩
    rw [happ α hαγ, hf.2.2 α (hγβ hαγ)]
    refine ZFSet.ext fun s ↦ ?_
    simp only [ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ or_congr_right ?_
    exact exists_congr fun δ ↦ and_congr_right fun hδα ↦ by
      rw [happ δ (hγ.isTransitive α hαγ hδα)]
  intro α hαγ
  have h := congrArg (fun h ↦ apply h α) (isFanBadSeq_unique hfg hg)
  rwa [apply_eq_of_mem (isFunction_of_isFunc hfg.2.1)
    (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hf.2.1)
      ((dom_eq_of_isFunc hf.2.1).symm ▸ hγβ hαγ), hαγ⟩)] at h

private theorem def_isFanBadSeq {V₀ : Set ZFSet.{u}} [TransitiveModel V₀]
    (F₀ : System V₀) {S : ZFSet.{u}} (hSm : S ∈ V₀) :
    Definable2 V₀ (IsFanBadSeq F₀ S) := by
  have hU := finSeqs_mem_of_mem (omega_mem (M := V₀))
  have _ := powersetIn_mem hU
  have hd_snoc_step : Definable2 V₀ fun B s ↦
      s ∈ B ∨ ∃ A ∈ F₀.fan s, ∀ k ∈ A, snoc s k ∈ B := by
    have h : Definable2 V₀ fun B s ↦
        s ∈ B ∨ ∃ A ∈ V₀, ∃ F ∈ V₀, F = F₀.fan s ∧ A ∈ F ∧
          ∀ k ∈ A, ∃ t ∈ V₀, t = snoc s k ∧ t ∈ B := by
      zfdef [F₀.defn, F₀.mem, definable_snoc, snoc_mem_model]
    exact h.of_iff fun ρ hρ ↦ or_congr_right
      ⟨fun ⟨A, _, F, _, hFe, hAF, hall⟩ ↦ ⟨A, hFe ▸ hAF, fun k hk ↦ by
          obtain ⟨_, _, ht, htb⟩ := hall k hk; exact ht ▸ htb⟩,
       fun ⟨A, hAF, hall⟩ ↦ ⟨A, TransitiveModel.trans (F₀.mem _ (hρ 1)) hAF,
          F₀.fan (ρ 1), F₀.mem _ (hρ 1), rfl, hAF, fun k hk ↦
            ⟨snoc (ρ 1) k, snoc_mem_model (ρ 1) (hρ 1) k
              (TransitiveModel.trans (TransitiveModel.trans (F₀.mem _ (hρ 1)) hAF) hk),
              rfl, hall k hk⟩⟩⟩
  have hif : Definable3 V₀ fun a b f ↦ ZFSet.IsFunc a b f := by
    have h : Definable3 V₀ fun a b f ↦
        (∀ z ∈ f, ∃ x ∈ a, ∃ y ∈ b, z = ZFSet.pair x y) ∧
        (∀ x ∈ a, ∃ y ∈ b, ZFSet.pair x y ∈ f ∧
          ∀ y' ∈ V₀, ZFSet.pair x y' ∈ f → y' = y) := by zfdef
    exact h.of_iff fun ρ hρ ↦ by
      constructor
      · rintro ⟨hs, ht⟩
        refine ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩
        · obtain ⟨x, hx, y, hy, rfl⟩ := hs z hz
          exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
        · obtain ⟨y, _, hy, hu⟩ := ht x hx
          exact ⟨y, hy, fun y' hy' ↦ hu y'
            (TransitiveModel.trans (ran_mem (hρ 2)) (mem_ran.mpr ⟨x, hy'⟩)) hy'⟩
      · intro hf
        refine ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩
        · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
          exact ⟨x, hx, y, hy, rfl⟩
        · obtain ⟨y, hy, hu⟩ := hf.2 x hx
          exact ⟨y, (ZFSet.pair_mem_prod.mp (hf.1 hy)).2, hy, fun y' _ hy' ↦ hu y' hy'⟩
  have hd : Definable2 V₀ fun β f ↦
      (∀ α ∈ β, ∀ γ ∈ α, γ ∈ β) ∧
      ZFSet.IsFunc β (powersetIn V₀ (finSeqs ZFSet.omega.{u})) f ∧
      ∀ α ∈ β, ∀ B ∈ powersetIn V₀ (finSeqs ZFSet.omega.{u}),
        ZFSet.pair α B ∈ f →
        ∀ s ∈ finSeqs ZFSet.omega.{u},
          s ∈ B ↔ s ∉ S ∨ ∃ γ ∈ α, ∃ B' ∈ powersetIn V₀ (finSeqs ZFSet.omega.{u}),
            ZFSet.pair γ B' ∈ f ∧
            (s ∈ B' ∨ ∃ A ∈ F₀.fan s, ∀ k ∈ A, snoc s k ∈ B') := by
    zfdef [hif, hd_snoc_step]
  exact hd.of_iff fun ρ _ ↦ and_congr_right fun htr ↦ and_congr_right fun hf ↦
    forall₂_congr fun α hα ↦ by
      have hap := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hα)
      have hBα := apply_mem_codomain hf hα
      have hBα_sub := ((mem_powersetIn hU).mp hBα).2
      have hpair_iff : ∀ γ ∈ α, ∀ B',
          (B' ∈ powersetIn V₀ (finSeqs ZFSet.omega.{u}) ∧ ZFSet.pair γ B' ∈ ρ 1) ↔
          B' = apply (ρ 1) γ := fun γ hγ B' ↦
        ⟨fun ⟨_, hp⟩ ↦ (apply_eq_of_mem (isFunction_of_isFunc hf) hp).symm,
         fun he ↦ he ▸ ⟨apply_mem_codomain hf (htr α hα γ hγ),
           pair_apply_mem (isFunction_of_isFunc hf)
             ((dom_eq_of_isFunc hf).symm ▸ htr α hα γ hγ)⟩⟩
      constructor
      · intro hall
        refine ZFSet.ext fun s ↦ ?_
        rw [ZFSet.mem_sep]
        by_cases hs : s ∈ finSeqs ZFSet.omega.{u}
        · rw [hall (apply (ρ 1) α) hBα hap s hs]
          refine ⟨fun h ↦ ⟨hs, h.imp id fun ⟨γ, hγ, B', hB'p, hγB', hrest⟩ ↦
              ⟨γ, hγ, (hpair_iff γ hγ B').mp ⟨hB'p, hγB'⟩ ▸ hrest⟩⟩,
            fun ⟨_, h⟩ ↦ h.imp id fun ⟨γ, hγ, hrest⟩ ↦
              ⟨γ, hγ, apply (ρ 1) γ, apply_mem_codomain hf (htr α hα γ hγ),
                pair_apply_mem (isFunction_of_isFunc hf)
                  ((dom_eq_of_isFunc hf).symm ▸ htr α hα γ hγ), hrest⟩⟩
        · exact ⟨fun h ↦ (hs (hBα_sub h)).elim, fun ⟨h, _⟩ ↦ (hs h).elim⟩
      · intro heq B hBp hαB s hs
        rw [(apply_eq_of_mem (isFunction_of_isFunc hf) hαB).symm, heq, ZFSet.mem_sep]
        refine ⟨fun ⟨_, h⟩ ↦ h.imp id fun ⟨γ, hγ, hrest⟩ ↦
            ⟨γ, hγ, apply (ρ 1) γ, apply_mem_codomain hf (htr α hα γ hγ),
              pair_apply_mem (isFunction_of_isFunc hf)
                ((dom_eq_of_isFunc hf).symm ▸ htr α hα γ hγ), hrest⟩,
          fun h ↦ ⟨hs, h.imp id fun ⟨γ, hγ, B', hB'p, hγB', hrest⟩ ↦
            ⟨γ, hγ, (hpair_iff γ hγ B').mp ⟨hB'p, hγB'⟩ ▸ hrest⟩⟩⟩

set_option linter.longDeclaration false in
/-- Any maximal antichain `A` of an ultrafilter Laver forcing `F₀.poset` in `V₀`
remains maximal in `F₁.poset` in any outer transitive model `V₁ ⊇ V₀`
whenever `F₀.fan t ⊆ F₁.fan t` for all `t ∈ finSeqs ω`. -/
theorem fan_max_antichain_stays_max
    {V₀ V₁ : Set ZFSet.{u}} [TransitiveModel V₀] [TransitiveModel V₁]
    (hsub : V₀ ⊆ V₁) (F₀ : System V₀) (F₁ : System V₁)
    (hext : ∀ t ∈ finSeqs ZFSet.omega.{u}, F₀.fan t ⊆ F₁.fan t)
    {A : ZFSet.{u}} (hAm : A ∈ V₀) (hA : F₀.poset.IsAntichain A)
    (hAmax : ∀ T ∈ F₀.poset.P, ∃ T' ∈ A, F₀.poset.Compat T T') :
    ∀ T ∈ F₁.poset.P, ∃ T' ∈ A, F₁.poset.Compat T T' := by
  have hU := finSeqs_mem_of_mem (omega_mem (M := V₀))
  have hPU := powersetIn_mem hU
  let S := ZFSet.sep (fun s ↦ ∀ T' ∈ A, ∀ t ∈ T', F₀.Stem T' t → ¬ (s ∈ T' ∧ t ⊆ s))
    (finSeqs ZFSet.omega.{u})
  have hSm : S ∈ V₀ := by
    have _ := hAm
    exact sep_mem_of_definable (by zfdef [F₀.definable_stem]) hU
  have hcompat_of_hit : ∀ T ∈ F₁.poset.P, ∀ sT, F₁.Stem T sT →
      ∀ T' ∈ A, ∀ s', F₀.Stem T' s' →
      ∀ s ∈ T, sT ⊆ s → s ∈ T' → s' ⊆ s → F₁.poset.Compat T T' := by
    intro T hTP sT hsT T' hT'A s' hs' s hsT_m hssT hsT'_m hss'
    have hT'P₀ : T' ∈ F₀.poset.P := hA.1 hT'A
    have hT'm : T' ∈ V₀ := TransitiveModel.trans F₀.poset.P_mem hT'P₀
    have hT'L₀ := (F₀.mem_poset.mp hT'P₀).1
    have hT's : F₁.Stem T' s' := ⟨hs'.1, hs'.2.1, fun t ht hst ↦
      hext t (hT'L₀.2.1 ht) (hs'.2.2 t ht hst)⟩
    have hT'P₁ : T' ∈ F₁.poset.P :=
      F₁.mem_poset.mpr ⟨⟨hsub hT'm, hT'L₀.2.1, hT'L₀.2.2⟩, s', hT's⟩
    obtain ⟨hle₁, hc₁⟩ := hsT.cone hTP hsT_m hssT
    obtain ⟨hle₂, hc₂⟩ := hT's.cone hT'P₁ hsT'_m hss'
    obtain ⟨hInt, _⟩ := hc₁.inter (F₁.le_iff.mp hle₁).1 hc₂ (F₁.le_iff.mp hle₂).1
    exact ⟨laverSubtree T s ∩ laverSubtree T' s, hInt,
      F₁.le_iff.mpr ⟨hInt, hTP, fun _ hx ↦ laverSubtree_subset _ _ (ZFSet.mem_inter.mp hx).1⟩,
      F₁.le_iff.mpr ⟨hInt, hT'P₁, fun _ hx ↦ laverSubtree_subset _ _ (ZFSet.mem_inter.mp hx).2⟩⟩
  have hdef_seq := def_isFanBadSeq F₀ hSm
  have hκ_ord : ZFSet.IsOrdinal (aleph1In V₀) := isOrdinal_aleph1In
  have hκ_mem : aleph1In V₀ ∈ V₀ := aleph1In_mem
  have hdef_snoc_step : Definable2 V₀ fun g s ↦
      s ∈ g ∨ ∃ A' ∈ F₀.fan s, ∀ k ∈ A', snoc s k ∈ g := by
    have h : Definable2 V₀ fun g s ↦
        s ∈ g ∨ ∃ A' ∈ V₀, ∃ F ∈ V₀, F = F₀.fan s ∧ A' ∈ F ∧
          ∀ k ∈ A', ∃ t ∈ V₀, t = snoc s k ∧ t ∈ g := by
      zfdef [F₀.defn, F₀.mem, definable_snoc, snoc_mem_model]
    exact h.of_iff fun ρ hρ ↦ or_congr_right
      ⟨fun ⟨A', _, F, _, hFe, hAF, hall⟩ ↦ ⟨A', hFe ▸ hAF, fun k hk ↦ by
          obtain ⟨_, _, ht, htb⟩ := hall k hk; exact ht ▸ htb⟩,
       fun ⟨A', hAF, hall⟩ ↦ ⟨A', TransitiveModel.trans (F₀.mem _ (hρ 1)) hAF,
          F₀.fan (ρ 1), F₀.mem _ (hρ 1), rfl, hAF, fun k hk ↦
            ⟨snoc (ρ 1) k, snoc_mem_model (ρ 1) (hρ 1) k
              (TransitiveModel.trans (TransitiveModel.trans (F₀.mem _ (hρ 1)) hAF) hk),
              rfl, hall k hk⟩⟩⟩
  have hdef_next : Definable2 V₀ fun B f ↦
      ∀ s ∈ finSeqs ZFSet.omega.{u}, s ∈ B ↔
        s ∉ S ∨ ∃ g ∈ V₀, ∃ γ ∈ dom f, ZFSet.pair γ g ∈ f ∧
          (s ∈ g ∨ ∃ A' ∈ F₀.fan s, ∀ k ∈ A', snoc s k ∈ g) := by
    have hdom_d : Definable2 V₀ fun γ f ↦ γ ∈ dom f := by
      have h : Definable2 V₀ fun γ f ↦ ∃ y ∈ V₀, ZFSet.pair γ y ∈ f := by zfdef
      exact h.of_iff fun ρ hρ ↦
        ⟨fun ⟨y, _, hy⟩ ↦ mem_dom.mpr ⟨y, hy⟩,
         fun h ↦ by
           obtain ⟨y, hy⟩ := mem_dom.mp h
           exact ⟨y, TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨ρ 0, hy⟩), hy⟩⟩
    zfdef [hdef_snoc_step, hdom_d]
  have hseq_ex : ∀ β, β ∈ aleph1In V₀ → ∃ f ∈ V₀, IsFanBadSeq F₀ S β f := fun β ↦ by
    induction β using ZFSet.mem_wf.induction with
    | h β ih =>
    intro hβ
    have hβ_ord : ZFSet.IsOrdinal β := hκ_ord.mem hβ
    have hβm : β ∈ V₀ := TransitiveModel.trans hκ_mem hβ
    let R (γ B : ZFSet.{u}) : Prop :=
      ∃ f ∈ V₀, IsFanBadSeq F₀ S γ f ∧ B ∈ powersetIn V₀ (finSeqs ZFSet.omega.{u}) ∧
        ∀ s ∈ finSeqs ZFSet.omega.{u}, s ∈ B ↔
          s ∉ S ∨ ∃ g ∈ V₀, ∃ δ ∈ dom f, ZFSet.pair δ g ∈ f ∧
            (s ∈ g ∨ ∃ A' ∈ F₀.fan s, ∀ k ∈ A', snoc s k ∈ g)
    have hR : Definable2 V₀ R := by unfold R; zfdef [hdef_seq, hdef_next]
    let fβ := ZFSet.pairSep R β (powersetIn V₀ (finSeqs ZFSet.omega.{u}))
    have hfβm : fβ ∈ V₀ := pairSep_mem hR hβm hPU
    have htot : ∀ γ ∈ β, ∃ B ∈ powersetIn V₀ (finSeqs ZFSet.omega.{u}), R γ B := by
      intro γ hγ
      obtain ⟨g, hgm, hg⟩ := ih γ hγ (hκ_ord.isTransitive β hβ hγ)
      have hBm : ZFSet.sep (fun s ↦ s ∉ S ∨ ∃ δ ∈ γ, s ∈ apply g δ ∨
          ∃ A' ∈ F₀.fan s, ∀ k ∈ A', snoc s k ∈ apply g δ) (finSeqs ZFSet.omega.{u}) ∈ V₀ := by
        have hd : Definable1 V₀ fun s ↦ s ∉ S ∨ ∃ δ ∈ γ,
            ∃ y ∈ powersetIn V₀ (finSeqs ZFSet.omega.{u}), ZFSet.pair δ y ∈ g ∧
              (s ∈ y ∨ ∃ A' ∈ F₀.fan s, ∀ k ∈ A', snoc s k ∈ y) := by
          have hst : Definable2 V₀ fun y s ↦
              s ∈ y ∨ ∃ A' ∈ F₀.fan s, ∀ k ∈ A', snoc s k ∈ y := by
            have h : Definable2 V₀ fun y s ↦
                s ∈ y ∨ ∃ A' ∈ V₀, ∃ F ∈ V₀, F = F₀.fan s ∧ A' ∈ F ∧
                  ∀ k ∈ A', ∃ t ∈ V₀, t = snoc s k ∧ t ∈ y := by
              zfdef [F₀.defn, F₀.mem, definable_snoc, snoc_mem_model]
            exact h.of_iff fun ρ hρ ↦ or_congr_right
              ⟨fun ⟨A', _, F, _, hFe, hAF, hall⟩ ↦ ⟨A', hFe ▸ hAF, fun k hk ↦ by
                  obtain ⟨_, _, ht, htb⟩ := hall k hk; exact ht ▸ htb⟩,
               fun ⟨A', hAF, hall⟩ ↦ ⟨A', TransitiveModel.trans (F₀.mem _ (hρ 1)) hAF,
                  F₀.fan (ρ 1), F₀.mem _ (hρ 1), rfl, hAF, fun k hk ↦
                    ⟨snoc (ρ 1) k, snoc_mem_model (ρ 1) (hρ 1) k
                      (TransitiveModel.trans (TransitiveModel.trans (F₀.mem _ (hρ 1)) hAF) hk),
                      rfl, hall k hk⟩⟩⟩
          have _ : powersetIn V₀ (finSeqs ZFSet.omega.{u}) ∈ V₀ := hPU
          have _ : S ∈ V₀ := hSm
          have _ : γ ∈ V₀ := TransitiveModel.trans hβm hγ
          have _ : g ∈ V₀ := hgm
          bookdef [hst]
        exact sep_mem_of_definable (hd.of_iff fun ρ _ ↦ or_congr_right
          (exists_congr fun δ ↦ and_congr_right fun hδ ↦
            ⟨fun ⟨y, _, hδy, hr⟩ ↦
                (apply_eq_of_mem (isFunction_of_isFunc hg.2.1) hδy).symm ▸ hr,
             fun hr ↦ ⟨apply g δ, apply_mem_codomain hg.2.1 hδ,
               pair_apply_mem (isFunction_of_isFunc hg.2.1)
                 ((dom_eq_of_isFunc hg.2.1).symm ▸ hδ), hr⟩⟩)) hU
      have hBpow := (mem_powersetIn hU).mpr ⟨hBm, ZFSet.sep_subset⟩
      refine ⟨_, hBpow, g, hgm, hg, hBpow, fun s hs ↦ ?_⟩
      rw [ZFSet.mem_sep]
      refine ⟨fun ⟨_, h⟩ ↦ h.imp id fun ⟨δ, hδ, hr⟩ ↦
          ⟨apply g δ, TransitiveModel.trans hPU (apply_mem_codomain hg.2.1 hδ),
           δ, (dom_eq_of_isFunc hg.2.1).symm ▸ hδ,
           pair_apply_mem (isFunction_of_isFunc hg.2.1)
             ((dom_eq_of_isFunc hg.2.1).symm ▸ hδ), hr⟩,
        fun h ↦ ⟨hs, h.imp id fun ⟨y, _, δ, hδd, hδy, hr⟩ ↦
          ⟨δ, (dom_eq_of_isFunc hg.2.1) ▸ hδd,
           (apply_eq_of_mem (isFunction_of_isFunc hg.2.1) hδy).symm ▸ hr⟩⟩⟩
    have hfun : ZFSet.IsFunc β (powersetIn V₀ (finSeqs ZFSet.omega.{u})) fβ := by
      refine ⟨Filling.pairSep_subset, fun γ hγ ↦ ?_⟩
      obtain ⟨B, hBp, hRγ⟩ := htot γ hγ
      refine ⟨B, Filling.pair_mem_pairSep.mpr ⟨hγ, hBp, hRγ⟩, fun B' hB' ↦ ?_⟩
      obtain ⟨g₁, -, hg₁, -, hB₁⟩ := hRγ
      obtain ⟨g₂, -, hg₂, hB'p, hB₂⟩ := (Filling.pair_mem_pairSep.mp hB').2.2
      have hgeq : g₁ = g₂ := isFanBadSeq_unique hg₁ hg₂
      subst hgeq
      refine ZFSet.ext fun s ↦ ?_
      by_cases hs : s ∈ finSeqs ZFSet.omega.{u}
      · rw [hB₂ s hs, ← hB₁ s hs]
      · exact ⟨fun h ↦ (hs (((mem_powersetIn hU).mp hB'p).2 h)).elim,
          fun h ↦ (hs (((mem_powersetIn hU).mp hBp).2 h)).elim⟩
    have happ_eq : ∀ γ ∈ β, ∀ g, IsFanBadSeq F₀ S γ g →
        ∀ δ ∈ γ, apply fβ δ = apply g δ := by
      intro γ hγ g hg δ hδ
      have hδβ := hβ_ord.isTransitive γ hγ hδ
      have hmem := pair_apply_mem (isFunction_of_isFunc hfun) ((dom_eq_of_isFunc hfun).symm ▸ hδβ)
      obtain ⟨g₀, -, hg₀, hB₀p, hB₀⟩ := (Filling.pair_mem_pairSep.mp hmem).2.2
      have hδ_ord : ZFSet.IsOrdinal δ := hβ_ord.mem hδβ
      have hδsub : δ ⊆ γ := fun x hx ↦ (hβ_ord.mem hγ).isTransitive δ hδ hx
      have hsub_eq := isFanBadSeq_mem_ext hδ_ord hδsub hg hg₀
      rw [hg.2.2 δ hδ]
      refine ZFSet.ext fun s ↦ ?_
      rw [ZFSet.mem_sep]
      by_cases hs : s ∈ finSeqs ZFSet.omega.{u}
      · rw [hB₀ s hs]
        refine ⟨fun h ↦ ⟨hs, h.imp id fun ⟨y, _, ε, hεd, hεy, hr⟩ ↦ ?_⟩,
          fun ⟨_, h⟩ ↦ h.imp id fun ⟨ε, hε, hr⟩ ↦ ?_⟩
        · have hε : ε ∈ δ := (dom_eq_of_isFunc hg₀.2.1) ▸ hεd
          have hy := (apply_eq_of_mem (isFunction_of_isFunc hg₀.2.1) hεy).symm
          exact ⟨ε, hε, by rw [hsub_eq ε hε, ← hy]; exact hr⟩
        · have hεd : ε ∈ dom g₀ := (dom_eq_of_isFunc hg₀.2.1).symm ▸ hε
          exact ⟨apply g₀ ε, TransitiveModel.trans hPU (apply_mem_codomain hg₀.2.1 hε),
            ε, hεd, pair_apply_mem (isFunction_of_isFunc hg₀.2.1) hεd,
            by rw [← hsub_eq ε hε]; exact hr⟩
      · exact ⟨fun h ↦ (hs (((mem_powersetIn hU).mp hB₀p).2 h)).elim, fun ⟨h, _⟩ ↦ (hs h).elim⟩
    refine ⟨fβ, hfβm, fun α hα δ hδ ↦ hβ_ord.isTransitive α hα hδ, hfun, fun γ hγ ↦ ?_⟩
    obtain ⟨g, -, hg, hBp, hB⟩ := (Filling.pair_mem_pairSep.mp
      (pair_apply_mem (isFunction_of_isFunc hfun) ((dom_eq_of_isFunc hfun).symm ▸ hγ))).2.2
    refine ZFSet.ext fun s ↦ ?_
    rw [ZFSet.mem_sep]
    by_cases hs : s ∈ finSeqs ZFSet.omega.{u}
    · rw [hB s hs]
      refine ⟨fun h ↦ ⟨hs, h.imp id fun ⟨y, _, δ, hδd, hδy, hr⟩ ↦ ?_⟩,
        fun ⟨_, h⟩ ↦ h.imp id fun ⟨δ, hδ, hr⟩ ↦ ?_⟩
      · have hδ : δ ∈ γ := (dom_eq_of_isFunc hg.2.1) ▸ hδd
        have hy := (apply_eq_of_mem (isFunction_of_isFunc hg.2.1) hδy).symm
        exact ⟨δ, hδ, by rw [happ_eq γ hγ g hg δ hδ, ← hy]; exact hr⟩
      · have hδd : δ ∈ dom g := (dom_eq_of_isFunc hg.2.1).symm ▸ hδ
        exact ⟨apply g δ, TransitiveModel.trans hPU (apply_mem_codomain hg.2.1 hδ),
          δ, hδd, pair_apply_mem (isFunction_of_isFunc hg.2.1) hδd,
          by rw [← happ_eq γ hγ g hg δ hδ]; exact hr⟩
    · exact ⟨fun h ↦ (hs (((mem_powersetIn hU).mp hBp).2 h)).elim, fun ⟨h, _⟩ ↦ (hs h).elim⟩
  have hGR_wrap : True := trivial
  let GR (α B : ZFSet.{u}) : Prop :=
    ∃ f ∈ V₀, IsFanBadSeq F₀ S (insert α α) f ∧ B ∈ powersetIn V₀ (finSeqs ZFSet.omega.{u}) ∧
      ZFSet.pair α B ∈ f
  have hGR : Definable2 V₀ GR := by
    have hsucc : Definable2 V₀ fun β α ↦ β = insert α α := by
      have h : Definable2 V₀ fun β α ↦ ∀ z ∈ V₀, z ∈ β ↔ z = α ∨ z ∈ α := by zfdef
      exact h.of_iff fun ρ hρ ↦ by
        have hm := insert_mem (hρ 1) (hρ 1)
        constructor
        · intro hall; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ V₀
          · rw [hall z hz, ZFSet.mem_insert_iff]
          · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 0) h)).elim,
              fun h ↦ (hz (TransitiveModel.trans hm h)).elim⟩
        · intro he z _; rw [he, ZFSet.mem_insert_iff]
    have h : Definable2 V₀ fun α B ↦
        ∃ β ∈ V₀, β = insert α α ∧ ∃ f ∈ V₀, IsFanBadSeq F₀ S β f ∧
          B ∈ powersetIn V₀ (finSeqs ZFSet.omega.{u}) ∧ ZFSet.pair α B ∈ f := by
      zfdef [hsucc, hdef_seq]
    exact h.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, hβ, rest⟩ ↦ by rw [hβ] at rest; exact rest,
       fun rest ↦ ⟨insert (ρ 0) (ρ 0), insert_mem (hρ 0) (hρ 0), rfl, rest⟩⟩
  have hκ_lim : ∀ α ∈ aleph1In V₀, insert α α ∈ aleph1In V₀ := fun α hα ↦
    isLimitOrdinal_aleph1In.2.2 α hα
  obtain ⟨G, hGm, hGf, hGr⟩ := exists_selector_of_definable hκ_mem hPU hGR fun α hα ↦ by
    obtain ⟨f, hfm, hf⟩ := hseq_ex (insert α α) (hκ_lim α hα)
    exact ⟨apply f α, apply_mem_codomain hf.2.1 (ZFSet.mem_insert _ _),
      f, hfm, hf, apply_mem_codomain hf.2.1 (ZFSet.mem_insert _ _),
      pair_apply_mem (isFunction_of_isFunc hf.2.1)
        ((dom_eq_of_isFunc hf.2.1).symm ▸ ZFSet.mem_insert _ _)⟩
  have hG_spec : ∀ α ∈ aleph1In V₀, apply G α = ZFSet.sep (fun s ↦
      s ∉ S ∨ ∃ γ ∈ α, s ∈ apply G γ ∨
        ∃ A' ∈ F₀.fan s, ∀ k ∈ A', snoc s k ∈ apply G γ) (finSeqs ZFSet.omega.{u}) := by
    intro α hα
    obtain ⟨f, -, hf, -, hαB⟩ := hGr α hα
    rw [(apply_eq_of_mem (isFunction_of_isFunc hf.2.1) hαB).symm, hf.2.2 α (ZFSet.mem_insert _ _)]
    refine ZFSet.ext fun s ↦ ?_
    simp only [ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ or_congr_right (exists_congr fun γ ↦ and_congr_right fun hγ ↦ ?_)
    have hγα : γ ∈ aleph1In V₀ := hκ_ord.isTransitive α hα hγ
    obtain ⟨g, -, hg, -, hγB⟩ := hGr γ hγα
    have hsub : insert γ γ ⊆ insert α α := fun x hx ↦ by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      · exact ZFSet.mem_insert_of_mem α hγ
      · exact ZFSet.mem_insert_of_mem α ((hκ_ord.mem hα).isTransitive γ hγ hx)
    have hfg := isFanBadSeq_mem_ext (hκ_ord.mem (hκ_lim γ hγα)) hsub hf hg γ (ZFSet.mem_insert _ _)
    rw [hfg, apply_eq_of_mem (isFunction_of_isFunc hg.2.1) hγB]
  -- Stabilization: `∃ α ∈ aleph1In V₀, apply G (insert α α) = apply G α`.
  have hstab : ∃ α ∈ aleph1In V₀, apply G (insert α α) = apply G α := by
    by_contra hno; push Not at hno
    have hsub_step : ∀ α ∈ aleph1In V₀, apply G α ⊆ apply G (insert α α) := fun α hα s hs ↦ by
      have hs' := ZFSet.mem_sep.mp (hG_spec α hα ▸ hs)
      rw [hG_spec (insert α α) (hκ_lim α hα), ZFSet.mem_sep]
      exact ⟨hs'.1, .inr ⟨α, ZFSet.mem_insert α α, .inl hs⟩⟩
    have hdiff_ne : ∀ α ∈ aleph1In V₀, ∃ s ∈ finSeqs ZFSet.omega.{u},
        s ∈ apply G (insert α α) ∧ s ∉ apply G α := fun α hα ↦ by
      by_contra hnone; push Not at hnone
      apply hno α hα
      refine ZFSet.ext fun s ↦ ⟨fun hs ↦ ?_, fun hs ↦ hsub_step α hα hs⟩
      exact hnone s (((mem_powersetIn hU).mp (apply_mem_codomain hGf (hκ_lim α hα))).2 hs) hs
    have hDR : Definable2 V₀ fun α s ↦
        α ∈ aleph1In V₀ ∧ s ∈ apply G (insert α α) ∧ s ∉ apply G α := by
      have _ := hGm
      have hsucc : Definable2 V₀ fun β α ↦ β = insert α α := by
        have h : Definable2 V₀ fun β α ↦ ∀ z ∈ V₀, z ∈ β ↔ z = α ∨ z ∈ α := by zfdef
        exact h.of_iff fun ρ hρ ↦ by
          have hm := insert_mem (hρ 1) (hρ 1)
          constructor
          · intro hall; refine ZFSet.ext fun z ↦ ?_
            by_cases hz : z ∈ V₀
            · rw [hall z hz, ZFSet.mem_insert_iff]
            · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 0) h)).elim,
                fun h ↦ (hz (TransitiveModel.trans hm h)).elim⟩
          · intro he z _; rw [he, ZFSet.mem_insert_iff]
      have h : Definable2 V₀ fun α s ↦
          α ∈ aleph1In V₀ ∧
          (∃ β ∈ V₀, β = insert α α ∧ ∃ B ∈ V₀, ZFSet.pair β B ∈ G ∧ s ∈ B) ∧
          (∃ B ∈ V₀, ZFSet.pair α B ∈ G ∧ s ∉ B) := by zfdef [hsucc]
      exact h.of_iff fun ρ hρ ↦ and_congr_right fun hα ↦ and_congr
        ⟨fun ⟨_, _, hβ, B, _, hGB, hs⟩ ↦ by
            rw [hβ] at hGB
            rwa [apply_eq_of_mem (isFunction_of_isFunc hGf) hGB],
         fun hs ↦ ⟨insert (ρ 0) (ρ 0), insert_mem (hρ 0) (hρ 0), rfl,
            apply G (insert (ρ 0) (ρ 0)), app_mem _ hGm _ (insert_mem (hρ 0) (hρ 0)),
            pair_apply_mem (isFunction_of_isFunc hGf)
              ((dom_eq_of_isFunc hGf).symm ▸ hκ_lim _ hα), hs⟩⟩
        ⟨fun ⟨B, _, hGB, hs⟩ ↦ by rwa [apply_eq_of_mem (isFunction_of_isFunc hGf) hGB],
         fun hs ↦ ⟨apply G (ρ 0), app_mem _ hGm _ (hρ 0),
           pair_apply_mem (isFunction_of_isFunc hGf)
             ((dom_eq_of_isFunc hGf).symm ▸ hα), hs⟩⟩
    obtain ⟨sel, hselm, hself, hselr⟩ :=
      exists_selector_of_definable hκ_mem hU hDR fun α hα ↦ by
        obtain ⟨s, hsu, h1, h2⟩ := hdiff_ne α hα
        exact ⟨s, hsu, hα, h1, h2⟩
    have hinj : IsInjection (aleph1In V₀) (finSeqs ZFSet.omega.{u}) sel := by
      refine ⟨hself, fun α₁ h₁ α₂ h₂ s _ hm₁ hm₂ ↦ ?_⟩
      have hs₁ := (apply_eq_of_mem (isFunction_of_isFunc hself) hm₁).symm ▸ (hselr α₁ h₁).2
      have hs₂ := (apply_eq_of_mem (isFunction_of_isFunc hself) hm₂).symm ▸ (hselr α₂ h₂).2
      rcases ZFSet.IsOrdinal.mem_trichotomous (hκ_ord.mem h₁) (hκ_ord.mem h₂) with hlt | heq | hgt
      · have hle : insert α₁ α₁ ⊆ α₂ := fun x hx ↦ by
          rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
          · exact hlt
          · exact (hκ_ord.mem h₂).isTransitive α₁ hlt hx
        have hsub₁₂ : apply G (insert α₁ α₁) ⊆ apply G α₂ := fun t ht ↦ by
          rw [hG_spec α₂ h₂, ZFSet.mem_sep]
          have htu := ((mem_powersetIn hU).mp (apply_mem_codomain hGf (hκ_lim α₁ h₁))).2 ht
          rcases ZFSet.IsOrdinal.mem_trichotomous (hκ_ord.mem (hκ_lim α₁ h₁)) (hκ_ord.mem h₂) with
            h | h | h
          · exact ⟨htu, .inr ⟨insert α₁ α₁, h, .inl ht⟩⟩
          · exact ⟨htu, (ZFSet.mem_sep.mp (h ▸ hG_spec (insert α₁ α₁) (hκ_lim α₁ h₁) ▸ ht)).2⟩
          · exact (ZFSet.mem_irrefl α₂ (hle h)).elim
        exact (hs₂.2 (hsub₁₂ hs₁.1)).elim
      · exact heq
      · have hle : insert α₂ α₂ ⊆ α₁ := fun x hx ↦ by
          rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
          · exact hgt
          · exact (hκ_ord.mem h₁).isTransitive α₂ hgt hx
        have hsub₂₁ : apply G (insert α₂ α₂) ⊆ apply G α₁ := fun t ht ↦ by
          rw [hG_spec α₁ h₁, ZFSet.mem_sep]
          have htu := ((mem_powersetIn hU).mp (apply_mem_codomain hGf (hκ_lim α₂ h₂))).2 ht
          rcases ZFSet.IsOrdinal.mem_trichotomous (hκ_ord.mem (hκ_lim α₂ h₂)) (hκ_ord.mem h₁) with
            h | h | h
          · exact ⟨htu, .inr ⟨insert α₂ α₂, h, .inl ht⟩⟩
          · exact ⟨htu, (ZFSet.mem_sep.mp (h ▸ hG_spec (insert α₂ α₂) (hκ_lim α₂ h₂) ▸ ht)).2⟩
          · exact (ZFSet.mem_irrefl α₁ (hle h)).elim
        exact (hs₁.2 (hsub₂₁ hs₂.1)).elim
    exact not_isCountableIn_aleph1In
      (isCountableIn_of_hasInjectionIn hκ_mem hU ⟨sel, hselm, hinj⟩ isCountableIn_finSeqs_omega)
  obtain ⟨α, hα, hfix⟩ := hstab
  -- Show `finSeqs ω ⊆ apply G α` using `Stem.prune` and maximality of `A`.
  have hcov : finSeqs ZFSet.omega.{u} ⊆ apply G α := by
    intro s₀ hs₀
    by_contra hnot
    let T_full := laverSubtree (finSeqs ZFSet.omega.{u}) s₀
    have hT_full_m := laverSubtree_mem hU (TransitiveModel.trans hU hs₀)
    obtain ⟨hl_full, hs_full⟩ := (System.stem_full F₀).cone F₀.poset.one_mem_P hs₀
      (ZFSet.empty_subset s₀)
    have hB_m : apply G α ∈ V₀ := TransitiveModel.trans hPU (apply_mem_codomain hGf hα)
    have hR_def : Definable2 V₀ fun _ k ↦ True := by zfdef
    obtain ⟨T₀, hT₀_le, hT₀_s, hT₀_e⟩ :=
      hs_full.prune hl_full.mem_left (R := fun t k ↦ t ∉ apply G α → snoc t k ∉ apply G α)
        (by zfdef [definable_snoc, snoc_mem_model])
        fun t ht _ ↦ by
          by_cases htB : t ∈ apply G α
          · exact ⟨ZFSet.omega.{u}, (F₀.ultra t (laverSubtree_subset _ _ ht)).top,
              fun _ _ _ h ↦ (h htB).elim⟩
          · have hnot_s : ¬ ∃ A' ∈ F₀.fan t, ∀ k ∈ A', snoc t k ∈ apply G α := fun h ↦
              htB (by
                rw [← hfix, hG_spec (insert α α) (hκ_lim α hα), ZFSet.mem_sep]
                exact ⟨laverSubtree_subset _ _ ht, .inr ⟨α, ZFSet.mem_insert α α, .inr h⟩⟩)
            let C := ZFSet.sep (fun k ↦ snoc t k ∈ apply G α) ZFSet.omega.{u}
            have hCm : C ∈ V₀ := by
              have htm := TransitiveModel.trans hT_full_m ht
              exact sep_mem_of_definable (by zfdef [definable_snoc, snoc_mem_model]) omega_mem
            have hu := F₀.ultra t (laverSubtree_subset _ _ ht)
            rcases hu.ultra C ((mem_powersetIn omega_mem).mpr ⟨hCm, ZFSet.sep_subset⟩) with hC | hC
            · exact (hnot_s ⟨C, hC, fun k hk ↦ (ZFSet.mem_sep.mp hk).2⟩).elim
            · exact ⟨ZFSet.omega.{u} \ C, hC, fun k hk _ _ hmem ↦
                (ZFSet.mem_sdiff.mp hk).2
                  (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sdiff.mp hk).1, hmem⟩)⟩
    have hT₀_sub : ∀ t ∈ T₀, s₀ ⊆ t → t ∈ S := by
      intro t ht hst
      have hnb : t ∉ apply G α := hT₀_s.induct hT₀_le.mem_left hnot
        (fun _ hv hvs h _ hk hvk ↦ hT₀_e _ hv hvs _ hk hvk h) ht hst
      by_contra hns
      exact hnb (by rw [hG_spec α hα, ZFSet.mem_sep]; exact ⟨laverSubtree_subset _ _
        ((F₀.le_iff.mp hT₀_le).2.2 ht), .inl hns⟩)
    obtain ⟨T', hT'A, W, hW, hW1, hW2⟩ := hAmax T₀ hT₀_le.mem_left
    obtain ⟨sW, hsW⟩ := (F₀.mem_poset.mp hW).2
    have h1 := (F₀.le_iff.mp hW1).2.2 hsW.1
    have h2 := (F₀.le_iff.mp hW2).2.2 hsW.1
    have hstem_mono : ∀ {T₁ s₁ T₂ s₂ : ZFSet.{u}},
        T₁ ∈ F₀.poset.P → T₂ ∈ F₀.poset.P →
        F₀.Stem T₁ s₁ → F₀.Stem T₂ s₂ → T₂ ⊆ T₁ → s₁ ⊆ s₂ := by
      intro T₁ s₁ T₂ s₂ h1P h2P hs₁ hs₂ h21
      rcases hs₁.2.1 s₂ (h21 hs₂.1) with h | h
      · have heq : s₂ = s₁ := by
          by_contra hne
          have h1s := (F₀.mem_poset.mp h1P).1.2.1 (h21 hs₂.1)
          have h2s := (F₀.mem_poset.mp h1P).1.2.1 hs₁.1
          obtain ⟨n₁, hn₁, hf₁⟩ := mem_finSeqs.mp h1s
          obtain ⟨n₂, hn₂, hf₂⟩ := mem_finSeqs.mp h2s
          have hn₁_lt : n₁ ∈ n₂ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous
                (isOrdinal_omega.mem hn₁) (isOrdinal_omega.mem hn₂) with hl | he | hg
            · exact hl
            · refine (hne (func_ext (he ▸ hf₁) hf₂ fun i hi ↦ ?_)).elim
              have hia := pair_apply_mem (isFunction_of_isFunc hf₁)
                ((dom_eq_of_isFunc hf₁).symm ▸ (he ▸ hi))
              exact (apply_eq_of_mem (isFunction_of_isFunc hf₂) (h hia)).symm
            · have hmem : n₂ ∈ dom s₂ := (dom_eq_of_isFunc hf₁).symm ▸ hg
              obtain ⟨y, hy⟩ := mem_dom.mp hmem
              exact (ZFSet.mem_irrefl n₂ (ZFSet.pair_mem_prod.mp (hf₂.1 (h hy))).1).elim
          let k₀ := apply s₁ n₁
          obtain ⟨k, -, hkgt, hk⟩ :=
            (F₀.ultra s₂ h1s).unbounded _ (hs₂.2.2 s₂ hs₂.1 (fun _ hx ↦ hx)) _
              (apply_mem_codomain hf₂ hn₁_lt)
          have hkne : k ≠ k₀ := fun he ↦ by
            have h1' : k₀ ∈ k₀ := by
              change apply s₁ n₁ ∈ k₀; rwa [← he]
            exact ZFSet.mem_irrefl k₀ h1'
          have hsk := h21 (ZFSet.mem_sep.mp hk).2
          rcases hs₁.2.1 (snoc s₂ k) hsk with hs | hs
          · have hpair : ZFSet.pair (dom s₂) k ∈ s₁ := hs (mem_snoc.mpr (.inl rfl))
            rw [dom_eq_of_isFunc hf₁] at hpair
            exact hkne (apply_eq_of_mem (isFunction_of_isFunc hf₂) hpair).symm
          · have hpair : ZFSet.pair n₁ (apply s₁ n₁) ∈ snoc s₂ k :=
              hs (pair_apply_mem (isFunction_of_isFunc hf₂)
                ((dom_eq_of_isFunc hf₂).symm ▸ hn₁_lt))
            rcases mem_snoc.mp hpair with he | hm'
            · have hk_eq : k = apply s₁ n₁ := (ZFSet.pair_inj.mp he).2.symm
              exact hkne hk_eq
            · exact (ZFSet.mem_irrefl n₁
                (by
                  have hmem : n₁ ∈ dom s₂ := mem_dom.mpr ⟨_, hm'⟩
                  rw [dom_eq_of_isFunc hf₁] at hmem; exact hmem)).elim
        exact heq.symm ▸ fun _ hx ↦ hx
      · exact h
    obtain ⟨s', hs'⟩ := (F₀.mem_poset.mp (hA.1 hT'A)).2
    have hs₀_sW : s₀ ⊆ sW :=
      hstem_mono hT₀_le.mem_left hW hT₀_s hsW (F₀.le_iff.mp hW1).2.2
    have hs'_sW : s' ⊆ sW :=
      hstem_mono (hA.1 hT'A) hW hs' hsW (F₀.le_iff.mp hW2).2.2
    exact (ZFSet.mem_sep.mp (hT₀_sub sW h1 hs₀_sW)).2 T' hT'A s' hs'.1 hs' ⟨h2, hs'_sW⟩
  -- Contradiction in `V₁` by minimal rank `γ₀ ∈ insert α α`.
  intro T hTP
  by_contra hno; push Not at hno
  obtain ⟨sT, hsT⟩ := (F₁.mem_poset.mp hTP).2
  have hT_sub : ∀ s ∈ T, sT ⊆ s → s ∈ S := fun s hs hst ↦
    ZFSet.mem_sep.mpr ⟨(F₁.mem_poset.mp hTP).1.2.1 hs, fun T' hT'A t _ ht ⟨hsT', hts⟩ ↦
      hno T' hT'A (hcompat_of_hit T hTP sT hsT T' hT'A t ht s hs hst hsT' hts)⟩
  have hαΓ : α ∈ { γ | γ ∈ insert α α ∧ ∃ s ∈ T, sT ⊆ s ∧ s ∈ apply G γ } :=
    ⟨ZFSet.mem_insert α α, sT, hsT.1, fun _ h ↦ h, hcov ((F₁.mem_poset.mp hTP).1.2.1 hsT.1)⟩
  let γ₀ := ZFSet.mem_wf.min { γ | γ ∈ insert α α ∧ ∃ s ∈ T, sT ⊆ s ∧ s ∈ apply G γ } ⟨α, hαΓ⟩
  have hγ₀Γ := ZFSet.mem_wf.min_mem { γ | γ ∈ insert α α ∧ ∃ s ∈ T, sT ⊆ s ∧ s ∈ apply G γ }
    ⟨α, hαΓ⟩
  have hmin : ∀ γ, (γ ∈ insert α α ∧ ∃ s ∈ T, sT ⊆ s ∧ s ∈ apply G γ) → γ ∉ γ₀ :=
    fun γ hγ ↦ WellFounded.not_lt_min ZFSet.mem_wf
      { γ | γ ∈ insert α α ∧ ∃ s ∈ T, sT ⊆ s ∧ s ∈ apply G γ } hγ
  obtain ⟨hγ₀_in, s, hs_T, hsT_s, hs_G⟩ := hγ₀Γ
  have hγ₀_κ : γ₀ ∈ aleph1In V₀ := by
    rcases ZFSet.mem_insert_iff.mp hγ₀_in with heq | h
    · change γ₀ = α at heq; rw [heq]; exact hα
    · exact hκ_ord.isTransitive α hα h
  have hγ_in_ins : ∀ {γ}, γ ∈ γ₀ → γ ∈ insert α α := fun {γ} hγγ₀ ↦ by
    rcases ZFSet.mem_insert_iff.mp hγ₀_in with heq | h
    · change γ₀ = α at heq
      exact ZFSet.mem_insert_of_mem α (by rwa [heq] at hγγ₀)
    · exact ZFSet.mem_insert_of_mem α ((hκ_ord.mem hα).isTransitive γ₀ h hγγ₀)
  rw [hG_spec γ₀ hγ₀_κ, ZFSet.mem_sep] at hs_G
  rcases hs_G.2 with hns | ⟨γ, hγγ₀, hmem | ⟨A', hA'F, hA'sub⟩⟩
  · exact hns (hT_sub s hs_T hsT_s)
  · exact hmin γ ⟨hγ_in_ins hγγ₀, s, hs_T, hsT_s, hmem⟩ hγγ₀
  · have hA'1 := hext s ((F₁.mem_poset.mp hTP).1.2.1 hs_T) hA'F
    have hlab := hsT.2.2 s hs_T hsT_s
    have hu := F₁.ultra s ((F₁.mem_poset.mp hTP).1.2.1 hs_T)
    obtain ⟨k, -, -, hk⟩ := hu.unbounded _ (hu.inter _ hA'1 _ hlab) _ (zfNat_mem_omega 0)
    obtain ⟨hkA, hkl⟩ := ZFSet.mem_inter.mp hk
    have hsnoc_T : snoc s k ∈ T := (ZFSet.mem_sep.mp hkl).2
    exact hmin γ ⟨hγ_in_ins hγγ₀, snoc s k, hsnoc_T, hsT_s.trans (subset_snoc s k),
      hA'sub k hkA⟩ hγγ₀

/-! ### 3. `FanTableLevel` and coherent level extension -/

/-- A single level `n` of a coherent `TagPartition`-indexed Laver-fan (`L`)
table sequence, reserving slice `0` (hence `P_tag.baseTag`) for full cones. -/
structure FanTableLevel {M : CTM.{u}} (P_tag : TagPartition M)
    (P : ForcingPoset M.carrier) (m U : ZFSet.{u}) (n : ℕ) where
  /-- The underlying `CaptureIteration.Table`. -/
  X : ZFSet.{u}
  /-- Validity of `X`. -/
  tbl : Table P m U X true
  /-- `X` is defined at every entry in `entries M.carrier true`. -/
  X_dom : ∀ e ∈ entries M.carrier true, ZFSet.pair e (apply X e) ∈ X
  /-- Full-cone fallback at `P_tag.baseTag` for every guide index `r`. -/
  X_base : ∀ r ∈ aleph1In M.carrier, ∀ G, IsGeneric P G →
    val G (apply X (ZFSet.pair r P_tag.baseTag)) =
      laverSubtree (finSeqs ZFSet.omega.{u}) (apply m r)
  /-- Full-cone fallback outside `InSliceUpTo n`. -/
  X_top_out : ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
    ¬ P_tag.InSliceUpTo n ξ → ∀ G, IsGeneric P G →
      val G (apply X (ZFSet.pair r ξ)) =
        laverSubtree (finSeqs ZFSet.omega.{u}) (apply m r)

/-- Helper: definable full-cone name term `check ∅ (laverSubtree (finSeqs ω) (apply m r))`. -/
private theorem def_fullCone_name {M : CTM.{u}} {m : ZFSet.{u}} (hm : Numbering M.carrier m) :
    Definable2 M.carrier fun a r ↦
      a = check ∅ (laverSubtree (finSeqs ZFSet.omega.{u}) (apply m r)) := by
  have hS := finSeqs_mem_of_mem (omega_mem (M := M.carrier))
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hck_m : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier := fun _ hx ↦ check_mem h0m hx
  have hck_d : Definable2 M.carrier fun c x ↦ c = check ∅ x :=
    ((definable2_check (M := M.carrier) h0m).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hls_m : ∀ s ∈ M.carrier, laverSubtree (finSeqs ZFSet.omega.{u}) s ∈ M.carrier :=
    fun _ hs ↦ laverSubtree_mem hS hs
  have hls_d : Definable2 M.carrier fun t s ↦ t = laverSubtree (finSeqs ZFSet.omega.{u}) s := by
    have h : Definable2 M.carrier fun t s ↦
        ∀ u ∈ M.carrier, u ∈ t ↔ u ∈ finSeqs ZFSet.omega.{u} ∧ (u ⊆ s ∨ s ⊆ u) := by zfdef
    exact h.of_iff fun ρ hρ ↦ by
      have hl := laverSubtree_mem hS (hρ 1)
      constructor
      · intro hall; refine ZFSet.ext fun u ↦ ?_
        by_cases hu : u ∈ M.carrier
        · rw [hall u hu, laverSubtree, ZFSet.mem_sep]
        · exact ⟨fun hx ↦ (hu (TransitiveModel.trans (hρ 0) hx)).elim,
            fun hx ↦ (hu (TransitiveModel.trans hl hx)).elim⟩
      · intro he u _; rw [he, laverSubtree, ZFSet.mem_sep]
  have _ := hm.mem
  have h : Definable2 M.carrier fun a r ↦
      ∃ s ∈ M.carrier, s = apply m r ∧
      ∃ t ∈ M.carrier, t = laverSubtree (finSeqs ZFSet.omega.{u}) s ∧ a = check ∅ t := by
    zfdef [def_app, app_mem, hls_d, hls_m, hck_d, hck_m]
  exact h.of_iff fun ρ hρ ↦ by
    have hsm := app_mem _ hm.mem _ (hρ 1)
    have htm := laverSubtree_mem hS hsm
    exact ⟨fun ⟨_, _, hs, _, _, ht, ha⟩ ↦ by rw [ha, ht, hs],
      fun ha ↦ ⟨apply m (ρ 1), hsm, rfl, _, htm, rfl, ha⟩⟩

/-- Helper: splice an optional old `Table` (on `InSliceUpTo n`), a fresh `Table`
`X_base` (on slice `n + 1`), and full cones (outside both, including slice `0`
and `P_tag.baseTag`) into a `FanTableLevel` at level `n`. -/
private theorem splice_fan_core {M : CTM.{u}} (P_tag : TagPartition M)
    {P : ForcingPoset M.carrier} {m U X_base : ZFSet.{u}}
    (ho : P.one = ∅) (hm : Numbering M.carrier m) (H : FanName P U)
    (hXb : Table P m U X_base true) (n : ℕ)
    (useOld : ZFSet.{u} → Prop) (hOld_def : Definable1 M.carrier useOld)
    (oldMap : ZFSet.{u} → ZFSet.{u})
    (hOld_mem : ∀ e ∈ entries M.carrier true, oldMap e ∈ laverNiceB M.carrier P.P P.le)
    (hOld_good : ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, useOld ξ →
      Good M.carrier P.P P.le U (apply m r) (oldMap (ZFSet.pair r ξ)))
    (hOld_def2 : Definable2 M.carrier fun y e ↦ y = oldMap e)
    (hdisj : ∀ η ∈ aleph1In M.carrier, ¬ useOld (P_tag.sliceTag (n + 1) η)) :
    ∃ X, Table P m U X true ∧
      (∀ e ∈ entries M.carrier true, ZFSet.pair e (apply X e) ∈ X) ∧
      (∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, useOld ξ →
        apply X (ZFSet.pair r ξ) = oldMap (ZFSet.pair r ξ)) ∧
      (∀ r ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
        apply X (ZFSet.pair r (P_tag.sliceTag (n + 1) η)) = apply X_base (ZFSet.pair r η)) ∧
      (∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
        ¬ useOld ξ → (¬ ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag (n + 1) η) →
        apply X (ZFSet.pair r ξ) =
          check ∅ (laverSubtree (finSeqs ZFSet.omega.{u}) (apply m r))) := by
  have hS := finSeqs_mem_of_mem (omega_mem (M := M.carrier))
  have hE := entries_mem (V := M.carrier) true
  have hB := laverNiceB_mem (M := M.carrier) P.P_mem P.le_mem
  have hκ := aleph1In_mem (M := M.carrier)
  have htag_iff : ∀ {ξ η : ZFSet.{u}}, η ∈ aleph1In M.carrier →
      (ZFSet.pair (ZFSet.pair (zfNat (n + 1)) η) ξ ∈ P_tag.enc ↔
        ξ = P_tag.sliceTag (n + 1) η) :=
    fun hη ↦
      ⟨fun hp ↦ (apply_eq_of_mem (isFunction_of_isFunc P_tag.enc_inj.1) hp).symm,
       fun he ↦ he ▸ CaptureVertices.graph P_tag.enc_inj.1
         (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega (n + 1), hη⟩)⟩
  let R (e a : ZFSet.{u}) : Prop :=
    ∃ r ∈ aleph1In M.carrier, ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair r ξ ∧
      ((useOld ξ ∧ a = oldMap e) ∨
       (¬ useOld ξ ∧ (∃ η ∈ aleph1In M.carrier,
          ZFSet.pair (ZFSet.pair (zfNat (n + 1)) η) ξ ∈ P_tag.enc ∧
          a = apply X_base (ZFSet.pair r η))) ∨
       (¬ useOld ξ ∧ (¬ ∃ η ∈ aleph1In M.carrier,
          ZFSet.pair (ZFSet.pair (zfNat (n + 1)) η) ξ ∈ P_tag.enc) ∧
          a = check ∅ (laverSubtree (finSeqs ZFSet.omega.{u}) (apply m r))))
  have hR_def : Definable2 M.carrier R := by
    have _ := hXb.mem; have _ := P_tag.enc_mem
    have _ : zfNat.{u} (n + 1) ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega _)
    have hXapp : Definable3 M.carrier fun a r η ↦ a = apply X_base (ZFSet.pair r η) := by
      zfdef [def_app, app_mem]
    have hXbm : ∀ r ∈ M.carrier, ∀ η ∈ M.carrier, apply X_base (ZFSet.pair r η) ∈ M.carrier :=
      fun r hr η hη ↦ app_mem _ hXb.mem _ (pair_mem hr hη)
    have hfc := def_fullCone_name hm
    have h : Definable2 M.carrier fun e a ↦
        ∃ r ∈ aleph1In M.carrier, ∃ ξ ∈ aleph1In M.carrier, e = ZFSet.pair r ξ ∧
          ((useOld ξ ∧ a = oldMap e) ∨
           (¬ useOld ξ ∧ (∃ η ∈ aleph1In M.carrier,
              ZFSet.pair (ZFSet.pair (zfNat (n + 1)) η) ξ ∈ P_tag.enc ∧
              ∃ y ∈ M.carrier, y = apply X_base (ZFSet.pair r η) ∧ a = y)) ∨
           (¬ useOld ξ ∧ (¬ ∃ η ∈ aleph1In M.carrier,
              ZFSet.pair (ZFSet.pair (zfNat (n + 1)) η) ξ ∈ P_tag.enc) ∧
              a = check ∅ (laverSubtree (finSeqs ZFSet.omega.{u}) (apply m r)))) := by
      zfdef [hOld_def, hOld_def2, hXapp, hXbm, hfc]
    exact h.of_iff fun _ _ ↦ exists_congr fun r ↦ and_congr_right fun hr ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        or_congr_right (or_congr_left (and_congr_right fun _ ↦
          exists_congr fun η ↦ and_congr_right fun hη ↦ and_congr_right fun _ ↦
            ⟨fun ⟨_, _, he, ha⟩ ↦ ha.trans he,
             fun ha ↦ ⟨_, hXbm r (TransitiveModel.trans hκ hr) η (TransitiveModel.trans hκ hη),
               rfl, ha⟩⟩))
  have hfull_mem : ∀ r ∈ aleph1In M.carrier,
      check ∅ (laverSubtree (finSeqs ZFSet.omega.{u}) (apply m r)) ∈
        laverNiceB M.carrier P.P P.le := fun r _ ↦
    nice_check ho (laverSubtree_mem hS (TransitiveModel.trans hS (hm.stem_at r)))
      (laverSubtree_subset _ _)
  have hR_tot : ∀ e ∈ entries M.carrier true, ∃ a ∈ laverNiceB M.carrier P.P P.le, R e a := by
    intro e he
    obtain ⟨r, hr, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
    by_cases h1 : useOld ξ
    · exact ⟨oldMap (ZFSet.pair r ξ), hOld_mem _ he, r, hr, ξ, hξ, rfl, .inl ⟨h1, rfl⟩⟩
    · by_cases h2 : ∃ η ∈ aleph1In M.carrier,
          ZFSet.pair (ZFSet.pair (zfNat (n + 1)) η) ξ ∈ P_tag.enc
      · obtain ⟨η, hη, hp⟩ := h2
        exact ⟨apply X_base (ZFSet.pair r η),
          apply_mem_codomain hXb.indexes.1 ((mem_entries (wide := true)).mpr ⟨hr, hη⟩),
          r, hr, ξ, hξ, rfl, .inr (.inl ⟨h1, η, hη, hp, rfl⟩)⟩
      · exact ⟨_, hfull_mem r hr, r, hr, ξ, hξ, rfl, .inr (.inr ⟨h1, h2, rfl⟩)⟩
  let X := ZFSet.pairSep R (entries M.carrier true) (laverNiceB M.carrier P.P P.le)
  have hXm : X ∈ M.carrier := pairSep_mem hR_def hE hB
  have hXf : ZFSet.IsFunc (entries M.carrier true) (laverNiceB M.carrier P.P P.le) X := by
    refine ⟨Filling.pairSep_subset, fun e he ↦ ?_⟩
    obtain ⟨a, haB, hR⟩ := hR_tot e he
    refine ⟨a, Filling.pair_mem_pairSep.mpr ⟨he, haB, hR⟩, fun a' ha' ↦ ?_⟩
    obtain ⟨r, hr, ξ, hξ, rfl, h1⟩ := hR
    obtain ⟨r', hr', ξ', hξ', heq, h2⟩ := (Filling.pair_mem_pairSep.mp ha').2.2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    rcases h1 with ⟨ho1, rfl⟩ | ⟨hno1, η₁, hη₁, hp₁, rfl⟩ | ⟨hno1, hns1, rfl⟩ <;>
    rcases h2 with ⟨ho2, rfl⟩ | ⟨hno2, η₂, hη₂, hp₂, rfl⟩ | ⟨hno2, hns2, rfl⟩
    · rfl
    · exact (hno2 ho1).elim
    · exact (hno2 ho1).elim
    · exact (hno1 ho2).elim
    · rw [(P_tag.sliceTag_inj hη₁ hη₂
        (((htag_iff hη₁).mp hp₁).symm.trans ((htag_iff hη₂).mp hp₂))).2]
    · exact (hns2 ⟨η₁, hη₁, hp₁⟩).elim
    · exact (hno1 ho2).elim
    · exact (hns1 ⟨η₂, hη₂, hp₂⟩).elim
    · rfl
  have hX_old : ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, useOld ξ →
      apply X (ZFSet.pair r ξ) = oldMap (ZFSet.pair r ξ) := fun r hr ξ hξ ho' ↦ by
    have he := (mem_entries (wide := true)).mpr ⟨hr, hξ⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hXf)
      (Filling.pair_mem_pairSep.mpr ⟨he, hOld_mem _ he, r, hr, ξ, hξ, rfl, .inl ⟨ho', rfl⟩⟩)
  have hX_sl : ∀ r ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
      apply X (ZFSet.pair r (P_tag.sliceTag (n + 1) η)) = apply X_base (ZFSet.pair r η) :=
    fun r hr η hη ↦ by
      have he := (mem_entries (wide := true)).mpr ⟨hr, P_tag.sliceTag_mem (n + 1) hη⟩
      exact apply_eq_of_mem (isFunction_of_isFunc hXf)
        (Filling.pair_mem_pairSep.mpr ⟨he,
          apply_mem_codomain hXb.indexes.1 ((mem_entries (wide := true)).mpr ⟨hr, hη⟩),
          r, hr, _, P_tag.sliceTag_mem (n + 1) hη, rfl,
          .inr (.inl ⟨hdisj η hη, η, hη, (htag_iff hη).mpr rfl, rfl⟩)⟩)
  have hX_top : ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
      ¬ useOld ξ → (¬ ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag (n + 1) η) →
      apply X (ZFSet.pair r ξ) =
        check ∅ (laverSubtree (finSeqs ZFSet.omega.{u}) (apply m r)) :=
    fun r hr ξ hξ hno hns ↦ by
      have he := (mem_entries (wide := true)).mpr ⟨hr, hξ⟩
      exact apply_eq_of_mem (isFunction_of_isFunc hXf)
        (Filling.pair_mem_pairSep.mpr ⟨he, hfull_mem r hr, r, hr, ξ, hξ, rfl,
          .inr (.inr ⟨hno, fun ⟨η, hη, hp⟩ ↦ hns ⟨η, hη, (htag_iff hη).mp hp⟩, rfl⟩)⟩)
  have hgood : ∀ r ∈ letters M.carrier true, ∀ ξ ∈ aleph1In M.carrier,
      Good M.carrier P.P P.le U (apply m r) (apply X (ZFSet.pair r ξ)) := fun r hr ξ hξ ↦ by
    have hre : r ∈ aleph1In M.carrier := hr
    by_cases h1 : useOld ξ
    · rw [hX_old r hre ξ hξ h1]; exact hOld_good r hre ξ hξ h1
    · by_cases h2 : ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag (n + 1) η
      · obtain ⟨η, hη, rfl⟩ := h2
        rw [hX_sl r hre η hη]; exact hXb.indexes.2.1 r hr η hη
      · rw [hX_top r hre ξ hξ h1 h2]
        have hs := hm.stem_at r
        have hlm := laverSubtree_mem hS (TransitiveModel.trans hS hs)
        refine (good_iff ho H hs (check_name ho hlm)).mpr fun G hG ↦ ?_
        rw [val_check (show (∅ : ZFSet.{u}) ∈ G from ho ▸ hG.one_mem)]
        obtain ⟨hl, ht⟩ := (H.system hG).stem_full.cone (H.system hG).poset.one_mem_P hs
          (ZFSet.empty_subset _)
        exact ⟨hl.mem_left, ht⟩
  have hsurj : ∀ r ∈ letters M.carrier true, ∀ a ∈ laverNiceB M.carrier P.P P.le,
      Good M.carrier P.P P.le U (apply m r) a →
      ∃ ξ ∈ aleph1In M.carrier, apply X (ZFSet.pair r ξ) = a := fun r hr a ha hg ↦ by
    obtain ⟨η, hη, heq⟩ := hXb.indexes.2.2 r hr a ha hg
    exact ⟨P_tag.sliceTag (n + 1) η, P_tag.sliceTag_mem (n + 1) hη,
      by rw [hX_sl r hr η hη, heq]⟩
  exact ⟨X, ⟨ho, hm, H, hXm, hXf, hgood, hsurj⟩,
    fun e he ↦ pair_apply_mem (isFunction_of_isFunc hXf) ((dom_eq_of_isFunc hXf).symm ▸ he),
    hX_old, hX_sl, hX_top⟩

/-- Level `1`: `X_base` on slice `1`, full cones elsewhere (including `baseTag`). -/
theorem build_fan_table_base {M : CTM.{u}} (P_tag : TagPartition M)
    {P : ForcingPoset M.carrier} {m U : ZFSet.{u}}
    (ho : P.one = ∅) (hm : Numbering M.carrier m) (H : FanName P U)
    (hCH : CHIn M.carrier) (hccc : HasCCC M.carrier P)
    (hs : HasInjectionIn M.carrier P.P (aleph1In M.carrier)) :
    Nonempty (FanTableLevel P_tag P m U 1) := by
  obtain ⟨X_base, hXb⟩ := exists_table ho hm H hCH hccc hs true
  have hS := finSeqs_mem_of_mem (omega_mem (M := M.carrier))
  have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  let defOld : ZFSet.{u} → ZFSet.{u} := fun _ ↦
    check ∅ (laverSubtree (finSeqs ZFSet.omega.{u}) ∅)
  obtain ⟨X, hT, hdom, -, _, hX_top⟩ :=
    splice_fan_core P_tag ho hm H hXb 0 (fun _ ↦ False) (by zfdef) defOld
      (fun _ _ ↦ nice_check ho (laverSubtree_mem hS h0m) (laverSubtree_subset _ _))
      (fun _ _ _ _ hf ↦ hf.elim)
      (by
        have _ : defOld ∅ ∈ M.carrier := check_mem h0m (laverSubtree_mem hS h0m)
        zfdef)
      (fun _ _ hf ↦ hf)
  have hbase : ∀ r ∈ aleph1In M.carrier, ∀ G, IsGeneric P G →
      val G (apply X (ZFSet.pair r P_tag.baseTag)) =
        laverSubtree (finSeqs ZFSet.omega.{u}) (apply m r) := fun r hr G hG ↦ by
    have hns : ¬ ∃ η ∈ aleph1In M.carrier, P_tag.baseTag = P_tag.sliceTag 1 η :=
      fun ⟨η, hη, he⟩ ↦ by
        have := (P_tag.sliceTag_inj (omega_subset_aleph1In ZFSet.omega_zero) hη he).1; omega
    rw [hX_top r hr P_tag.baseTag P_tag.baseTag_mem id hns, val_check (ho ▸ hG.one_mem)]
  have hout : ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
      ¬ P_tag.InSliceUpTo 1 ξ → ∀ G, IsGeneric P G →
      val G (apply X (ZFSet.pair r ξ)) =
        laverSubtree (finSeqs ZFSet.omega.{u}) (apply m r) := fun r hr ξ hξ hnot G hG ↦ by
    have hns : ¬ ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag 1 η :=
      fun ⟨η, hη, he⟩ ↦ hnot ⟨1, le_rfl, η, hη, he⟩
    rw [hX_top r hr ξ hξ id hns, val_check (ho ▸ hG.one_mem)]
  exact ⟨⟨X, hT, hdom, hbase, hout⟩⟩

set_option linter.longDeclaration false in
/-- Extend a `FanTableLevel` from level `n` (`n ≥ 1`) to level `n + 1` along
any complete embedding `i : CompleteEmbedding Q P` fixing `∅` when the
ultrafilter family names satisfy `hext`. -/
theorem build_fan_table_step {M : CTM.{u}} (P_tag : TagPartition M)
    {Q P : ForcingPoset M.carrier} (i : CompleteEmbedding Q P)
    (hQ0 : Q.one = ∅) (hP0 : P.one = ∅)
    {m U₀ U₁ : ZFSet.{u}} {n : ℕ}
    (L : FanTableLevel P_tag Q m U₀ n)
    (hm : Numbering M.carrier m) (H₁ : FanName P U₁)
    (hext : ∀ G, ∀ hG : IsGeneric P G, ∀ t ∈ finSeqs ZFSet.omega.{u},
      (L.tbl.fan.system (i.preimage_isGeneric hG)).fan t ⊆ (H₁.system hG).fan t)
    (hCH : CHIn M.carrier) (hccc : HasCCC M.carrier P)
    (hs : HasInjectionIn M.carrier P.P (aleph1In M.carrier)) :
    ∃ L' : FanTableLevel P_tag P m U₁ (n + 1),
      ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, P_tag.InSliceUpTo n ξ →
        ∀ G, IsGeneric P G →
          val G (apply L'.X (ZFSet.pair r ξ)) =
            val (i.preimage G) (apply L.X (ZFSet.pair r ξ)) := by
  obtain ⟨X_base, hXb⟩ := exists_table hP0 hm H₁ hCH hccc hs true
  have hS := finSeqs_mem_of_mem (omega_mem (M := M.carrier))
  have hBQ := laverNiceB_mem (M := M.carrier) Q.P_mem Q.le_mem
  have hnot_old : ∀ η ∈ aleph1In M.carrier, ¬ P_tag.InSliceUpTo n (P_tag.sliceTag (n + 1) η) :=
    fun η hη ⟨k, hk, ζ, hζ, he⟩ ↦ by
      have := (P_tag.sliceTag_inj hη hζ he).1; omega
  let oldMap (e : ZFSet.{u}) : ZFSet.{u} :=
    have := Classical.propDecidable (e ∈ entries M.carrier true)
    if e ∈ entries M.carrier true then i.mapName (apply L.X e)
    else check ∅ (laverSubtree (finSeqs ZFSet.omega.{u}) ∅)
  have hOld_mem : ∀ e ∈ entries M.carrier true, oldMap e ∈ laverNiceB M.carrier P.P P.le :=
    fun e he ↦ by
      dsimp only [oldMap]; rw [ite_eq_left he]
      exact mapName_mem_laverNiceB i hQ0 hP0 (apply_mem_codomain L.tbl.indexes.1 he)
  have hOld_good : ∀ r ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
      P_tag.InSliceUpTo n ξ →
      Good M.carrier P.P P.le U₁ (apply m r) (oldMap (ZFSet.pair r ξ)) := by
    intro r hr ξ hξ _
    have he := (mem_entries (wide := true)).mpr ⟨hr, hξ⟩
    dsimp only [oldMap]; rw [ite_eq_left he]
    have haQ := apply_mem_codomain L.tbl.indexes.1 he
    have haQN := nice_name hQ0 haQ
    have haPN := nice_name hP0 (mapName_mem_laverNiceB i hQ0 hP0 haQ)
    refine (good_iff hP0 H₁ (hm.stem_at r) haPN).mpr fun G hG ↦ ?_
    rw [i.val_mapName haQN.isName]
    have hG₀ := i.preimage_isGeneric hG
    obtain ⟨hpos₀, hs₀⟩ := (good_iff hQ0 L.tbl.fan (hm.stem_at r) haQN).mp
      (L.tbl.indexes.2.1 r hr ξ hξ) (i.preimage G) hG₀
    have hL₀ := ((L.tbl.fan.system hG₀).mem_poset.mp hpos₀).1
    have hmem₁ : val (i.preimage G) (apply L.X (ZFSet.pair r ξ)) ∈ (M.extend P hG).carrier :=
      i.genericExtension_subset G (haQN.value hG₀)
    have hstem₁ : (H₁.system hG).Stem (val (i.preimage G) (apply L.X (ZFSet.pair r ξ)))
        (apply m r) :=
      ⟨hs₀.1, hs₀.2.1, fun t ht hst ↦ hext G hG t (hL₀.2.1 ht) (hs₀.2.2 t ht hst)⟩
    exact ⟨(H₁.system hG).mem_poset.mpr ⟨⟨hmem₁, hL₀.2.1, hL₀.2.2⟩, apply m r, hstem₁⟩, hstem₁⟩
  have hOld_def2 : Definable2 M.carrier fun y e ↦ y = oldMap e := by
    have _ := L.tbl.mem; have _ := entries_mem (V := M.carrier) true
    have hdm := def_mapName_on_laverNiceB i hQ0 hP0
    have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
    have _ : check ∅ (laverSubtree (finSeqs ZFSet.omega.{u}) ∅) ∈ M.carrier :=
      check_mem h0m (laverSubtree_mem hS h0m)
    have h : Definable2 M.carrier fun y e ↦
        (e ∈ entries M.carrier true ∧ ∃ a ∈ laverNiceB M.carrier Q.P Q.le,
          ZFSet.pair e a ∈ L.X ∧ (a ∈ laverNiceB M.carrier Q.P Q.le ∧ y = i.mapName a)) ∨
        (e ∉ entries M.carrier true ∧
          y = check ∅ (laverSubtree (finSeqs ZFSet.omega.{u}) ∅)) := by
      zfdef [hdm]
    exact h.of_iff fun ρ _ ↦ by
      dsimp only [oldMap]; by_cases he : ρ 1 ∈ entries M.carrier true
      · simp only [he, ite_eq_left, not_true_eq_false, false_and, or_false, true_and]
        exact ⟨fun ⟨a, _, hpa, _, hy⟩ ↦
            hy.trans (congrArg i.mapName
              (apply_eq_of_mem (isFunction_of_isFunc L.tbl.indexes.1) hpa).symm),
          fun hy ↦ ⟨apply L.X (ρ 1), apply_mem_codomain L.tbl.indexes.1 he, L.X_dom _ he,
            apply_mem_codomain L.tbl.indexes.1 he, hy⟩⟩
      · simp [he]
  obtain ⟨X, hT, hdom, hX_old, _, hX_top⟩ :=
    splice_fan_core P_tag hP0 hm H₁ hXb n (P_tag.InSliceUpTo n) (P_tag.def_inSliceUpTo n)
      oldMap hOld_mem hOld_good hOld_def2 hnot_old
  refine ⟨⟨X, hT, hdom,
    fun r hr G hG ↦ by
      have he := (mem_entries (wide := true)).mpr ⟨hr, P_tag.baseTag_mem⟩
      rw [hX_old r hr P_tag.baseTag P_tag.baseTag_mem (P_tag.baseTag_inSlice n)]
      dsimp only [oldMap]; rw [ite_eq_left he]
      rw [i.val_mapName (nice_name hQ0 (apply_mem_codomain L.tbl.indexes.1 he)).isName]
      exact L.X_base r hr (i.preimage G) (i.preimage_isGeneric hG),
    fun r hr ξ hξ hnot G hG ↦ by
      have hno : ¬ P_tag.InSliceUpTo n ξ := fun h ↦ hnot (h.mono P_tag (Nat.le_succ n))
      have hns : ¬ ∃ η ∈ aleph1In M.carrier, ξ = P_tag.sliceTag (n + 1) η :=
        fun ⟨η, hη, he⟩ ↦ hnot ⟨n + 1, le_rfl, η, hη, he⟩
      rw [hX_top r hr ξ hξ hno hns, val_check (hP0 ▸ hG.one_mem)]⟩,
    fun r hr ξ hξ ho' G _ ↦ by
      have he := (mem_entries (wide := true)).mpr ⟨hr, hξ⟩
      rw [hX_old r hr ξ hξ ho']
      dsimp only [oldMap]; rw [ite_eq_left he]
      exact i.val_mapName (nice_name hQ0 (apply_mem_codomain L.tbl.indexes.1 he)).isName⟩

end TopologyByExample.Forcing.CaptureWideModels
