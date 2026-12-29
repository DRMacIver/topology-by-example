/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Normal
public import TopologyByExample.Forcing.TowerAutomorphisms.Coding
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.FSRandom.Spec
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.OpenColouring.Statement
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A coding for tower forcings at some stages

Under the continuum hypothesis there is a coding of stems and finite sets of promises whose levels
lie in a given cofinal set `T` of stages. If `ζ` is the last stage in `T` before the stage `γ` in
`T`, then every countable name of a set of natural numbers for the stage `γ` occurs in a promise of
level `ζ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel Tower

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T : ZFSet.{u}}

/-- Every countable name for a set of natural numbers of a stage in `D.T` occurs in a promise whose
level is the last stage of `D.T` before it. -/
@[expose] def Code.Full (D : Code.{u}) (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∀ γ ∈ D.T, ∀ ζ, D.Prev γ ζ → ∀ ν ∈ cntSubsetsIn N (ZFSet.prod ZFSet.omega (fsDomain N γ)),
    {ZFSet.pair ζ ν} ∈ D.X

/-- The members of `ν` are pairs of a number and a condition with domain in each stage of `T` after
`ζ`. -/
@[expose] def At (N : Set ZFSet.{u}) [TransitiveModel N] (T ζ ν : ZFSet.{u}) : Prop :=
  ∀ γ ∈ T, ζ ∈ γ → ∀ y ∈ ν, ∃ i ∈ ZFSet.omega.{u}, ∃ t ∈ fsDomain N (aleph2In N),
    y = ZFSet.pair i t ∧ ∀ z ∈ t, ∃ β ∈ γ, ∃ a ∈ aleph1In N, z = ZFSet.pair β a

/-- The promises. -/
@[expose] noncomputable def promises (N : Set ZFSet.{u}) [TransitiveModel N] (T : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ ζ ∈ T, ∃ ν ∈ names N, x = ZFSet.pair ζ ν ∧ At N T ζ ν)
    (ZFSet.prod T (names N))

/-- The pair `y` is a condition of the stage `β`. -/
private def Pre (N : Set ZFSet.{u}) [TransitiveModel N] (T β y : ZFSet.{u}) : Prop :=
  ∃ s ∈ stems N, ∃ L ∈ finSubsetsIn N (promises N T), y = ZFSet.pair s L ∧
    ∀ x ∈ L, ∃ ζ ∈ β, ∃ ν ∈ names N, x = ZFSet.pair ζ ν

private theorem definable_at (hT : T ∈ N) : Definable2 N (At N T) := by
  have h1 := aleph1In_mem (M := N)
  have hD := fsDomain_mem (aleph2In_mem (M := N))
  unfold At
  zfdef

theorem promises_mem (hT : T ∈ N) : promises N T ∈ N := by
  have hn := names_mem (N := N)
  have hA := definable_at hT
  exact sep_mem_of_definable (by zfdef [hA]) (prod_mem hT hn)

theorem pair_mem_promises {ζ ν : ZFSet.{u}} : ZFSet.pair ζ ν ∈ promises N T ↔
    ζ ∈ T ∧ ν ∈ names N ∧ At N T ζ ν := by
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2, h3⟩ ↦
    ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, ζ, h1, ν, h2, rfl, h3⟩⟩
  rintro ⟨-, ζ', h1, ν', h2, he, h3⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨h1, h2, h3⟩

theorem mem_promises {x : ZFSet.{u}} (hx : x ∈ promises N T) :
    ∃ ζ ∈ T, ∃ ν ∈ names N, x = ZFSet.pair ζ ν ∧ At N T ζ ν :=
  (ZFSet.mem_sep.mp hx).2

/-- The conditions named in a promise of level `ζ` belong to each stage of `T` after `ζ`. -/
theorem At.mem {ζ ν i t γ : ZFSet.{u}} (h : At N T ζ ν) (hT : T ⊆ aleph2In N) (hγ : γ ∈ T)
    (hζ : ζ ∈ γ) (hx : ZFSet.pair i t ∈ ν) : i ∈ ZFSet.omega ∧ t ∈ fsDomain N γ := by
  obtain ⟨i', hi, t', ht, he, hs⟩ := h γ hγ hζ _ hx
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have h1 := (mem_fsDomain aleph2In_mem).mp ht
  refine ⟨hi, (mem_fsDomain (trans aleph2In_mem (hT hγ))).mpr ⟨h1.1, fun z hz ↦ ?_, h1.2.2⟩⟩
  obtain ⟨β, hβ, a, ha, rfl⟩ := hs z hz
  exact ZFSet.pair_mem_prod.mpr ⟨hβ, ha⟩

/-- Under the continuum hypothesis each stage has at most `ω₁` conditions. -/
private theorem pre_inj (hCH : CHIn N) (hT : T ∈ N) (hTs : T ⊆ aleph2In N)
    (hcof : ∀ β ∈ aleph2In N, ∃ γ ∈ T, β ∈ γ) {β : ZFSet.{u}} (hβ : β ∈ aleph2In N) :
    HasInjectionIn N
      (ZFSet.sep (Pre N T β) (ZFSet.prod (stems N) (finSubsetsIn N (promises N T))))
      (aleph1In N) := by
  have h1 := aleph1In_mem (M := N)
  have h2 := aleph2In_mem (M := N)
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hc := isCardinalIn_aleph1In (M := N)
  have hω1 : ZFSet.omega.{u} ⊆ aleph1In N := omega_subset_alephNatIn 1
  have hβN := trans h2 hβ
  obtain ⟨δ, hδT, hβδ⟩ := hcof β hβ
  have hδ := hTs hδT
  have hD := fsDomain_mem (M := N) (trans h2 hδ)
  have hP := prod_mem hω hD
  have hPi := oca_ch_cntSubsets_inj hCH hP (hasInjectionIn_prod_of_bounds h1 hc hω1 hω hD
    (hasInjectionIn_of_subset hω hω1) (hasInjectionIn_fsDomain_aleph1 hδ))
  have hC := cntSubsetsIn_mem hP
  have hQ := prod_mem hβN hC
  have hQi := hasInjectionIn_prod_of_bounds h1 hc hω1 hβN hC
    (hasInjectionIn_of_mem_cardSuccIn h1 hβ) hPi
  have hF := finSubsetsIn_mem hQ
  have hωω := prod_mem hω hω
  have hS := finSubsetsIn_mem hωω
  have hSi := hasInjectionIn_finSubsetsIn hωω h1 hc hω1 (hasInjectionIn_prod_of_bounds h1 hc hω1
    hω hω (hasInjectionIn_of_subset hω hω1) (hasInjectionIn_of_subset hω hω1))
  have hYd : Definable1 N (Pre N T β) := by
    have hs := stems_mem (N := N)
    have hX := finSubsetsIn_mem (promises_mem hT)
    have hn := names_mem (N := N)
    unfold Pre
    zfdef
  have hY := sep_mem_of_definable hYd
    (prod_mem stems_mem (finSubsetsIn_mem (promises_mem hT)))
  refine hasInjectionIn_trans hY (prod_mem hS hF) h1 (hasInjectionIn_of_subset hY fun y hy ↦ ?_)
    (hasInjectionIn_prod_of_bounds h1 hc hω1 hS hF hSi
      (hasInjectionIn_finSubsetsIn hQ h1 hc hω1 hQi))
  obtain ⟨s, hs, L, hL, rfl, hl⟩ := (ZFSet.mem_sep.mp hy).2
  have hL := (mem_finSubsetsIn (promises_mem hT)).mp hL
  refine ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hs).1, (mem_finSubsetsIn hQ).mpr
    ⟨hL.1, fun x hx ↦ ?_, hL.2.2⟩⟩
  obtain ⟨ζ, hζ, ν, hν, rfl⟩ := hl x hx
  obtain ⟨-, -, ha⟩ := pair_mem_promises.mp (hL.2.1 hx)
  have hν' := (mem_cntSubsetsIn (prod_mem hω (fsDomain_mem h2))).mp hν
  refine ZFSet.pair_mem_prod.mpr ⟨hζ, (mem_cntSubsetsIn hP).mpr ⟨hν'.1, fun y hy ↦ ?_, hν'.2.2⟩⟩
  have hζδ := (isOrdinal_aleph2In.mem hδ).isTransitive _ hβδ hζ
  obtain ⟨i, -, t, -, rfl, -⟩ := ha δ hδT hζδ y hy
  exact ZFSet.pair_mem_prod.mpr (ha.mem hTs hδT hζδ hy)

/-- Under the continuum hypothesis there is a coding for a cofinal set `T` of stages, if before each
other nonzero stage there is a last stage in `T`. -/
theorem exists_code_of_nonzero (hCH : CHIn N) (hT : T ∈ N) (hTs : T ⊆ aleph2In N)
    (hcof : ∀ β ∈ aleph2In N, ∃ γ ∈ T, β ∈ γ)
    (hprev : ∀ δ ∈ aleph2In N, δ ∉ T → δ ≠ ∅ →
      ∃ θ ∈ T, θ ∈ δ ∧ ∀ ζ ∈ T, ζ ∈ δ → ζ ∈ θ ∨ ζ = θ) :
    ∃ D : Code.{u}, D.T = T ∧ D.Ok N ∧ D.Full N ∧ D.X = finSubsetsIn N (promises N T) := by
  have h1 := aleph1In_mem (M := N)
  have h2 := aleph2In_mem (M := N)
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hωω := prod_mem hω hω
  have hS := stems_mem (N := N)
  have hP := promises_mem hT
  have hn := names_mem (N := N)
  let X := finSubsetsIn N (promises N T)
  have hX : X ∈ N := finSubsetsIn_mem hP
  let Y := ZFSet.prod (stems N) X
  have hY : Y ∈ N := prod_mem hS hX
  have hPre : Definable2 N (Pre N T) := by
    change Definable2 N fun β y ↦ ∃ s ∈ stems N, ∃ L ∈ X, y = ZFSet.pair s L ∧
      ∀ x ∈ L, ∃ ζ ∈ β, ∃ ν ∈ names N, x = ZFSet.pair ζ ν
    zfdef
  have h0X : (∅ : ZFSet.{u}) ∈ X := (mem_finSubsetsIn hP).mpr
    ⟨empty_mem N, ZFSet.empty_subset _, isFiniteIn_empty⟩
  obtain ⟨s₀, hs₀, hr₀⟩ := exists_graph (N := N) (isStem_zero (f := fun _ _ ↦ False) fun _ _ h ↦ h)
  let P (β e : ZFSet.{u}) : Prop := ZFSet.IsFunc (aleph1In N) Y e ∧
    ZFSet.pair ∅ (ZFSet.pair s₀ ∅) ∈ e ∧
    (∀ a ∈ aleph1In N, ∀ y ∈ Y, ZFSet.pair a y ∈ e → Pre N T β y) ∧
    ∀ y ∈ Y, Pre N T β y → ∃ a ∈ aleph1In N, ZFSet.pair a y ∈ e
  have hs₀N := trans hS hs₀
  have hPd : Definable2 N P := by zfdef [hPre]
  obtain ⟨F, hF, hFf, hFP⟩ := exists_selector_of_definable h2 (funsIn_mem h1 hY) hPd fun β hβ ↦ by
    have hβN := trans h2 hβ
    have hY' : ZFSet.sep (Pre N T β) Y ∈ N := sep_mem_of_definable (by zfdef [hPre]) hY
    obtain ⟨e, he, h3, h4, h5, h6⟩ := exists_enum hY' ZFSet.sep_subset (y₀ := ZFSet.pair s₀ ∅)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs₀, h0X⟩, s₀, hs₀, ∅, h0X, rfl,
        fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩) (pre_inj hCH hT hTs hcof hβ)
    exact ⟨e, (mem_funsIn h1 hY).mpr ⟨he, h3⟩, h3, h4,
      fun a _ y _ h ↦ (ZFSet.mem_sep.mp (h5 a y h)).2,
      fun y hy h ↦ h6 y (ZFSet.mem_sep.mpr ⟨hy, h⟩)⟩
  -- the value of the coding at a stage and a code
  let V (β a s L : ZFSet.{u}) : Prop := ∃ e ∈ N, ZFSet.pair β e ∈ F ∧
    ZFSet.pair a (ZFSet.pair s L) ∈ e
  have hFi := isFunction_of_isFunc hFf
  have hV {β : ZFSet.{u}} (hβ : β ∈ aleph2In N) (a s L) :
      V β a s L ↔ ZFSet.pair a (ZFSet.pair s L) ∈ apply F β := by
    have hm := pair_apply_mem hFi ((dom_eq_of_isFunc hFf).symm ▸ hβ)
    exact ⟨fun ⟨e, _, h, h'⟩ ↦ apply_eq_of_mem hFi h ▸ h', fun h ↦
      ⟨_, apply_mem hF (trans h2 hβ), hm, h⟩⟩
  have hU : ZFSet.sUnion X ∈ N := sUnion_mem hX
  -- a set of triples given by the members of the stems or of the sets of promises
  have htr {Z : ZFSet.{u}} (hZ : Z ∈ N) {C : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
      (hC : Definable3 N C) : ∃ T ∈ N, ∀ β a z, ZFSet.pair β (ZFSet.pair a z) ∈ T ↔
        β ∈ aleph2In N ∧ a ∈ aleph1In N ∧ z ∈ Z ∧ ∃ s ∈ stems N, ∃ L ∈ X, C z s L ∧ V β a s L := by
    have hd : Definable1 N fun x ↦ ∃ β ∈ aleph2In N, ∃ a ∈ aleph1In N, ∃ z ∈ Z,
        x = ZFSet.pair β (ZFSet.pair a z) ∧ ∃ s ∈ stems N, ∃ L ∈ X, C z s L ∧ V β a s L := by
      simp only [V]
      zfdef [hC]
    refine ⟨_, sep_mem_of_definable hd (prod_mem h2 (prod_mem h1 hZ)), fun β a z ↦ ?_⟩
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨h', β', -, a', -, z', -, he, h⟩
      obtain ⟨h3, he⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h4, h5⟩ := ZFSet.pair_inj.mp he
      subst h3 h4 h5
      exact ⟨h'.1, h'.2.1, h'.2.2, h⟩
    · exact fun ⟨hβ, ha, hz, h⟩ ↦ ⟨⟨hβ, ha, hz⟩, β, hβ, a, ha, z, hz, rfl, h⟩
  obtain ⟨S, hSN, hSm⟩ := htr hωω (C := fun z s _ ↦ z ∈ s) (by zfdef)
  obtain ⟨E, hEN, hEm⟩ := htr hU (C := fun z _ L ↦ z ∈ L) (by zfdef)
  let D : Code.{u} := ⟨⟨S, E, X⟩, T⟩
  -- the value determines the stem and the promises
  have hval {β a s L : ZFSet.{u}} (hβ : β ∈ aleph2In N) (ha : a ∈ aleph1In N) (h : V β a s L) :
      D.st β a = rel s ∧ D.pr β a = L := by
    have hv := (hV hβ a s L).mp h
    have hP := (hFP β hβ).1
    have hsL := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hP.1 hv)).2
    have hu {s' L' : ZFSet.{u}} (h' : V β a s' L') : s' = s ∧ L' = L := by
      have := (isFunction_of_isFunc hP).2 _ _ _ ((hV hβ a s' L').mp h') hv
      exact ZFSet.pair_inj.mp this
    constructor
    · refine funext fun i ↦ funext fun j ↦ propext ((hSm _ _ _).trans
        ⟨fun ⟨_, _, _, s', _, L', _, hz, h'⟩ ↦ (hu h').1 ▸ hz, fun hij ↦ ⟨hβ, ha,
          ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega j⟩, s, hsL.1, L, hsL.2,
          hij, h⟩⟩)
    · have hpr (x : ZFSet.{u}) : x ∈ D.pr β a ↔
          x ∈ ZFSet.sUnion X ∧ ZFSet.pair β (ZFSet.pair a x) ∈ E := ZFSet.mem_sep
      refine ZFSet.ext fun x ↦ ((hpr x).trans (and_congr_right fun _ ↦ hEm β a x)).trans
        ⟨fun ⟨_, _, _, _, s', _, L', _, hz, h'⟩ ↦ (hu h').2 ▸ hz, fun hx ↦ ?_⟩
      have hz : x ∈ ZFSet.sUnion X := ZFSet.mem_sUnion.mpr ⟨L, hsL.2, hx⟩
      exact ⟨hz, hβ, ha, hz, s, hsL.1, L, hsL.2, hx, h⟩
  -- every code has a value
  have hex {β a : ZFSet.{u}} (hβ : β ∈ aleph2In N) (ha : a ∈ aleph1In N) :
      ∃ s ∈ stems N, ∃ L ∈ X, V β a s L ∧ low L β = L := by
    obtain ⟨hP, -, h3, -⟩ := hFP β hβ
    obtain ⟨y, hy, -⟩ := hP.2 a ha
    have hyY := (ZFSet.pair_mem_prod.mp (hP.1 hy)).2
    obtain ⟨s, hs, L, hL, rfl, h⟩ := h3 a ha y hyY hy
    refine ⟨s, hs, L, hL, (hV hβ a s L).mpr hy,
      ZFSet.ext fun x ↦ ⟨fun h ↦ low_subset h, fun hx ↦ ?_⟩⟩
    obtain ⟨ζ, hζ, ν, -, rfl⟩ := h x hx
    exact pair_mem_low.mpr ⟨hx, hζ⟩
  have hXm {L : ZFSet.{u}} : L ∈ X ↔ L ∈ N ∧ L ⊆ promises N T ∧ IsFiniteIn N L :=
    mem_finSubsetsIn hP
  have hfin {L : ZFSet.{u}} (hL : L ∈ X) : {x | x ∈ L}.Finite :=
    IsFiniteIn.finite (hXm.mp hL).2.2
  refine ⟨D, rfl, ⟨hSN, hEN, hX, hT, hTs, fun β a x hx ↦ ((hEm β a x).mp hx).2.2.1,
    fun β hβ a ha ↦ ?_, fun β hβ a ha ↦ ?_, fun β hβ k f hf L hL hLβ ↦ ?_, fun β hβ ↦ ?_,
    fun L hL ↦ hfin hL, fun L hL x hx ↦ ?_, fun γ hγ L hL ζ hζ ν hx i t h ↦ ?_, h0X,
    fun L hL L' hL' ↦ ?_, fun L hL γ hγ ↦ ?_, hprev⟩, fun γ hγ ζ hζ ν hν ↦ ?_, rfl⟩
  · obtain ⟨s, hs, L, -, h, -⟩ := hex hβ ha
    rw [(hval hβ ha h).1]
    exact (ZFSet.mem_sep.mp hs).2.isStem
  · obtain ⟨s, -, L, hL, h, hl⟩ := hex hβ ha
    rw [(hval hβ ha h).2]
    exact ⟨hL, hl⟩
  · obtain ⟨s, hs, rfl⟩ := exists_graph (N := N) hf
    obtain ⟨-, -, -, h4⟩ := hFP β hβ
    obtain ⟨a, ha, h⟩ := h4 (ZFSet.pair s L) (ZFSet.pair_mem_prod.mpr ⟨hs, hL⟩)
      ⟨s, hs, L, hL, rfl, fun x hx ↦ by
        obtain ⟨ζ, -, ν, hν, rfl, -⟩ := mem_promises ((hXm.mp hL).2.1 hx)
        exact ⟨ζ, (pair_mem_low.mp (hLβ.symm ▸ hx)).2, ν, hν, rfl⟩⟩
    exact ⟨a, ha, hval hβ ha ((hV hβ a s L).mpr h)⟩
  · have := hval hβ (omega_subset_alephNatIn 1 ZFSet.omega_zero) ((hV hβ _ _ _).mpr (hFP β hβ).2.1)
    rw [this.1, this.2, hr₀]
    exact ⟨fun _ _ h ↦ h, rfl⟩
  · obtain ⟨ζ, hζ, ν, hν, rfl, -⟩ := mem_promises ((hXm.mp hL).2.1 hx)
    have hν := (mem_cntSubsetsIn (prod_mem hω (fsDomain_mem h2))).mp hν
    exact ⟨ζ, hζ, ν, rfl, fun i t h ↦ (ZFSet.pair_mem_prod.mp (hν.2.1 h)).2⟩
  · exact ((pair_mem_promises.mp ((hXm.mp hL).2.1 hx)).2.2.mem hTs hγ hζ h).2
  · obtain ⟨h3, h4, h5⟩ := hXm.mp hL
    obtain ⟨h3', h4', h5'⟩ := hXm.mp hL'
    exact hXm.mpr ⟨union_mem h3 h3', fun x hx ↦ (ZFSet.mem_union.mp hx).elim (@h4 x) (@h4' x),
      isFiniteIn_union h3 h3' h5 h5'⟩
  · obtain ⟨h3, h4, h5⟩ := hXm.mp hL
    have hγN : γ ∈ N := trans (insert_mem h2 h2) hγ
    have he : low L γ = ZFSet.sep (fun x ↦ ∃ ζ ∈ γ, ∃ ν ∈ N, x = ZFSet.pair ζ ν) L := by
      refine ZFSet.ext fun x ↦ ZFSet.mem_sep.trans (Iff.trans ?_ ZFSet.mem_sep.symm)
      refine and_congr_right fun hx ↦ ⟨fun ⟨ζ, hζ, ν, he⟩ ↦ ⟨ζ, hζ, ν, ?_, he⟩,
        fun ⟨ζ, hζ, ν, _, he⟩ ↦ ⟨ζ, hζ, ν, he⟩⟩
      obtain ⟨ζ', -, ν', hν, rfl, -⟩ := mem_promises (h4 hx)
      exact (ZFSet.pair_inj.mp he).2 ▸ trans hn hν
    have hlN : low L γ ∈ N := he ▸ sep_mem_of_definable (by zfdef) h3
    exact hXm.mpr ⟨hlN, fun x hx ↦ h4 (low_subset hx),
      isFiniteIn_of_finite hlN ((hfin hL).subset fun x hx ↦ low_subset hx)⟩
  · have hγ2 := hTs hγ
    have hγN := trans h2 hγ2
    have hζ2 := hTs hζ.1
    have hν := (mem_cntSubsetsIn (prod_mem hω (fsDomain_mem hγN))).mp hν
    have hpr : ZFSet.pair ζ ν ∈ promises N T := by
      refine pair_mem_promises.mpr ⟨hζ.1, (mem_cntSubsetsIn (prod_mem hω (fsDomain_mem h2))).mpr
        ⟨hν.1, fun y hy ↦ ?_, hν.2.2⟩, fun γ' hγ' hζγ' y hy ↦ ?_⟩
      all_goals obtain ⟨i, hi, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hν.2.1 hy)
      all_goals have ht' := fsDomain_mono hγN h2 (isOrdinal_aleph2In.isTransitive _ hγ2) ht
      · exact ZFSet.pair_mem_prod.mpr ⟨hi, ht'⟩
      · refine ⟨i, hi, t, ht', rfl, fun z hz ↦ ?_⟩
        obtain ⟨β, hβ, a, ha, rfl⟩ := ZFSet.mem_prod.mp (((mem_fsDomain hγN).mp ht).2.1 hz)
        refine ⟨β, ?_, a, ha, rfl⟩
        have ho := isOrdinal_aleph2In (M := N)
        rcases (ho.mem hγ2).mem_trichotomous (ho.mem (hTs hγ')) with h | rfl | h
        · exact (ho.mem (hTs hγ')).isTransitive _ h hβ
        · exact hβ
        · rcases hζ.2.2 γ' hγ' h with h | rfl
          exacts [(ZFSet.mem_asymm h hζγ').elim, (ZFSet.mem_irrefl _ hζγ').elim]
    have hsN := singleton_mem (pair_mem (trans h2 hζ2) hν.1)
    refine hXm.mpr ⟨hsN, fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hpr, isFiniteIn_of_finite hsN
      ((Set.finite_singleton (ZFSet.pair ζ ν)).subset fun x hx ↦ ZFSet.mem_singleton.mp hx)⟩

/-- Under the continuum hypothesis there is a coding for a cofinal set `T` of stages, if before each
other stage there is a last stage in `T`. -/
theorem exists_code (hCH : CHIn N) (hT : T ∈ N) (hTs : T ⊆ aleph2In N)
    (hcof : ∀ β ∈ aleph2In N, ∃ γ ∈ T, β ∈ γ)
    (hprev : ∀ δ ∈ aleph2In N, δ ∉ T → ∃ θ ∈ T, θ ∈ δ ∧ ∀ ζ ∈ T, ζ ∈ δ → ζ ∈ θ ∨ ζ = θ) :
    ∃ D : Code.{u}, D.T = T ∧ D.Ok N ∧ D.Full N := by
  obtain ⟨D, he, ok, hf, -⟩ := exists_code_of_nonzero hCH hT hTs hcof
    fun δ hδ ht _ ↦ hprev δ hδ ht
  exact ⟨D, he, ok, hf⟩

end TopologyByExample.Forcing.MixedTower
