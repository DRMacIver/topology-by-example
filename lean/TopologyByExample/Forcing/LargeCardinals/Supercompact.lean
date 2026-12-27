/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
public import TopologyByExample.Forcing.Cardinals.Powerset
public import TopologyByExample.Forcing.Submodels.HTheta

/-!
# Supercompact cardinals in a model

The set `P_κ(λ)` of small subsets of an ordinal, normal fine `κ`-complete ultrafilters on it, and
supercompact cardinals, all relative to a transitive model. A supercompact cardinal is strongly
inaccessible.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set `P_κ(λ)^M = { x ∈ 𝒫^M(λ) | ∃ γ ∈ κ, HasInjectionIn M x γ }` inside `M`. -/
def pKappaLambdaIn (M : Set ZFSet.{u}) [TransitiveModel M] (κ lam : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x => ∃ γ ∈ κ, HasInjectionIn M x γ) (TransitiveModel.powersetIn M lam)

theorem pKappaLambdaIn_mem {κ lam : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M) :
    pKappaLambdaIn M κ lam ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP : Definable1 M (fun x => ∃ γ ∈ κ, ∃ f ∈ M, IsInjection x γ f) :=
    DefinablePred.bex_const hTrans hκM
      (DefinablePred.ex (Delta0Pred.isInjection hTrans hNe 2 1 0).toDefinable)
  exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.powersetIn_mem hlamM)

theorem mem_pKappaLambdaIn {κ lam x : ZFSet.{u}} (hlamM : lam ∈ M) :
    x ∈ pKappaLambdaIn M κ lam ↔ x ∈ M ∧ x ⊆ lam ∧ ∃ γ ∈ κ, HasInjectionIn M x γ := by
  unfold pKappaLambdaIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hlamM, and_assoc]

theorem empty_mem_pKappaLambdaIn {κ lam : ZFSet.{u}} (hlamM : lam ∈ M)
    (h0κ : (∅ : ZFSet.{u}) ∈ κ) :
    (∅ : ZFSet.{u}) ∈ pKappaLambdaIn M κ lam :=
  (mem_pKappaLambdaIn hlamM).mpr ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _,
    ∅, h0κ, hasInjectionIn_refl (TransitiveModel.empty_mem M)⟩

theorem singleton_mem_pKappaLambdaIn {κ lam α : ZFSet.{u}}
    (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M) (hα : α ∈ lam) :
    ({α} : ZFSet.{u}) ∈ pKappaLambdaIn M κ lam := by
  have hαM := TransitiveModel.trans hlamM hα
  refine (mem_pKappaLambdaIn hlamM).mpr ⟨TransitiveModel.singleton_mem hαM,
    fun z hz => (ZFSet.mem_singleton.mp hz) ▸ hα, ZFSet.omega, hWκ, ?_⟩
  have hpair : ({α, α} : ZFSet.{u}) = {α} := by ext z; simp only [ZFSet.pair_eq_singleton,
      ZFSet.mem_singleton]
  rw [← hpair]
  exact isCountableIn_upair hαM hαM

/-- `U` is a normal, fine, `κ`-complete ultrafilter on `P_κ(λ)^M` inside `M`. -/
structure IsNormalFineKappaCompleteUltrafilterIn (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ lam U : ZFSet.{u}) : Prop where
  /-- `U ∈ M`. -/
  mem : U ∈ M
  /-- `U ⊆ 𝒫^M(P_κ(λ)^M)`. -/
  subset_powerset : U ⊆ TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam)
  /-- `∅ ∉ U`. -/
  empty_notMem : (∅ : ZFSet.{u}) ∉ U
  /-- `P_κ(λ)^M ∈ U`. -/
  top_mem : pKappaLambdaIn M κ lam ∈ U
  /-- Upward closure in `𝒫^M(P_κ(λ)^M)`. -/
  upward : ∀ A ∈ U, ∀ B ∈ TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam), A ⊆ B → B ∈ U
  /-- Closure under binary intersection. -/
  inter_mem : ∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U
  /-- Ultrafilter property in `𝒫^M(P_κ(λ)^M)`. -/
  ultra : ∀ A ∈ TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam),
    A ∈ U ∨ pKappaLambdaIn M κ lam \ A ∈ U
  /-- Fineness: for every `α ∈ λ`, `{ x ∈ P_κ(λ)^M | α ∈ x } ∈ U`. -/
  fine : ∀ α ∈ lam, ZFSet.sep (fun x => α ∈ x) (pKappaLambdaIn M κ lam) ∈ U
  /-- `κ`-completeness: for every `γ ∈ κ` and `g : γ → U` in `M`,
  `{ x ∈ P_κ(λ)^M | ∀ ξ ∈ γ, x ∈ apply g ξ } ∈ U`. -/
  kappa_complete : ∀ γ ∈ κ, ∀ g ∈ M, ZFSet.IsFunc γ U g →
    ZFSet.sep (fun x => ∀ ξ ∈ γ, x ∈ apply g ξ) (pKappaLambdaIn M κ lam) ∈ U
  /-- Normality (Fodor's property): every regressive `g : A → λ` (`A ∈ U`) in `M` is constant on
  some set in `U`. -/
  normal : ∀ A ∈ U, ∀ g ∈ M, ZFSet.IsFunc A lam g → (∀ x ∈ A, apply g x ∈ x) →
    ∃ α ∈ lam, ZFSet.sep (fun x => apply g x = α) A ∈ U

namespace IsNormalFineKappaCompleteUltrafilterIn

variable {κ lam U : ZFSet.{u}}

theorem mem_subset_pKappaLambda (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) {A : ZFSet.{u}} (hA : A ∈ U) :
    A ∈ M ∧ A ⊆ pKappaLambdaIn M κ lam :=
  (TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mp (hU.subset_powerset hA)

theorem nonempty_of_mem (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {A : ZFSet.{u}} (hA : A ∈ U) : ∃ x, x ∈ A := by
  rcases ZFSet.eq_empty_or_nonempty A with rfl | hne
  · exact (hU.empty_notMem hA).elim
  · exact hne

theorem sdiff_notMem_of_mem (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {A : ZFSet.{u}} (hA : A ∈ U) : pKappaLambdaIn M κ lam \ A ∉ U := by
  intro hC
  have hinter : A ∩ (pKappaLambdaIn M κ lam \ A) ∈ U := hU.inter_mem A hA _ hC
  have hempty : A ∩ (pKappaLambdaIn M κ lam \ A) = ∅ := by
    ext x; simp only [ZFSet.mem_inter, ZFSet.mem_sdiff, ZFSet.notMem_empty, iff_false]
    tauto
  exact hU.empty_notMem (hempty ▸ hinter)

theorem sdiff_mem_iff (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) {A : ZFSet.{u}}
    (hAM : A ∈ M) (hAsub : A ⊆ pKappaLambdaIn M κ lam) :
    pKappaLambdaIn M κ lam \ A ∈ U ↔ A ∉ U := by
  refine ⟨fun hC hA => hU.sdiff_notMem_of_mem hA hC, fun hnot => ?_⟩
  rcases hU.ultra A ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mpr
      ⟨hAM, hAsub⟩) with hA | hC
  · exact (hnot hA).elim
  · exact hC

theorem mem_of_superset (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) {A B : ZFSet.{u}}
    (hA : A ∈ U) (hBM : B ∈ M) (hBsub : B ⊆ pKappaLambdaIn M κ lam) (hAB : A ⊆ B) : B ∈ U :=
  hU.upward A hA B ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mpr
    ⟨hBM, hBsub⟩) hAB

/-- Partition / union form of `κ`-completeness: if `γ ∈ κ` and `g : γ → 𝒫^M(P_κ(λ)^M)` in `M`
covers a set in `U`, then `apply g ξ ∈ U` for some `ξ ∈ γ`. -/
theorem exists_mem_of_sUnion_mem (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {γ g : ZFSet.{u}} (hγκ : γ ∈ κ) (hgM : g ∈ M)
    (hgFunc : ZFSet.IsFunc γ (TransitiveModel.powersetIn M (pKappaLambdaIn M κ lam)) g)
    (hcov : ZFSet.sep (fun x => ∃ ξ ∈ γ, x ∈ apply g ξ) (pKappaLambdaIn M κ lam) ∈ U) :
    ∃ ξ ∈ γ, apply g ξ ∈ U := by
  by_contra hnone
  push Not at hnone
  have hPM : pKappaLambdaIn M κ lam ∈ M := pKappaLambdaIn_mem hκM hlamM
  have hγM : γ ∈ M := TransitiveModel.trans hκM hγκ
  -- Build the complement function `c : γ → U` sending `ξ ↦ P \ apply g ξ`.
  let P := pKappaLambdaIn M κ lam
  let c := ZFSet.sep (fun p => ∃ ξ ∈ γ, ∃ B ∈ U,
      p = ZFSet.pair ξ B ∧ ∀ x ∈ P, x ∈ B ↔ x ∉ apply g ξ) (ZFSet.prod γ U)
  have hcM : c ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=γ, 2=U, 3=P, 4=g`
        ∃ ξ ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair ξ B ∧
          ∀ x ∈ ρ 3, (x ∈ B ↔ ∀ A ∈ ran (ρ 4), ZFSet.pair ξ A ∈ ρ 4 → x ∉ A)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.ball 5
            ((PureDelta0.mem 0 1).iff
              (PureDelta0.ball_ran 7
                ((PureDelta0.pair_mem 3 0 8).imp (PureDelta0.mem 1 0).not))))))
    have hD1 := hRaw.toDefinable1 (M := M) [γ, U, P, g] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hγM
      · exact hU.mem
      · exact hPM
      · exact hgM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hγM hU.mem)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun ξ => and_congr_right fun hξ =>
      exists_congr fun B => and_congr_right fun _ =>
      and_congr_right fun _ => forall_congr' fun x => imp_congr_right fun _ =>
      iff_congr Iff.rfl ?_
    have hfn := isFunction_of_isFunc hgFunc
    have hdom := dom_eq_of_isFunc hgFunc
    constructor
    · intro h hx
      exact h (apply g ξ) (mem_ran.mpr ⟨ξ, pair_apply_mem hfn (hdom.symm ▸ hξ)⟩)
        (pair_apply_mem hfn (hdom.symm ▸ hξ)) hx
    · intro h A _ hξA hxA
      exact h ((apply_eq_of_mem hfn hξA) ▸ hxA)
  have hcFunc : ZFSet.IsFunc γ U c := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    have hA := (TransitiveModel.mem_powersetIn hPM).mp (apply_mem_codomain hgFunc hξ)
    have hCU : P \ apply g ξ ∈ U := (hU.sdiff_mem_iff hκM hlamM hA.1 hA.2).mpr (hnone ξ hξ)
    refine ⟨P \ apply g ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hCU⟩,
      ξ, hξ, P \ apply g ξ, hCU, rfl, fun x hxP => by simp only [ZFSet.mem_sdiff, hxP, true_and]⟩,
      fun B' hB' => ?_⟩
    obtain ⟨_, ξ', _, B'', hB''U, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hBsub := (hU.mem_subset_pKappaLambda hκM hlamM hB''U).2
    ext x
    rw [ZFSet.mem_sdiff]
    exact ⟨fun hx => ⟨hBsub hx, (hiff x (hBsub hx)).mp hx⟩,
      fun ⟨hxP, hnot⟩ => (hiff x hxP).mpr hnot⟩
  have hInterU := hU.kappa_complete γ hγκ c hcM hcFunc
  have hBothU := hU.inter_mem _ hcov _ hInterU
  obtain ⟨x, hx⟩ := hU.nonempty_of_mem hBothU
  obtain ⟨hx1, hx2⟩ := ZFSet.mem_inter.mp hx
  obtain ⟨hxP, ξ, hξ, hxA⟩ := ZFSet.mem_sep.mp hx1
  have hxC : x ∈ apply c ξ := (ZFSet.mem_sep.mp hx2).2 ξ hξ
  have hpC : ZFSet.pair ξ (apply c ξ) ∈ c :=
    pair_apply_mem (isFunction_of_isFunc hcFunc) ((dom_eq_of_isFunc hcFunc).symm ▸ hξ)
  obtain ⟨_, ξ', _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hpC
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact (hiff x hxP).mp hxC hxA

end IsNormalFineKappaCompleteUltrafilterIn

/-- A cardinal `κ` is **supercompact** inside `M` if `κ ∈ M` is a regular uncountable cardinal
in `M` such that for every ordinal `λ ∈ M` with `κ ⊆ λ`, there exists a normal, fine,
`κ`-complete ultrafilter on `P_κ(λ)^M` in `M`. -/
def IsSupercompactIn (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : Prop :=
  κ ∈ M ∧ ZFSet.omega.{u} ∈ κ ∧ IsRegularCardinalIn M κ ∧
  ∀ lam ∈ M, ZFSet.IsOrdinal lam → κ ⊆ lam →
    ∃ U ∈ M, IsNormalFineKappaCompleteUltrafilterIn M κ lam U

/-- Every element of `P_κ(κ)^M` has `⋃₀ x ∈ κ` when `κ` is a regular uncountable cardinal. -/
theorem sUnion_mem_of_mem_pKappaKappa {κ x : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκReg : IsRegularCardinalIn M κ)
    (hx : x ∈ pKappaLambdaIn M κ κ) :
    ZFSet.sUnion x ∈ κ := by
  obtain ⟨hxM, hxSub, γ, hγκ, hxInj⟩ := (mem_pKappaLambdaIn hκM).mp hx
  have hUOrd : ZFSet.IsOrdinal (ZFSet.sUnion x) :=
    isOrdinal_sUnion fun α hα => hκReg.1.1.mem (hxSub hα)
  have hUM : ZFSet.sUnion x ∈ M := TransitiveModel.sUnion_mem hxM
  rcases ZFSet.eq_empty_or_nonempty x with rfl | ⟨α₀, hα₀⟩
  · rw [ZFSet.sUnion_empty]
    exact hκReg.1.1.isTransitive.mem_trans ZFSet.omega_zero hWκ
  · have hγM : γ ∈ M := TransitiveModel.trans hκM hγκ
    obtain ⟨g, hgM, hgFunc, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hxM hγM hα₀ hxInj
    have hgFuncκ : ZFSet.IsFunc γ κ g := by
      refine ⟨fun p hp => ?_, hgFunc.2⟩
      obtain ⟨ξ, hξ, α, hα, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, hxSub hα⟩
    obtain ⟨β, hβκ, hβBd⟩ := hκReg.2.2 γ hγκ g hgM hgFuncκ
    have hSubβ : ZFSet.sUnion x ⊆ β := by
      intro z hz
      obtain ⟨α, hαx, hzα⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨ξ, hξγ, hξα⟩ := hgSurj α hαx
      have hαβ : α ∈ β := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hξα) ▸ hβBd ξ hξγ
      exact (hκReg.1.1.mem hβκ).isTransitive.mem_trans hzα hαβ
    rcases ZFSet.IsOrdinal.mem_trichotomous hUOrd (hκReg.1.1.mem hβκ) with hlt | rfl | hgt
    · exact hκReg.1.1.isTransitive.mem_trans hlt hβκ
    · exact hβκ
    · exact (ZFSet.mem_irrefl β (hSubβ hgt)).elim

/-- Every supercompact cardinal `κ` in `M` is a strong limit cardinal: for every `μ ∈ κ`,
`𝒫^M(μ)` injects into some `γ ∈ κ` inside `M`. -/
theorem exists_lt_hasInjectionIn_powersetIn_of_isSupercompactIn {κ μ : ZFSet.{u}}
    (hSC : IsSupercompactIn M κ) (hμκ : μ ∈ κ) :
    ∃ γ ∈ κ, HasInjectionIn M (TransitiveModel.powersetIn M μ) γ := by
  obtain ⟨hκM, hWκ, hκReg, hUlt⟩ := hSC
  have hμM : μ ∈ M := TransitiveModel.trans hκM hμκ
  have hPowM : TransitiveModel.powersetIn M μ ∈ M := TransitiveModel.powersetIn_mem hμM
  refine exists_mem_hasInjectionIn_of_not_hasInjectionIn hκM hκReg.1.1 hPowM ?_
  rintro ⟨f, hfM, hfInj⟩
  obtain ⟨U, _, hU⟩ := hUlt κ hκM hκReg.1.1 (fun _ h => h)
  let P := pKappaLambdaIn M κ κ
  have hPM : P ∈ M := pKappaLambdaIn_mem hκM hκM
  -- Helper: `sUnion x ∈ κ` for all `x ∈ P`.
  have hSU : ∀ x ∈ P, ZFSet.sUnion x ∈ κ := fun x hx =>
    sUnion_mem_of_mem_pKappaKappa hκM hWκ hκReg hx
  -- For each `ξ ∈ μ`, decide whether `{ x ∈ P | ξ ∈ apply f (sUnion x) } ∈ U`.
  let A_of (ξ : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun x => ξ ∈ apply f (ZFSet.sUnion x)) P
  have hA_mem : ∀ ξ ∈ μ, A_of ξ ∈ M := fun ξ hξ => by
    have hξM := TransitiveModel.trans hμM hξ
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=x, 1=ξ, 2=f, 3=P`
        ∃ p ∈ ρ 2, ∀ a b, p = ZFSet.pair a b →
          ((∀ z ∈ a, ∃ t ∈ ρ 0, z ∈ t) ∧ (∀ t ∈ ρ 0, t ⊆ a)) ∧ ρ 1 ∈ b) :=
      PureDelta0.bex 2 (PureDelta0.ball_pair 0
        (((PureDelta0.ball 1 (PureDelta0.bex 4 (PureDelta0.mem 1 0))).and
          (PureDelta0.ball 3 (PureDelta0.subset 0 2))).and (PureDelta0.mem 4 0)))
    have hD1 := hRaw.toDefinable1 (M := M) [ξ, f, P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hPM
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    have hfn := isFunction_of_isFunc hfInj.1
    constructor
    · rintro ⟨p, hpf, hp⟩
      obtain ⟨a, b, rfl⟩ := hfn.1 p hpf
      obtain ⟨⟨h1, h2⟩, hξb⟩ := hp a b rfl
      have haEq : a = ZFSet.sUnion (ρ 0) := by
        ext z; rw [ZFSet.mem_sUnion]
        exact ⟨h1 z, fun ⟨t, ht, hzt⟩ => h2 t ht hzt⟩
      rw [← haEq, apply_eq_of_mem hfn hpf]
      exact hξb
    · intro hξapp
      have hdom : ZFSet.sUnion (ρ 0) ∈ dom f := by
        by_contra hnd
        rw [apply_eq_empty_of_notMem_dom hnd] at hξapp
        exact ZFSet.notMem_empty _ hξapp
      refine ⟨ZFSet.pair (ZFSet.sUnion (ρ 0)) (apply f (ZFSet.sUnion (ρ 0))),
        pair_apply_mem hfn hdom, fun a b heq => ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨⟨fun z hz => ZFSet.mem_sUnion.mp hz,
        fun t ht z hzt => ZFSet.mem_sUnion.mpr ⟨t, ht, hzt⟩⟩, hξapp⟩
  let S := ZFSet.sep (fun ξ => A_of ξ ∈ U) μ
  have hSM : S ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=ξ, 1=U, 2=P, 3=f`
        ∃ A ∈ ρ 1, ∀ x ∈ ρ 2,
          (x ∈ A ↔ ∃ p ∈ ρ 3, ∀ a b, p = ZFSet.pair a b →
            ((∀ z ∈ a, ∃ t ∈ x, z ∈ t) ∧ (∀ t ∈ x, t ⊆ a)) ∧ ρ 0 ∈ b)) :=
      PureDelta0.bex 1 (PureDelta0.ball 3
        ((PureDelta0.mem 0 1).iff
          (PureDelta0.bex 5 (PureDelta0.ball_pair 0
            (((PureDelta0.ball 1 (PureDelta0.bex 4 (PureDelta0.mem 1 0))).and
              (PureDelta0.ball 3 (PureDelta0.subset 0 2))).and (PureDelta0.mem 5 0))))))
    have hD1 := hRaw.toDefinable1 (M := M) [U, P, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hμM
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    have hfn := isFunction_of_isFunc hfInj.1
    have hChar : ∀ x ∈ P, (∃ p ∈ f, ∀ a b, p = ZFSet.pair a b →
        ((∀ z ∈ a, ∃ t ∈ x, z ∈ t) ∧ (∀ t ∈ x, t ⊆ a)) ∧ ρ 0 ∈ b) ↔
        ρ 0 ∈ apply f (ZFSet.sUnion x) := fun x hx => by
      constructor
      · rintro ⟨p, hpf, hp⟩
        obtain ⟨a, b, rfl⟩ := hfn.1 p hpf
        obtain ⟨⟨h1, h2⟩, hξb⟩ := hp a b rfl
        have haEq : a = ZFSet.sUnion x := by
          ext z; rw [ZFSet.mem_sUnion]
          exact ⟨h1 z, fun ⟨t, ht, hzt⟩ => h2 t ht hzt⟩
        rwa [← haEq, apply_eq_of_mem hfn hpf]
      · intro hξapp
        have hdom : ZFSet.sUnion x ∈ dom f := (dom_eq_of_isFunc hfInj.1).symm ▸ hSU x hx
        refine ⟨ZFSet.pair (ZFSet.sUnion x) (apply f (ZFSet.sUnion x)),
          pair_apply_mem hfn hdom, fun a b heq => ?_⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        exact ⟨⟨fun z hz => ZFSet.mem_sUnion.mp hz,
          fun t ht z hzt => ZFSet.mem_sUnion.mpr ⟨t, ht, hzt⟩⟩, hξapp⟩
    constructor
    · rintro ⟨A, hAU, hAiff⟩
      have hAEq : A = A_of (ρ 0) := by
        have hAsub := (hU.mem_subset_pKappaLambda hκM hκM hAU).2
        ext x; rw [ZFSet.mem_sep]
        exact ⟨fun hxA => ⟨hAsub hxA, (hChar x (hAsub hxA)).mp ((hAiff x (hAsub hxA)).mp hxA)⟩,
          fun ⟨hxP, hxApp⟩ => (hAiff x hxP).mpr ((hChar x hxP).mpr hxApp)⟩
      exact hAEq ▸ hAU
    · intro hAU
      exact ⟨A_of (ρ 0), hAU, fun x hxP => by
        rw [ZFSet.mem_sep, and_iff_right hxP, hChar x hxP]⟩
  -- Build `g : μ → U` sending `ξ ↦ A_of ξ` if `ξ ∈ S` else `P \ A_of ξ`.
  let g := ZFSet.sep (fun p => ∃ ξ ∈ μ, ∃ B ∈ U, p = ZFSet.pair ξ B ∧
      ∀ x ∈ P, x ∈ B ↔ (ξ ∈ S ↔ ξ ∈ apply f (ZFSet.sUnion x))) (ZFSet.prod μ U)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=μ, 2=U, 3=P, 4=S, 5=f`
        ∃ ξ ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair ξ B ∧
          ∀ x ∈ ρ 3, (x ∈ B ↔ (ξ ∈ ρ 4 ↔
            ∃ q ∈ ρ 5, ∀ a b, q = ZFSet.pair a b →
              ((∀ z ∈ a, ∃ t ∈ x, z ∈ t) ∧ (∀ t ∈ x, t ⊆ a)) ∧ ξ ∈ b))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.ball 5
            ((PureDelta0.mem 0 1).iff
              ((PureDelta0.mem 2 7).iff
                (PureDelta0.bex 8 (PureDelta0.ball_pair 0
                  (((PureDelta0.ball 1 (PureDelta0.bex 4 (PureDelta0.mem 1 0))).and
                    (PureDelta0.ball 3 (PureDelta0.subset 0 2))).and (PureDelta0.mem 5 0)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [μ, U, P, S, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hμM hU.mem)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    have hfn := isFunction_of_isFunc hfInj.1
    refine exists_congr fun ξ => and_congr_right fun _ =>
      exists_congr fun B => and_congr_right fun _ =>
      and_congr_right fun _ => forall_congr' fun x => imp_congr_right fun hx =>
      iff_congr Iff.rfl (iff_congr Iff.rfl ?_)
    constructor
    · rintro ⟨q, hqf, hq⟩
      obtain ⟨a, b, rfl⟩ := hfn.1 q hqf
      obtain ⟨⟨h1, h2⟩, hξb⟩ := hq a b rfl
      have haEq : a = ZFSet.sUnion x := by
        ext z; rw [ZFSet.mem_sUnion]
        exact ⟨h1 z, fun ⟨t, ht, hzt⟩ => h2 t ht hzt⟩
      rwa [← haEq, apply_eq_of_mem hfn hqf]
    · intro hξapp
      have hdom : ZFSet.sUnion x ∈ dom f := (dom_eq_of_isFunc hfInj.1).symm ▸ hSU x hx
      refine ⟨ZFSet.pair (ZFSet.sUnion x) (apply f (ZFSet.sUnion x)),
        pair_apply_mem hfn hdom, fun a b heq => ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨⟨fun z hz => ZFSet.mem_sUnion.mp hz,
        fun t ht z hzt => ZFSet.mem_sUnion.mpr ⟨t, ht, hzt⟩⟩, hξapp⟩
  have hgFunc : ZFSet.IsFunc μ U g := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    by_cases hξS : ξ ∈ S
    · have hAU : A_of ξ ∈ U := (ZFSet.mem_sep.mp hξS).2
      refine ⟨A_of ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hAU⟩,
        ξ, hξ, A_of ξ, hAU, rfl, fun x hxP => by
          simp only [A_of, ZFSet.mem_sep, hxP, true_and, hξS, true_iff]⟩, fun B' hB' => ?_⟩
      obtain ⟨_, ξ', _, B'', hB''U, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hBsub := (hU.mem_subset_pKappaLambda hκM hκM hB''U).2
      ext x; rw [ZFSet.mem_sep]
      exact ⟨fun hx => ⟨hBsub hx, ((hiff x (hBsub hx)).mp hx).mp hξS⟩,
        fun ⟨hxP, hxApp⟩ => (hiff x hxP).mpr (by simp only [hξS, hxApp])⟩
    · have hAnotU : A_of ξ ∉ U := fun h => hξS (ZFSet.mem_sep.mpr ⟨hξ, h⟩)
      have hCU : P \ A_of ξ ∈ U :=
        (hU.sdiff_mem_iff hκM hκM (hA_mem ξ hξ) ZFSet.sep_subset).mpr hAnotU
      refine ⟨P \ A_of ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hCU⟩,
        ξ, hξ, P \ A_of ξ, hCU, rfl, fun x hxP => by
          simp only [A_of, ZFSet.mem_sdiff, ZFSet.mem_sep, hxP, true_and, hξS, false_iff]⟩,
        fun B' hB' => ?_⟩
      obtain ⟨_, ξ', _, B'', hB''U, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hBsub := (hU.mem_subset_pKappaLambda hκM hκM hB''U).2
      ext x; rw [ZFSet.mem_sdiff, ZFSet.mem_sep]
      exact ⟨fun hx => ⟨hBsub hx, fun ⟨_, hxApp⟩ => hξS (((hiff x (hBsub hx)).mp hx).mpr hxApp)⟩,
        fun ⟨hxP, hnot⟩ => (hiff x hxP).mpr ⟨fun h => (hξS h).elim, fun h => (hnot ⟨hxP, h⟩).elim⟩⟩
  let B := ZFSet.sep (fun x => ∀ ξ ∈ μ, x ∈ apply g ξ) P
  have hBU : B ∈ U := hU.kappa_complete μ hμκ g hgM hgFunc
  have hBconst : ∀ x ∈ B, apply f (ZFSet.sUnion x) = S := fun x hxB => by
    obtain ⟨hxP, hxAll⟩ := ZFSet.mem_sep.mp hxB
    have hfxSub : apply f (ZFSet.sUnion x) ⊆ μ :=
      ((TransitiveModel.mem_powersetIn hμM).mp (apply_mem_codomain hfInj.1 (hSU x hxP))).2
    ext ξ
    constructor
    · intro hξf
      have hξμ : ξ ∈ μ := hfxSub hξf
      have hpg : ZFSet.pair ξ (apply g ξ) ∈ g :=
        pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξμ)
      obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hpg
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ((hiff x hxP).mp (hxAll ξ hξμ)).mpr hξf
    · intro hξS
      have hξμ : ξ ∈ μ := (ZFSet.mem_sep.mp hξS).1
      have hpg : ZFSet.pair ξ (apply g ξ) ∈ g :=
        pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξμ)
      obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hpg
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ((hiff x hxP).mp (hxAll ξ hξμ)).mp hξS
  obtain ⟨x₀, hx₀B⟩ := hU.nonempty_of_mem hBU
  let β₀ := ZFSet.sUnion x₀
  have hβ₀κ : β₀ ∈ κ := hSU x₀ (ZFSet.mem_sep.mp hx₀B).1
  have hκLim : IsLimitOrdinal κ := isLimitOrdinal_of_isCardinalIn hκM hκReg.1 hκReg.2.1
  let α := insert β₀ β₀
  have hακ : α ∈ κ := hκLim.2.2 β₀ hβ₀κ
  have hCU : ZFSet.sep (fun x => α ∈ x) P ∈ U := hU.fine α hακ
  obtain ⟨x₁, hx₁⟩ := hU.nonempty_of_mem (hU.inter_mem B hBU _ hCU)
  obtain ⟨hx₁B, hx₁C⟩ := ZFSet.mem_inter.mp hx₁
  have hEq : ZFSet.sUnion x₁ = β₀ :=
    hfInj.apply_inj (hSU x₁ (ZFSet.mem_sep.mp hx₁B).1) hβ₀κ
      ((hBconst x₁ hx₁B).trans (hBconst x₀ hx₀B).symm)
  have hαx₁ : α ∈ x₁ := (ZFSet.mem_sep.mp hx₁C).2
  have hβ₀mem : β₀ ∈ ZFSet.sUnion x₁ := ZFSet.mem_sUnion.mpr ⟨α, hαx₁, ZFSet.mem_insert β₀ β₀⟩
  exact ZFSet.mem_irrefl β₀ (hEq ▸ hβ₀mem)

theorem hasInjectionIn_powersetIn_of_isSupercompactIn {κ μ : ZFSet.{u}}
    (hSC : IsSupercompactIn M κ) (hμκ : μ ∈ κ) :
    HasInjectionIn M (TransitiveModel.powersetIn M μ) κ := by
  obtain ⟨γ, hγκ, hinj⟩ := exists_lt_hasInjectionIn_powersetIn_of_isSupercompactIn hSC hμκ
  have hμM := TransitiveModel.trans hSC.1 hμκ
  have hγM := TransitiveModel.trans hSC.1 hγκ
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hμM) hγM hSC.1 hinj
    (hasInjectionIn_of_subset hγM (hSC.2.2.1.1.1.isTransitive _ hγκ))

/-- For a supercompact cardinal `κ` in `M` and `α, μ ∈ κ`, `funsIn M α μ` has cardinality `< κ`. -/
theorem exists_lt_hasInjectionIn_funsIn_of_isSupercompactIn {κ α μ : ZFSet.{u}}
    (hSC : IsSupercompactIn M κ) (hακ : α ∈ κ) (hμκ : μ ∈ κ) :
    ∃ γ ∈ κ, HasInjectionIn M (TransitiveModel.funsIn M α μ) γ := by
  have ⟨hκM, hWκ, hκReg, _⟩ := hSC
  have hαM := TransitiveModel.trans hκM hακ
  have hμM := TransitiveModel.trans hκM hμκ
  let θ := ZFSet.omega.{u} ∪ α ∪ μ
  have hθκ : θ ∈ κ :=
    union_mem_of_isOrdinal hκReg.1.1 (union_mem_of_isOrdinal hκReg.1.1 hWκ hακ) hμκ
  have hθM := TransitiveModel.trans hκM hθκ
  have hθOrd : ZFSet.IsOrdinal θ :=
    isOrdinal_union (isOrdinal_union isOrdinal_omega (hκReg.1.1.mem hακ)) (hκReg.1.1.mem hμκ)
  let ν := cardIn M θ
  have hνM := cardIn_mem (M := M) hθM
  have hνCard := isCardinalIn_cardIn (M := M) hθM
  have hνSubθ : ν ⊆ θ := cardIn_le_of_hasInjectionIn hθM hθM hθOrd (hasInjectionIn_refl hθM)
  have hνκ : ν ∈ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hνCard.1 hθOrd with hlt | heq | hgt
    · exact hκReg.1.1.isTransitive.mem_trans hlt hθκ
    · change cardIn M θ ∈ κ; rw [heq]; exact hθκ
    · exact (ZFSet.mem_irrefl _ (hνSubθ hgt)).elim
  have hWν : ZFSet.omega.{u} ⊆ ν := by
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hνCard.1 with hlt | heq | hgt
    · exact hνCard.1.isTransitive _ hlt
    · exact heq ▸ fun _ h => h
    · exfalso
      exact (isCardinalIn_alephNatIn 0).2 ν hgt
        (hasInjectionIn_trans TransitiveModel.omega_mem hθM hνM
          (hasInjectionIn_of_subset TransitiveModel.omega_mem fun z hz =>
            ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz))))
          (hasInjectionIn_cardIn hθM))
  have hαν : HasInjectionIn M α ν :=
    hasInjectionIn_trans hαM hθM hνM
      (hasInjectionIn_of_subset hαM fun z hz =>
        ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz))))
      (hasInjectionIn_cardIn hθM)
  have hμν : HasInjectionIn M μ ν :=
    hasInjectionIn_trans hμM hθM hνM
      (hasInjectionIn_of_subset hμM fun z hz => ZFSet.mem_union.mpr (Or.inr hz))
      (hasInjectionIn_cardIn hθM)
  have hProdν : HasInjectionIn M (ZFSet.prod α μ) ν :=
    hasInjectionIn_trans (TransitiveModel.prod_mem hαM hμM) (TransitiveModel.prod_mem hνM hνM) hνM
      (hasInjectionIn_prod_map hαM hμM hνM hνM hαν hμν)
      (hasInjectionIn_card_prod_self hνM hνCard hWν)
  -- `funsIn M α μ ⊆ powersetIn M (α × μ) ↪ powersetIn M ν`!
  obtain ⟨e, heM, heInj⟩ := hProdν
  let mapPow := ZFSet.sep (fun p => ∃ f ∈ TransitiveModel.funsIn M α μ,
      ∃ B ∈ TransitiveModel.powersetIn M ν, p = ZFSet.pair f B ∧
      ∀ y ∈ ν, y ∈ B ↔ ∃ x ∈ f, ZFSet.pair x y ∈ e)
    (ZFSet.prod (TransitiveModel.funsIn M α μ) (TransitiveModel.powersetIn M ν))
  have hFM : TransitiveModel.funsIn M α μ ∈ M := TransitiveModel.funsIn_mem hαM hμM
  have hPνM : TransitiveModel.powersetIn M ν ∈ M := TransitiveModel.powersetIn_mem hνM
  have hMapM : mapPow ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair f B ∧
          ∀ y ∈ ρ 3, (y ∈ B ↔ ∃ x ∈ f, ZFSet.pair x y ∈ ρ 4)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.ball 5
            ((PureDelta0.mem 0 1).iff (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 8))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M α μ, TransitiveModel.powersetIn M ν, ν, e] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFM hPνM)
  have hInjPow :
      HasInjectionIn M (TransitiveModel.funsIn M α μ) (TransitiveModel.powersetIn M ν) := by
    refine ⟨mapPow, hMapM, ⟨ZFSet.sep_subset, fun f hf => ?_⟩,
      fun f₁ hf₁ f₂ hf₂ B _ h1 h2 => ?_⟩
    · have hfM := TransitiveModel.trans hFM hf
      let img := ZFSet.sep (fun y => ∃ x ∈ f, ZFSet.pair x y ∈ e) ν
      have hImgM : img ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ZFSet.pair x (ρ 0) ∈ ρ 2) :=
          PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
        have hD1 := hRaw.toDefinable1 (M := M) [f, e] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) hνM
      have hImgP : img ∈ TransitiveModel.powersetIn M ν :=
        (TransitiveModel.mem_powersetIn hνM).mpr ⟨hImgM, ZFSet.sep_subset⟩
      refine ⟨img, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hImgP⟩,
        f, hf, img, hImgP, rfl, fun y hy => by simp [img, hy]⟩, fun B' hB' => ?_⟩
      obtain ⟨_, _, _, B'', hB''P, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hBsub := ((TransitiveModel.mem_powersetIn hνM).mp hB''P).2
      ext y; rw [ZFSet.mem_sep]
      exact ⟨fun hy => ⟨hBsub hy, (hiff y (hBsub hy)).mp hy⟩,
        fun ⟨hyν, hex⟩ => (hiff y hyν).mpr hex⟩
    · obtain ⟨_, _, _, _, _, hp1, hiff1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hp2, hiff2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      have hf₁Sub := ((TransitiveModel.mem_funsIn hαM hμM).mp hf₁).2.1
      have hf₂Sub := ((TransitiveModel.mem_funsIn hαM hμM).mp hf₂).2.1
      ext x
      constructor
      · intro hx1
        have hxProd := hf₁Sub hx1
        obtain ⟨y, hxy, _⟩ := heInj.1.2 x hxProd
        have hyν := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
        have hyB : y ∈ B := (hiff1 y hyν).mpr ⟨x, hx1, hxy⟩
        obtain ⟨x', hx'2, hx'y⟩ := (hiff2 y hyν).mp hyB
        have hxEq : x = x' := heInj.2 x hxProd x' (hf₂Sub hx'2) y hyν hxy hx'y
        exact hxEq ▸ hx'2
      · intro hx2
        have hxProd := hf₂Sub hx2
        obtain ⟨y, hxy, _⟩ := heInj.1.2 x hxProd
        have hyν := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
        have hyB : y ∈ B := (hiff2 y hyν).mpr ⟨x, hx2, hxy⟩
        obtain ⟨x', hx'1, hx'y⟩ := (hiff1 y hyν).mp hyB
        have hxEq : x = x' := heInj.2 x hxProd x' (hf₁Sub hx'1) y hyν hxy hx'y
        exact hxEq ▸ hx'1
  obtain ⟨γ, hγκ, hPνγ⟩ := exists_lt_hasInjectionIn_powersetIn_of_isSupercompactIn hSC hνκ
  exact ⟨γ, hγκ, hasInjectionIn_trans hFM hPνM (TransitiveModel.trans hκM hγκ) hInjPow hPνγ⟩

/-- For every `α ∈ κ` with `κ` supercompact in `M`, `V_α^M` has cardinality `< κ`. -/
theorem exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn {κ α : ZFSet.{u}}
    (hSC : IsSupercompactIn M κ) (hακ : α ∈ κ) :
    ∃ γ ∈ κ, HasInjectionIn M (vStageIn M α) γ := by
  have ⟨hκM, hWκ, hκReg, _⟩ := hSC
  have hVDef : Definable2 M (fun β V => V = vStageIn M β) :=
    wfRec_definable (fun _ _ _ hr => vStageStep_mem hr) definable3_vStageStep
  have hPowDef := definable2_powersetIn (M := M)
  induction α using ZFSet.inductionOn with
  | h α ih =>
    have hαM := TransitiveModel.trans hκM hακ
    have hαOrd := hκReg.1.1.mem hακ
    let F := ZFSet.range (fun β : α => TransitiveModel.powersetIn M (vStageIn M β.val))
    have hFM : F ∈ M := by
      have hQDef : Definable2 M (fun β P => ∃ V ∈ M, V = vStageIn M β ∧
          P = TransitiveModel.powersetIn M V) :=
        (DefinablePred.ex ((hVDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
          (hPowDef.reindex (fun | 0 => 0 | 1 => 2 | n => n)))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
      have hfun : ∀ β ∈ α, ∃! P, P ∈ M ∧ ∃ V ∈ M, V = vStageIn M β ∧
          P = TransitiveModel.powersetIn M V := fun β hβ => by
        have hβM := TransitiveModel.trans hαM hβ
        refine ⟨TransitiveModel.powersetIn M (vStageIn M β),
          ⟨TransitiveModel.powersetIn_mem (vStageIn_mem hβM),
            vStageIn M β, vStageIn_mem hβM, rfl, rfl⟩, ?_⟩
        rintro P ⟨_, V, _, rfl, rfl⟩; rfl
      obtain ⟨B, hBM, hB⟩ := TransitiveModel.replacement_of_definable hQDef hαM hfun
      have hFEq : F = B := by
        ext P; rw [ZFSet.mem_range, hB]
        constructor
        · rintro ⟨⟨β, hβ⟩, rfl⟩
          have hβM := TransitiveModel.trans hαM hβ
          exact ⟨TransitiveModel.powersetIn_mem (vStageIn_mem hβM),
            β, hβ, vStageIn M β, vStageIn_mem hβM, rfl, rfl⟩
        · rintro ⟨_, β, hβ, V, _, rfl, rfl⟩
          exact ⟨⟨β, hβ⟩, rfl⟩
      exact hFEq ▸ hBM
    have hVSub : vStageIn M α ⊆ ZFSet.sUnion F := by
      intro y hy
      obtain ⟨hyM, hyrk⟩ := (mem_vStageIn_iff hαM hαOrd).mp hy
      let β := y.rank.toZFSet
      have hβα : β ∈ α := by
        rw [← hαOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
        exact ⟨y.rank, hyrk, rfl⟩
      have hβM := TransitiveModel.trans hαM hβα
      refine ZFSet.mem_sUnion.mpr ⟨TransitiveModel.powersetIn M (vStageIn M β),
        ZFSet.mem_range.mpr ⟨⟨β, hβα⟩, rfl⟩, (TransitiveModel.mem_powersetIn (vStageIn_mem hβM)).mpr
          ⟨hyM, fun z hzy => (mem_vStageIn_iff hβM (hαOrd.mem hβα)).mpr
            ⟨TransitiveModel.trans hyM hzy, by
              rw [Ordinal.rank_toZFSet]; exact ZFSet.rank_lt_of_mem hzy⟩⟩⟩
    have hFLt : ∃ γ ∈ κ, HasInjectionIn M F γ := by
      let surj := ZFSet.sep (fun p => ∃ β ∈ α, ∃ P ∈ F,
          p = ZFSet.pair β P ∧ P = TransitiveModel.powersetIn M (vStageIn M β)) (ZFSet.prod α F)
      have hSurjM : surj ∈ M := by
        have hP : Definable1 M (fun p => ∃ β ∈ α, ∃ P ∈ F,
            p = ZFSet.pair β P ∧ ∃ V ∈ M, V = vStageIn M β ∧
            P = TransitiveModel.powersetIn M V) :=
          (DefinablePred.bex_const TransitiveModel.trans hαM
            (DefinablePred.bex_const TransitiveModel.trans hFM
              ((Delta0Pred.isPair TransitiveModel.trans
                TransitiveModel.nonempty 1 0 2).toDefinable.and
                (DefinablePred.ex ((hVDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
                  (hPowDef.reindex (fun | 0 => 0 | 1 => 1 | n => n))))))).of_iff fun _ _ => by
              simp only [Function.comp_apply, envCons_zero, envCons_succ]
        refine TransitiveModel.sep_mem_of_definable (hP.of_iff fun ρ _ => ?_)
          (TransitiveModel.prod_mem hαM hFM)
        refine exists_congr fun β => and_congr_right fun hβ =>
          exists_congr fun P => and_congr_right fun _ => and_congr_right fun _ => ?_
        have hβM := TransitiveModel.trans hαM hβ
        exact ⟨fun ⟨V, _, hV, hP⟩ => hV ▸ hP, fun hP => ⟨vStageIn M β, vStageIn_mem hβM, rfl, hP⟩⟩
      have hSurj : HasSurjectionIn M α F := by
        refine ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun β hβ => ?_⟩, fun P hP => ?_⟩
        · have hPF : TransitiveModel.powersetIn M (vStageIn M β) ∈ F :=
            ZFSet.mem_range.mpr ⟨⟨β, hβ⟩, rfl⟩
          refine ⟨TransitiveModel.powersetIn M (vStageIn M β),
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hPF⟩,
              β, hβ, _, hPF, rfl, rfl⟩, fun P' hP' => ?_⟩
          obtain ⟨_, β', _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hP'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rfl
        · obtain ⟨⟨β, hβ⟩, rfl⟩ := ZFSet.mem_range.mp hP
          exact ⟨β, hβ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hP⟩,
            β, hβ, _, hP, rfl, rfl⟩⟩
      exact ⟨α, hακ, hasInjectionIn_of_hasSurjectionIn hFM hαM hSurj⟩
    have hFmemLt : ∀ P ∈ F, ∃ γ ∈ κ, HasInjectionIn M P γ := by
      intro P hPF
      obtain ⟨⟨β, hβα⟩, rfl⟩ := ZFSet.mem_range.mp hPF
      have hβκ : β ∈ κ := hκReg.1.1.isTransitive.mem_trans hβα hακ
      have hβM := TransitiveModel.trans hκM hβκ
      obtain ⟨μ, hμκ, hVβμ⟩ := ih β hβα hβκ
      have hμM := TransitiveModel.trans hκM hμκ
      have hInjPμ := hasInjectionIn_powersetIn_of_hasInjectionIn (vStageIn_mem hβM) hμM hVβμ
      obtain ⟨γ, hγκ, hPμγ⟩ := exists_lt_hasInjectionIn_powersetIn_of_isSupercompactIn hSC hμκ
      exact ⟨γ, hγκ, hasInjectionIn_trans (TransitiveModel.powersetIn_mem (vStageIn_mem hβM))
        (TransitiveModel.powersetIn_mem hμM) (TransitiveModel.trans hκM hγκ) hInjPμ hPμγ⟩
    obtain ⟨γ, hγκ, hUγ⟩ := hasInjectionIn_sUnion_lt_of_regular hκM hκReg hWκ hFM hFLt hFmemLt
    exact ⟨γ, hγκ, hasInjectionIn_trans (vStageIn_mem hαM) (TransitiveModel.sUnion_mem hFM)
      (TransitiveModel.trans hκM hγκ) (hasInjectionIn_of_subset (vStageIn_mem hαM) hVSub) hUγ⟩

/-- Every supercompact cardinal `κ` in `M` satisfies `|V_κ^M|^M = κ` (specifically
`HasInjectionIn M (vStageIn M κ) κ`). -/
theorem hasInjectionIn_vStageIn_kappa_of_isSupercompactIn {κ : ZFSet.{u}}
    (hSC : IsSupercompactIn M κ) :
    HasInjectionIn M (vStageIn M κ) κ := by
  have ⟨hκM, hWκ, hκReg, _⟩ := hSC
  have hVDef : Definable2 M (fun α V => V = vStageIn M α) :=
    wfRec_definable (fun _ _ _ hr => vStageStep_mem hr) definable3_vStageStep
  obtain ⟨F, hFM, hFFn, hFDom, hFApp⟩ := mkFuncIn_mem (M := M) hκM
    (fun α hα => vStageIn_mem (TransitiveModel.trans hκM hα)) hVDef
  have hSub : vStageIn M κ ⊆ ZFSet.sUnion (ran F) := by
    intro y hy
    obtain ⟨hyM, hyrk⟩ := (mem_vStageIn_iff hκM hκReg.1.1).mp hy
    let α := insert y.rank.toZFSet y.rank.toZFSet
    have hκLim : IsLimitOrdinal κ := isLimitOrdinal_of_isCardinalIn hκM hκReg.1 hκReg.2.1
    have hyrκ : y.rank.toZFSet ∈ κ := by
      rw [← hκReg.1.1.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
      exact ⟨y.rank, hyrk, rfl⟩
    have hακ : α ∈ κ := hκLim.2.2 _ hyrκ
    have hαM := TransitiveModel.trans hκM hακ
    have hαrk : y.rank < α.rank := by
      have : y.rank.toZFSet ∈ α := ZFSet.mem_insert _ _
      have h := ZFSet.rank_lt_of_mem this
      rwa [Ordinal.rank_toZFSet] at h
    have hyVα : y ∈ vStageIn M α := (mem_vStageIn_iff hαM (hκReg.1.1.mem hακ)).mpr ⟨hyM, hαrk⟩
    refine ZFSet.mem_sUnion.mpr ⟨vStageIn M α, mem_ran.mpr ⟨α, ?_⟩, hyVα⟩
    rw [← hFApp α hακ]
    exact pair_apply_mem hFFn (hFDom.symm ▸ hακ)
  have hInjU : HasInjectionIn M (ZFSet.sUnion (ran F)) κ :=
    hasInjectionIn_sUnion_of_indexed_card hκM hκReg.1 hκReg.2.1 hκM (hasInjectionIn_refl hκM)
      hFM hFFn hFDom fun α hα => by
        rw [hFApp α hα]
        obtain ⟨γ, hγκ, hVαγ⟩ := exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hα
        exact hasInjectionIn_trans (vStageIn_mem (TransitiveModel.trans hκM hα))
          (TransitiveModel.trans hκM hγκ) hκM hVαγ
          (hasInjectionIn_of_subset (TransitiveModel.trans hκM hγκ)
            (hκReg.1.1.isTransitive _ hγκ))
  exact hasInjectionIn_trans (vStageIn_mem hκM) (TransitiveModel.sUnion_mem (ran_mem hFM)) hκM
    (hasInjectionIn_of_subset (vStageIn_mem hκM) hSub) hInjU

/-- **Strong Inaccessibility of Supercompact Cardinals**: every supercompact cardinal `κ` in `M`
is strongly inaccessible (`∀ μ ∈ κ, |𝒫^M(μ)| < κ`, `∀ μ α ∈ κ, |μ^α|^M < κ`, `|V_κ^M| ≤ κ`,
and `∀ θ ∈ κ, |θ^{ℵ₀}|^M < κ`). -/
theorem isStronglyInaccessibleIn_of_isSupercompactIn {κ : ZFSet.{u}}
    (hSC : IsSupercompactIn M κ) :
    IsRegularCardinalIn M κ ∧
    (∀ μ ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (TransitiveModel.powersetIn M μ) γ) ∧
    (∀ μ ∈ κ, HasInjectionIn M (TransitiveModel.powersetIn M μ) κ) ∧
    (∀ μ ∈ κ, ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (TransitiveModel.funsIn M α μ) γ) ∧
    (∀ μ ∈ κ, ∀ α ∈ κ, HasInjectionIn M (TransitiveModel.funsIn M α μ) κ) ∧
    HasInjectionIn M (vStageIn M κ) κ ∧
    (∀ θ ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} θ) γ) := by
  refine ⟨hSC.2.2.1,
    fun μ hμ => exists_lt_hasInjectionIn_powersetIn_of_isSupercompactIn hSC hμ,
    fun μ hμ => hasInjectionIn_powersetIn_of_isSupercompactIn hSC hμ,
    fun μ hμ α hα => exists_lt_hasInjectionIn_funsIn_of_isSupercompactIn hSC hα hμ,
    fun μ hμ α hα => ?_,
    hasInjectionIn_vStageIn_kappa_of_isSupercompactIn hSC,
    fun θ hθ => exists_lt_hasInjectionIn_funsIn_of_isSupercompactIn hSC hSC.2.1 hθ⟩
  obtain ⟨γ, hγκ, hinj⟩ := exists_lt_hasInjectionIn_funsIn_of_isSupercompactIn hSC hα hμ
  exact hasInjectionIn_trans
    (TransitiveModel.funsIn_mem (TransitiveModel.trans hSC.1 hα) (TransitiveModel.trans hSC.1 hμ))
    (TransitiveModel.trans hSC.1 hγκ) hSC.1 hinj
    (hasInjectionIn_of_subset (TransitiveModel.trans hSC.1 hγκ) (hSC.2.2.1.1.1.isTransitive _ hγκ))

end TopologyByExample.Forcing
