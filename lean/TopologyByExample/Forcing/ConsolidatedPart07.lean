/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Forcing.ConsolidatedPart06
public import TopologyByExample.Forcing.Constructible.Axioms

/-!
# `TopologyByExample.Forcing.ConsolidatedPart07`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Forcing.Examples.CohenCardinals
section _Consolidated_001

/-!
# Cohen Cardinal Arithmetic and Tower Preservation (Models 2 and 3)

This file develops two further Cohen forcing models and the general ccc nice-name cardinality bound:

* **Section 1 — Aleph Preservation & Model 3 (`Add(ω, ℵ_ω)`):**
  - `ccc_alephNatIn_eq` and `ccc_alephOmegaIn_eq`: every ccc forcing poset preserves `ℵ_n` for
    all `n : ℕ` and preserves `ℵ_ω`.
  - `cohenPoset_hasInjectionIn_powersetIn_omega`: forcing with `Add(ω, κ)` adds `κ`-many distinct
    Cohen reals (`κ ↪ 𝒫^{M[G]}(ω)`).
  - `cohenPoset_alephOmega_axioms`: forcing with `Add(ω, ℵ_ω)` over any `M : CTM` yields a model
    satisfying `ℵ_ω ≤ 𝔠`, `ℵ₂ < 𝔠`, and `ℵ_ω ≤ 2^𝔠`.
* **Section 2 — CCC Nice-Name Cardinality Bound:**
  - `antichainsIn`: the set of antichains of `poset` in `M`.
  - `ccc_nice_antichain_map`: every `poset`-name `τ` for a subset of `a ∈ M` is represented by a
    function `F : a → antichainsIn M poset` in `M` such that `x ∈ val H τ ↔ ∃ q ∈ F(x), q ∈ H`
    for every `M`-generic `H`.
  - `ccc_powersetIn_injects_funsIn_antichains`: `𝒫^{M[G]}(a)` injects into
    `funsIn M a (antichainsIn M poset)` in `M[G]`.
* **Section 3 — Cardinal Arithmetic under `GCH` & Model 2 (`Add(ω, ω₂)` over `L`):**
  - Under `GCHIn M`, `|Add(ω, ω₂)| ≤ ℵ₂`, `|antichainsIn M Add(ω, ω₂)| ≤ ℵ₂`, and
    `|funsIn M ω₁ ω₂| ≤ ℵ₂`.
  - Hence forcing with `Add(ω, ω₂)` over `M_L ⊨ GCH` gives `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`, `¬ CH`, and
    `¬ ♢`.
* **Section 4 — Tower Preservation under `Add(ω, κ)` and `¬ (𝔱 = 𝔠)`:**
  - `cohenPoset_preserves_omega1_tower`: any ground-model `ω₁`-tower survives `Add(ω, κ)`.
  - Hence Model 2 (`M_L[Add(ω, ω₂)]`) also satisfies `¬ TowerNumberEqContinuumIn` (`𝔱 = ℵ₁ < 𝔠`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- `ρ x ∈ dom (ρ r)` is `PureDelta0`. -/
theorem PureDelta0.mem_dom (x r : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ x ∈ dom (ρ r)) :=
  (PureDelta0.bex_pair_mem r (PureDelta0.eq 1 (x + 2))).of_iff fun ρ => by
    rw [TopologyByExample.Forcing.mem_dom]
    constructor
    · rintro ⟨x', y, hp, hx⟩
      simp only [envCons_zero, envCons_succ] at hx
      exact ⟨y, hx ▸ hp⟩
    · rintro ⟨y, hp⟩; exact ⟨ρ x, y, hp, rfl⟩

/-- `∃ x ∈ dom (ρ r), P x ρ` is `PureDelta0`. -/
theorem PureDelta0.bex_dom (r : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 (fun ρ => ∃ x ∈ dom (ρ r), P (envCons x ρ)) := by
  have hcomp : ∀ (x y : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}),
      (envCons y (envCons x ρ) ∘ fun | 0 => 1 | n + 1 => n + 2) = envCons x ρ := by
    intro x y ρ; funext i; rcases i with _ | i <;> rfl
  exact (PureDelta0.bex_pair_mem r (hP.reindex fun | 0 => 1 | n + 1 => n + 2)).of_iff fun ρ =>
    ⟨fun ⟨x, y, hp, h⟩ => ⟨x, TopologyByExample.Forcing.mem_dom.mpr ⟨y, hp⟩, hcomp x y ρ ▸ h⟩,
     fun ⟨x, hx, h⟩ => let ⟨y, hp⟩ := TopologyByExample.Forcing.mem_dom.mp hx;
       ⟨x, y, hp, (hcomp x y ρ).symm ▸ h⟩⟩

/-- `∀ x ∈ dom (ρ r), P x ρ` is `PureDelta0`. -/
theorem PureDelta0.ball_dom (r : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 (fun ρ => ∀ x ∈ dom (ρ r), P (envCons x ρ)) :=
  (PureDelta0.bex_dom r hP.not).not.of_iff fun _ => by simp

/-! ### Section 1: Aleph Preservation under CCC and Model 3 (`Add(ω, ℵ_ω)`) -/

/-- CCC forcing preserves every finite aleph `ℵ_n`. -/
theorem ccc_alephNatIn_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) (n : ℕ) :
    alephNatIn (M.extend poset hG).carrier n = alephNatIn M.carrier n := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  induction n with
  | zero => rfl
  | succ n ih =>
    have hCard := ccc_preserves_cardinals M poset hccc hG (alephNatIn_mem (n + 1))
      (isCardinalIn_alephNatIn (M := M.carrier) (n + 1))
    rcases ZFSet.IsOrdinal.mem_trichotomous
        (isOrdinal_alephNatIn (M := (M.extend poset hG).carrier) (n + 1))
        (isOrdinal_alephNatIn (M := M.carrier) (n + 1)) with hlt | heq | hgt
    · exfalso
      obtain ⟨f, hfM, hfinj⟩ :=
        hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) (alephNatIn_mem n) hlt
      have hno := not_hasInjectionIn_cardSuccIn (M := (M.extend poset hG).carrier)
        (alephNatIn_mem n)
      exact hno ⟨f, subset_genericExtension poset hG.one_mem hfM, by
        simpa only [alephNatIn, ih] using hfinj⟩
    · exact heq
    · exfalso
      have hinj := hasInjectionIn_of_mem_cardSuccIn (M := (M.extend poset hG).carrier)
        (alephNatIn_mem n) hgt
      rw [ih] at hinj
      exact hCard.2 (alephNatIn M.carrier n) (alephNatIn_mem_succ n) hinj

/-- CCC forcing preserves `ℵ_ω`. -/
theorem ccc_alephOmegaIn_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    alephOmegaIn (M.extend poset hG).carrier = alephOmegaIn M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  ext x
  rw [mem_alephOmegaIn_iff, mem_alephOmegaIn_iff]
  exact exists_congr fun n => by rw [ccc_alephNatIn_eq M poset hccc hG n]

/-- Forcing with `Add(ω, κ)` over a CTM `M` produces an injection `κ ↪ 𝒫^{M[G]}(ω)` in `M[G]`. -/
theorem cohenPoset_hasInjectionIn_powersetIn_omega (M : CTM.{u})
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    let MG := (M.extend (cohenPoset M.carrier κ hκM) hG).carrier
    HasInjectionIn MG κ (TransitiveModel.powersetIn MG ZFSet.omega) := by
  have : TransitiveModel M.carrier := M.model
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem hκM
  have h1MG : zfNat.{u} 1 ∈ MG := hTransMG hWMG (zfNat_mem_omega 1)
  let F := ZFSet.sUnion (genericSet poset G)
  have hFMG : F ∈ MG :=
    TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset hG.toIsFilter)
  have hFFn : IsFunction F := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hpG, hzp⟩ := ZFSet.mem_sUnion.mp hz
      rw [mem_genericSet hG.subset] at hpG
      exact ((mem_cohenPoset_P hκM).mp (hG.subset hpG)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁G, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂G, h2'⟩ := ZFSet.mem_sUnion.mp h2
      rw [mem_genericSet hG.subset] at hp₁G hp₂G
      obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed hp₁G hp₂G
      have hrsub1 := ((cohenPoset_le_iff hκM).mp hr1).2.2
      have hrsub2 := ((cohenPoset_le_iff hκM).mp hr2).2.2
      have hrFn := ((mem_cohenPoset_P hκM).mp (hG.subset hrG)).2.2.1
      exact hrFn.2 a b₁ b₂ (hrsub1 h1') (hrsub2 h2')
  let realOf : ZFSet.{u} → ZFSet.{u} := fun α =>
    ZFSet.sep (fun n => ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ F) ZFSet.omega
  have hRealMem : ∀ α ∈ κ, realOf α ∈ MG := by
    intro α hα
    have hαMG := hTransMG hκMG hα
    have hP : Definable1 MG (fun n => ∃ u ∈ MG, u = ZFSet.pair α n ∧
        ZFSet.pair u (zfNat.{u} 1) ∈ F) :=
      (DefinablePred.ex
        (((Delta0Pred.isPair hTransMG hNeMG 0 2 1).spec hαMG).toDefinable.and
          ((Delta0Pred.pair_mem_const hTransMG hNeMG hFMG 1 0).spec h1MG).toDefinable)).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 MG (fun n => ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ F) :=
      hP.of_iff fun ρ hρ => ⟨fun ⟨u, _, hu, hm⟩ => by simpa [hu] using hm,
        fun hm => ⟨_, TransitiveModel.pair_mem hαMG (hρ 0), rfl, hm⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' hWMG
  have hRealDef : Definable2 MG (fun α a => a = realOf α) := by
    have h1 : DefinablePred MG (fun ρ =>
        (∀ n ∈ ρ 1, n ∈ ZFSet.omega ∧
          ∃ u ∈ MG, u = ZFSet.pair (ρ 0) n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ F) ∧
        (∀ n ∈ ZFSet.omega,
          (∃ u ∈ MG, u = ZFSet.pair (ρ 0) n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ F) → n ∈ ρ 1)) :=
      ((DefinablePred.ball hTransMG 1
        ((Delta0Pred.mem_const hWMG 0).toDefinable.and
          (DefinablePred.ex
            ((Delta0Pred.isPair hTransMG hNeMG 2 1 0).toDefinable.and
              ((Delta0Pred.pair_mem_const hTransMG hNeMG hFMG 1 0).spec h1MG).toDefinable)))).and
      (DefinablePred.ball_const hTransMG hWMG
        ((DefinablePred.ex
          ((Delta0Pred.isPair hTransMG hNeMG 2 1 0).toDefinable.and
            ((Delta0Pred.pair_mem_const hTransMG hNeMG hFMG 1 0).spec h1MG).toDefinable)).imp
          (Delta0Pred.mem hNeMG 0 2).toDefinable))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    refine h1.of_iff fun ρ hρ => ?_
    have hex_iff : ∀ n ∈ ZFSet.omega,
        (∃ u ∈ MG, u = ZFSet.pair (ρ 0) n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ F) ↔
        ZFSet.pair (ZFSet.pair (ρ 0) n) (zfNat.{u} 1) ∈ F := fun n hn =>
      ⟨fun ⟨u, _, hu, hm⟩ => hu ▸ hm,
        fun hm => ⟨_, TransitiveModel.pair_mem (hρ 0) (hTransMG hWMG hn), rfl, hm⟩⟩
    constructor
    · rintro ⟨hf, hb⟩; ext n; rw [ZFSet.mem_sep]
      exact ⟨fun hn => let ⟨hw, hu⟩ := hf n hn; ⟨hw, (hex_iff n hw).mp hu⟩,
        fun ⟨hw, hm⟩ => hb n hw ((hex_iff n hw).mpr hm)⟩
    · intro heq; rw [heq]
      exact ⟨fun n hn => let ⟨hw, hm⟩ := ZFSet.mem_sep.mp hn; ⟨hw, (hex_iff n hw).mpr hm⟩,
        fun n hw hu => ZFSet.mem_sep.mpr ⟨hw, (hex_iff n hw).mp hu⟩⟩
  obtain ⟨h, hhMG, hhFn, hhdom, hhapp⟩ := mkFuncIn_mem hκMG hRealMem hRealDef
  refine ⟨h, hhMG, ⟨fun z hz => ?_, fun α hα => ?_⟩, fun α hα β hβ a _ h1 h2 => ?_⟩
  · obtain ⟨α, a, rfl⟩ := hhFn.1 z hz
    have hακ : α ∈ κ := hhdom ▸ mem_dom.mpr ⟨a, hz⟩
    have ha : a = realOf α := (apply_eq_of_mem hhFn hz).symm.trans (hhapp α hακ)
    exact ZFSet.pair_mem_prod.mpr ⟨hακ,
      (TransitiveModel.mem_powersetIn hWMG).mpr ⟨ha ▸ hRealMem α hακ, ha ▸ ZFSet.sep_subset⟩⟩
  · obtain ⟨a, ha⟩ := mem_dom.mp (hhdom.symm ▸ hα)
    exact ⟨a, ha, fun a' ha' => hhFn.2 α a' a ha' ha⟩
  · by_contra hne
    have ha1 : a = realOf α := (apply_eq_of_mem hhFn h1).symm.trans (hhapp α hα)
    have ha2 : a = realOf β := (apply_eq_of_mem hhFn h2).symm.trans (hhapp β hβ)
    obtain ⟨hDM, hDdense⟩ := cohenPoset_dense_diff (M := M.carrier) hκM hα hβ hne
    obtain ⟨p, hpG, hpD⟩ := hG.meets_dense _ hDM hDdense
    obtain ⟨_, n, hnw, h1p, h0p⟩ := ZFSet.mem_sep.mp hpD
    have h1F : ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ F :=
      ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, h1p⟩
    have h0F : ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 0) ∈ F :=
      ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, h0p⟩
    have hnα : n ∈ realOf α := ZFSet.mem_sep.mpr ⟨hnw, h1F⟩
    rw [ha1.symm.trans ha2] at hnα
    have h1Fβ : ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 1) ∈ F := (ZFSet.mem_sep.mp hnα).2
    have h01 := hFFn.2 (ZFSet.pair β n) (zfNat.{u} 0) (zfNat.{u} 1) h0F h1Fβ
    have := zfNat_injective h01; omega

/-- Singleton embedding `a ↪ 𝒫^M(a)` inside any `[TransitiveModel M]`. -/
theorem hasInjectionIn_self_powersetIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {a : ZFSet.{u}} (ha : a ∈ M) :
    HasInjectionIn M a (TransitiveModel.powersetIn M a) := by
  have hPowM := TransitiveModel.powersetIn_mem ha
  let f := ZFSet.sep (fun p => ∃ x y, p = ZFSet.pair x y ∧ y = {x})
    (ZFSet.prod a (TransitiveModel.powersetIn M a))
  have hfM : f ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x y, ρ 0 = ZFSet.pair x y ∧ x ∈ y ∧ ∀ z ∈ y, z = x) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 0).and (PureDelta0.ball 0 (PureDelta0.eq 0 2)))
    have hD1 := hRaw.toDefinable1 (M := M) [] (by simp)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero]
      refine exists_congr fun x => exists_congr fun y => and_congr_right fun _ => ?_
      constructor
      · rintro ⟨hxy, hall⟩; ext z; rw [ZFSet.mem_singleton]
        exact ⟨hall z, fun h => h ▸ hxy⟩
      · rintro rfl; exact ⟨ZFSet.mem_singleton.mpr rfl, fun _ h => ZFSet.mem_singleton.mp h⟩)
      (TransitiveModel.prod_mem ha hPowM)
  refine ⟨f, hfM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun x hx => ?_⟩,
    fun x₁ _ x₂ _ y _ h1 h2 => ?_⟩
  · have hxM := TransitiveModel.trans ha hx
    have hSingP : ({x} : ZFSet.{u}) ∈ TransitiveModel.powersetIn M a :=
      (TransitiveModel.mem_powersetIn ha).mpr
        ⟨TransitiveModel.singleton_mem hxM, fun z hz => (ZFSet.mem_singleton.mp hz) ▸ hx⟩
    refine ⟨{x}, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hSingP⟩, x, {x}, rfl, rfl⟩,
      fun y hy => ?_⟩
    obtain ⟨_, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  · obtain ⟨_, _, _, hp1, rfl⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, heq⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    exact ZFSet.mem_singleton.mp (heq ▸ ZFSet.mem_singleton.mpr rfl)

/-- **Model 3 (`Add(ω, ℵ_ω)`)**: forcing with `Add(ω, ℵ_ω)` over any `M : CTM` yields a model
satisfying `ℵ_ω ≤ 𝔠`, `ℵ₂ < 𝔠`, and `ℵ_ω ≤ 2^𝔠`. -/
theorem cohenPoset_alephOmega_axioms (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem) G) :
    let MG := (M.extend (cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem) hG).carrier
    ContinuumGeAlephOmegaIn MG ∧ ContinuumGtAleph2In MG ∧ PowerContinuumGeAlephOmegaIn MG := by
  have : TransitiveModel M.carrier := M.model
  let poset := cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hccc := cohenPoset_hasCCC (M := M.carrier) (alephOmegaIn_mem (M := M.carrier))
  have hAOeq : alephOmegaIn MG = alephOmegaIn M.carrier := ccc_alephOmegaIn_eq M poset hccc hG
  have hInj : HasInjectionIn MG (alephOmegaIn MG) (TransitiveModel.powersetIn MG ZFSet.omega) := by
    rw [hAOeq]
    exact cohenPoset_hasInjectionIn_powersetIn_omega M alephOmegaIn_mem hG
  have hPowWM : TransitiveModel.powersetIn MG ZFSet.omega ∈ MG :=
    TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  have hGt2 : ContinuumGtAleph2In MG := by
    intro hPow2
    have h3Inj : HasInjectionIn MG (aleph3In MG) (aleph2In MG) :=
      hasInjectionIn_trans (aleph3In_mem (M := MG)) hPowWM (aleph2In_mem (M := MG))
        (hasInjectionIn_trans (aleph3In_mem (M := MG)) (alephOmegaIn_mem (M := MG)) hPowWM
          (hasInjectionIn_of_subset (aleph3In_mem (M := MG)) (alephNatIn_subset_alephOmegaIn 3))
          hInj)
        hPow2
    exact not_hasInjectionIn_cardSuccIn (M := MG) (aleph2In_mem (M := MG)) h3Inj
  have hPowGe : PowerContinuumGeAlephOmegaIn MG :=
    hasInjectionIn_trans (alephOmegaIn_mem (M := MG)) hPowWM
      (TransitiveModel.powersetIn_mem hPowWM) hInj (hasInjectionIn_self_powersetIn hPowWM)
  exact ⟨hInj, hGt2, hPowGe⟩

/-- Model existence for `ℵ_ω ≤ 𝔠`, `ℵ₂ < 𝔠`, and `ℵ_ω ≤ 2^𝔠` (Model 3). -/
theorem exists_ctm_cohen_alephOmega :
    ∃ M : CTM.{u}, ContinuumGeAlephOmegaIn M.carrier ∧ ContinuumGtAleph2In M.carrier ∧
      PowerContinuumGeAlephOmegaIn M.carrier := by
  obtain ⟨M₀⟩ := exists_ctm.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  let poset := cohenPoset M₀.carrier (alephOmegaIn M₀.carrier) alephOmegaIn_mem
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  exact ⟨M₀.extend poset hG, cohenPoset_alephOmega_axioms M₀ hG⟩

/-- Model existence for `ℵ_ω ≤ 𝔠`. -/
theorem exists_ctm_continuumGeAlephOmega : ∃ M : CTM.{u}, ContinuumGeAlephOmegaIn M.carrier :=
  let ⟨M, h, _, _⟩ := exists_ctm_cohen_alephOmega.{u}; ⟨M, h⟩

/-- Model existence for `ℵ₂ < 𝔠`. -/
theorem exists_ctm_continuumGtAleph2 : ∃ M : CTM.{u}, ContinuumGtAleph2In M.carrier :=
  let ⟨M, _, h, _⟩ := exists_ctm_cohen_alephOmega.{u}; ⟨M, h⟩

/-- Model existence for `ℵ_ω ≤ 2^𝔠`. -/
theorem exists_ctm_powerContinuumGeAlephOmega :
    ∃ M : CTM.{u}, PowerContinuumGeAlephOmegaIn M.carrier :=
  let ⟨M, _, _, h⟩ := exists_ctm_cohen_alephOmega.{u}; ⟨M, h⟩

/-! ### Section 2: CCC Maximal-Antichain Nice-Name Bound -/

/-- The set of antichains of `poset` belonging to `M`. -/
def antichainsIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : ZFSet.{u} :=
  ZFSet.sep (fun A => poset.IsAntichain A) (TransitiveModel.powersetIn M poset.P)

theorem mem_antichainsIn {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {A : ZFSet.{u}} :
    A ∈ antichainsIn M poset ↔ A ∈ M ∧ poset.IsAntichain A := by
  unfold antichainsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn poset.P_mem]
  exact ⟨fun ⟨⟨hAM, _⟩, hA⟩ => ⟨hAM, hA⟩, fun ⟨hAM, hA⟩ => ⟨⟨hAM, hA.1⟩, hA⟩⟩

theorem antichainsIn_mem {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M) :
    antichainsIn M poset ∈ M := by
  unfold antichainsIn
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=A, 1=P, 2=le`
      ρ 0 ⊆ ρ 1 ∧ ∀ p ∈ ρ 0, ∀ q ∈ ρ 0, p ≠ q →
        ¬ ∃ r ∈ ρ 1, ZFSet.pair r p ∈ ρ 2 ∧ ZFSet.pair r q ∈ ρ 2) :=
    (PureDelta0.subset 0 1).and (PureDelta0.ball 0 (PureDelta0.ball 1
      ((PureDelta0.eq 1 0).not.imp
        (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 2 5).and (PureDelta0.pair_mem 0 1 5))).not)))
  have hD1 := hRaw.toDefinable1 (M := M) [poset.P, poset.le] (fun x hx => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl
    · exact poset.P_mem
    · exact poset.le_mem)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    rfl) (TransitiveModel.powersetIn_mem poset.P_mem)

/-- Every subset `S ∈ M` of `poset.P` contains a maximal antichain `A ∈ antichainsIn M poset`
(built by transfinite greedy recursion along a well-ordering of `poset.P` inside `M`). -/
theorem exists_max_antichain_in_subset {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {S : ZFSet.{u}} (hSM : S ∈ M) (hSP : S ⊆ poset.P) :
    ∃ A ∈ antichainsIn M poset, A ⊆ S ∧ ∀ p ∈ S, ∃ q ∈ A, poset.Compat p q := by
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice poset.P_mem
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=z, 1=ξ, 2=r, 3=S, 4=e, 5=P, 6=le`
      (∃ η ∈ ρ 1, ∃ B ∈ ran (ρ 2), ZFSet.pair η B ∈ ρ 2 ∧ ρ 0 ∈ B) ∨
      (ρ 0 ∈ ρ 3 ∧ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 4 ∧
        ∀ η ∈ ρ 1, ∀ B ∈ ran (ρ 2), ZFSet.pair η B ∈ ρ 2 → ∀ q ∈ B,
          ¬ ∃ w ∈ ρ 5, ZFSet.pair w (ρ 0) ∈ ρ 6 ∧ ZFSet.pair w q ∈ ρ 6)) :=
    (PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
      (PureDelta0.mem 2 0)))).or
    ((PureDelta0.mem 0 3).and ((PureDelta0.pair_mem 1 0 4).and
      (PureDelta0.ball 1 (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 1 0 4).imp
        (PureDelta0.ball 0 (PureDelta0.bex 8
          ((PureDelta0.pair_mem 0 4 10).and (PureDelta0.pair_mem 0 1 10))).not))))))
  let l := [S, e, poset.P, poset.le]
  have hl : ∀ x ∈ l, x ∈ M := fun x hx => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · exact hSM
    · exact heM
    · exact poset.P_mem
    · exact poset.le_mem
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def hStepRaw hSM l hl
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun ξ r =>
    ZFSet.sep (fun z => (∃ η ∈ ξ, ∃ B ∈ ran r, ZFSet.pair η B ∈ r ∧ z ∈ B) ∨
      (z ∈ S ∧ ZFSet.pair ξ z ∈ e ∧
        ∀ η ∈ ξ, ∀ B ∈ ran r, ZFSet.pair η B ∈ r → ∀ q ∈ B, ¬ poset.Compat z q)) S
  let seq := wfRecGraph G γ
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hγM
  let A := ZFSet.sUnion (ran seq)
  have hAM : A ∈ M := TransitiveModel.sUnion_mem (ran_mem hSeqM)
  have hStageIff : ∀ ξ ∈ γ, ∀ z, z ∈ wfRec G ξ ↔
      (∃ η ∈ ξ, z ∈ wfRec G η) ∨
      (z ∈ S ∧ ZFSet.pair ξ z ∈ e ∧ ∀ η ∈ ξ, ∀ q ∈ wfRec G η, ¬ poset.Compat z q) := by
    intro ξ hξ z; rw [wfRec_eq]; simp only [G, ZFSet.mem_sep]
    constructor
    · rintro ⟨hzS, ⟨η, hηξ, B, _, hηB, hzB⟩ | ⟨_, hξz, hIncomp⟩⟩
      · obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hηB; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact Or.inl ⟨η, hηξ, hzB⟩
      · refine Or.inr ⟨hzS, hξz, fun η hηξ q hq => hIncomp η hηξ (wfRec G η)
          (mem_ran.mpr ⟨η, mem_wfRecGraph.mpr ⟨η, hηξ, rfl⟩⟩)
          (mem_wfRecGraph.mpr ⟨η, hηξ, rfl⟩) q hq⟩
    · rintro (⟨η, hηξ, hzη⟩ | ⟨hzS, hξz, hIncomp⟩)
      · have hzS : z ∈ S := by rw [wfRec_eq] at hzη; exact (ZFSet.mem_sep.mp hzη).1
        exact ⟨hzS, Or.inl ⟨η, hηξ, wfRec G η,
          mem_ran.mpr ⟨η, mem_wfRecGraph.mpr ⟨η, hηξ, rfl⟩⟩,
          mem_wfRecGraph.mpr ⟨η, hηξ, rfl⟩, hzη⟩⟩
      · refine ⟨hzS, Or.inr ⟨hzS, hξz, fun η hηξ B _ hηB q hq => ?_⟩⟩
        obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hηB; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact hIncomp η hηξ q hq
  have hStageAnti : ∀ ξ ∈ γ, ∀ p ∈ wfRec G ξ, ∀ q ∈ wfRec G ξ, p ≠ q → ¬ poset.Compat p q := by
    intro ξ hξ
    refine ZFSet.mem_wf.induction (C := fun ξ => ξ ∈ γ → ∀ p ∈ wfRec G ξ, ∀ q ∈ wfRec G ξ,
      p ≠ q → ¬ poset.Compat p q) ξ (fun ξ ih hξ p hp q hq hne hComp => ?_) hξ
    rcases (hStageIff ξ hξ p).mp hp with ⟨η₁, hη₁, hp₁⟩ | ⟨_, hξp, hIncP⟩ <;>
      rcases (hStageIff ξ hξ q).mp hq with ⟨η₂, hη₂, hq₂⟩ | ⟨_, hξq, hIncQ⟩
    · rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem (hγOrd.isTransitive _ hξ hη₁))
          (hγOrd.mem (hγOrd.isTransitive _ hξ hη₂)) with hlt | heq | hgt
      · exact ih η₂ hη₂ (hγOrd.isTransitive _ hξ hη₂) p
          ((hStageIff η₂ (hγOrd.isTransitive _ hξ hη₂) p).mpr (Or.inl ⟨η₁, hlt, hp₁⟩))
          q hq₂ hne hComp
      · subst heq; exact ih η₁ hη₁ (hγOrd.isTransitive _ hξ hη₁) p hp₁ q hq₂ hne hComp
      · exact ih η₁ hη₁ (hγOrd.isTransitive _ hξ hη₁) p hp₁ q
          ((hStageIff η₁ (hγOrd.isTransitive _ hξ hη₁) q).mpr (Or.inl ⟨η₂, hgt, hq₂⟩)) hne hComp
    · exact hIncQ η₁ hη₁ p hp₁ hComp.symm
    · exact hIncP η₂ hη₂ q hq₂ hComp
    · exact hne ((isFunction_of_isFunc heFunc).2 ξ p q hξp hξq)
  have hAMemIff : ∀ z, z ∈ A ↔ ∃ ξ ∈ γ, z ∈ wfRec G ξ := fun z => by
    simp only [A, ZFSet.mem_sUnion, mem_ran]
    constructor
    · rintro ⟨B, ⟨ξ, hξB⟩, hzB⟩
      obtain ⟨_, hξγ, hp⟩ := mem_wfRecGraph.mp hξB; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨ξ, hξγ, hzB⟩
    · rintro ⟨ξ, hξγ, hz⟩
      exact ⟨wfRec G ξ, ⟨ξ, mem_wfRecGraph.mpr ⟨ξ, hξγ, rfl⟩⟩, hz⟩
  have hASub : A ⊆ S := fun z hz => by
    obtain ⟨ξ, _, hzξ⟩ := (hAMemIff z).mp hz
    rw [wfRec_eq] at hzξ; exact (ZFSet.mem_sep.mp hzξ).1
  have hAAnti : poset.IsAntichain A := by
    refine ⟨fun z hz => hSP (hASub hz), fun p hp q hq hne hComp => ?_⟩
    obtain ⟨ξ₁, hξ₁, hp₁⟩ := (hAMemIff p).mp hp
    obtain ⟨ξ₂, hξ₂, hq₂⟩ := (hAMemIff q).mp hq
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁) (hγOrd.mem hξ₂) with hlt | heq | hgt
    · exact hStageAnti ξ₂ hξ₂ p ((hStageIff ξ₂ hξ₂ p).mpr (Or.inl ⟨ξ₁, hlt, hp₁⟩)) q hq₂ hne hComp
    · subst heq; exact hStageAnti ξ₁ hξ₁ p hp₁ q hq₂ hne hComp
    · exact hStageAnti ξ₁ hξ₁ p hp₁ q ((hStageIff ξ₁ hξ₁ q).mpr (Or.inl ⟨ξ₂, hgt, hq₂⟩)) hne hComp
  refine ⟨A, (mem_antichainsIn poset).mpr ⟨hAM, hAAnti⟩, hASub, fun p hpS => ?_⟩
  obtain ⟨ξ, hξγ, hξp⟩ := heSurj p (hSP hpS)
  by_cases hHit : ∃ η ∈ ξ, ∃ q ∈ wfRec G η, poset.Compat p q
  · obtain ⟨η, hηξ, q, hqη, hComp⟩ := hHit
    exact ⟨q, (hAMemIff q).mpr ⟨η, hγOrd.isTransitive _ hξγ hηξ, hqη⟩, hComp⟩
  · push Not at hHit
    have hpξ : p ∈ wfRec G ξ := (hStageIff ξ hξγ p).mpr (Or.inr ⟨hpS, hξp, hHit⟩)
    exact ⟨p, (hAMemIff p).mpr ⟨ξ, hξγ, hpξ⟩, ForcingPoset.Compat.refl (hSP hpS)⟩

/-- **Nice-Antichain Representation**: for any `poset`-name `τ` in `M : CTM` and any `a ∈ M`,
there exists a function `F : a → antichainsIn M poset` in `M` assigning to each `x ∈ a` a maximal
antichain `apply F x ⊆ { q ∈ P | q ⊩ check x ∈ τ }`, so that for EVERY `M`-generic `H`,
`x ∈ val H τ ↔ ∃ q ∈ apply F x, q ∈ H`. -/
theorem ccc_nice_antichain_map (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {a τ : ZFSet.{u}} (ha : a ∈ M.carrier) (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ) :
    ∃ F ∈ TransitiveModel.funsIn M.carrier a (antichainsIn M.carrier poset),
      (∀ x ∈ a, ∀ q ∈ apply F x, ForcesMem poset q (check poset.one x) τ) ∧
      (∀ x ∈ a, ∀ H : Set ZFSet.{u}, IsGeneric poset H →
        (x ∈ val H τ ↔ ∃ q ∈ apply F x, q ∈ H)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hAntM : antichainsIn M.carrier poset ∈ M.carrier := antichainsIn_mem poset
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hAntM
  -- Definability of `ForcesMem poset q (check poset.one x) τ` in `(q, x)`:
  have hFMDef : Definable2 M.carrier (fun q x => ForcesMem poset q (check poset.one x) τ) := by
    have hCk := definable2_check (M := M.carrier) poset.one_mem
    have hFMτ : Definable2 M.carrier (fun q c => ForcesMem poset q c τ) :=
      ((definable3_forcesMem poset).reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM
        |>.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine (DefinablePred.ex
      ((hCk.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
        (hFMτ.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).of_iff fun ρ hρ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact ⟨fun ⟨c, _, hc, hF⟩ => hc ▸ hF,
      fun hF => ⟨_, check_mem poset.one_mem (hρ 1), rfl, hF⟩⟩
  -- `IsMaxA x A`: `A` is a maximal antichain in `{ p ∈ P | p ⊩ check x ∈ τ }`.
  let IsMaxA (x A : ZFSet.{u}) : Prop :=
    (∀ q ∈ A, ForcesMem poset q (check poset.one x) τ) ∧
    ∀ p ∈ poset.P, ForcesMem poset p (check poset.one x) τ → ∃ q ∈ A, poset.Compat p q
  have hMaxADef : Definable2 M.carrier IsMaxA := by
    have h1 : DefinablePred M.carrier (fun ρ =>
        ∀ q ∈ ρ 1, ForcesMem poset q (check poset.one (ρ 0)) τ) :=
      DefinablePred.ball hTrans 1 (hFMDef.reindex (fun | 0 => 0 | 1 => 1 | n => n))
    have hCompat : Delta0Pred M.carrier (fun ρ => poset.Compat (ρ 1) (ρ 0)) :=
      Delta0Pred.bex_const hTrans poset.P_mem
        ((poset.delta0_le 0 2).and (poset.delta0_le 0 1))
    have h2 : DefinablePred M.carrier (fun ρ =>
        ∀ p ∈ poset.P, ForcesMem poset p (check poset.one (ρ 0)) τ →
          ∃ q ∈ ρ 1, poset.Compat p q) :=
      DefinablePred.ball_const hTrans poset.P_mem
        ((hFMDef.reindex (fun | 0 => 0 | 1 => 1 | n => n)).imp
          (DefinablePred.bex hTrans 2 hCompat.toDefinable))
    exact (h1.and h2).of_iff fun _ _ => Iff.rfl
  -- Pick the `W`-least `A ∈ antichainsIn M poset` with `IsMaxA x A` for each `x ∈ a`.
  let F := ZFSet.sep (fun p => ∃ x ∈ a, ∃ A ∈ antichainsIn M.carrier poset, p = ZFSet.pair x A ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ A ∈ W ∧ IsMaxA x A ∧
        ∀ η ∈ ξ, ∀ A' ∈ antichainsIn M.carrier poset, ZFSet.pair η A' ∈ W → ¬ IsMaxA x A')
    (ZFSet.prod a (antichainsIn M.carrier poset))
  have hFM : F ∈ M.carrier := by
    have hMin : DefinablePred M.carrier (fun ρ =>
        ∀ η ∈ ρ 0, ∀ A' ∈ antichainsIn M.carrier poset, ZFSet.pair η A' ∈ W → ¬ IsMaxA (ρ 2) A') :=
      (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans hAntM
        ((Delta0Pred.pair_mem_const hTrans hNe hWM 1 0).toDefinable.imp
          (hMaxADef.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP : Definable1 M.carrier (fun p => ∃ x ∈ a, ∃ A ∈ antichainsIn M.carrier poset,
        p = ZFSet.pair x A ∧ ∃ ξ ∈ θ, ZFSet.pair ξ A ∈ W ∧ IsMaxA x A ∧
          ∀ η ∈ ξ, ∀ A' ∈ antichainsIn M.carrier poset, ZFSet.pair η A' ∈ W → ¬ IsMaxA x A') :=
      (DefinablePred.bex_const hTrans ha (DefinablePred.bex_const hTrans hAntM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (DefinablePred.bex_const hTrans hθM
            ((Delta0Pred.pair_mem_const hTrans hNe hWM 0 1).toDefinable.and
              ((hMaxADef.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and hMin)))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem ha hAntM)
  have hFFunc : ZFSet.IsFunc a (antichainsIn M.carrier poset) F := by
    refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun x hx => ?_⟩
    have hxM := hTrans ha hx
    let Sx := ZFSet.sep (fun p => ForcesMem poset p (check poset.one x) τ) poset.P
    have hSxM : Sx ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      (((hFMDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).spec hxM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]) poset.P_mem
    obtain ⟨A₀, hA₀Ant, hA₀Sub, hA₀Max⟩ :=
      exists_max_antichain_in_subset poset hSxM ZFSet.sep_subset
    have hA₀IsMax : IsMaxA x A₀ :=
      ⟨fun q hq => (ZFSet.mem_sep.mp (hA₀Sub hq)).2,
       fun p hpP hFp => hA₀Max p (ZFSet.mem_sep.mpr ⟨hpP, hFp⟩)⟩
    obtain ⟨ξ₀, hξ₀θ, hξ₀A₀⟩ := hWSurj A₀ hA₀Ant
    have hne : { ξ | ξ ∈ θ ∧ ∃ A ∈ antichainsIn M.carrier poset,
        ZFSet.pair ξ A ∈ W ∧ IsMaxA x A }.Nonempty := ⟨ξ₀, hξ₀θ, A₀, hA₀Ant, hξ₀A₀, hA₀IsMax⟩
    let ξ := ZFSet.mem_wf.min _ hne
    obtain ⟨hξθ, A, hAAnt, hξA, hAIsMax⟩ := ZFSet.mem_wf.min_mem _ hne
    have hMin : ∀ η ∈ ξ, ∀ A' ∈ antichainsIn M.carrier poset,
        ZFSet.pair η A' ∈ W → ¬ IsMaxA x A' := fun η hη A' hA'Ant hηA' hA'Max =>
      ZFSet.mem_wf.not_lt_min
        { ξ | ξ ∈ θ ∧ ∃ A ∈ antichainsIn M.carrier poset, ZFSet.pair ξ A ∈ W ∧ IsMaxA x A }
        ⟨hθOrd.isTransitive _ hξθ hη, A', hA'Ant, hηA', hA'Max⟩ hη
    refine ⟨A, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hAAnt⟩,
      x, hx, A, hAAnt, rfl, ξ, hξθ, hξA, hAIsMax, hMin⟩, fun A' hA' => ?_⟩
    obtain ⟨_, _, _, _, hA'Ant, hp, ξ', hξ'θ, hξ'A', hA'Max, hMin'⟩ := ZFSet.mem_sep.mp hA'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hξEq : ξ' = ξ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ'θ) (hθOrd.mem hξθ) with hlt | heq | hgt
      · exact (hMin ξ' hlt A' hA'Ant hξ'A' hA'Max).elim
      · exact heq
      · exact (hMin' ξ hgt A hAAnt hξA hAIsMax).elim
    exact (isFunction_of_isFunc hWFunc).2 ξ A' A (hξEq ▸ hξ'A') hξA
  have hFSpec : ∀ x ∈ a, IsMaxA x (apply F x) := fun x hx => by
    have hxF := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hx)
    obtain ⟨_, _, _, _, _, hp, _, _, _, hMax, _⟩ := ZFSet.mem_sep.mp hxF
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hMax
  refine ⟨F, (TransitiveModel.mem_funsIn ha hAntM).mpr ⟨hFM, hFFunc⟩,
    fun x hx => (hFSpec x hx).1, fun x hx H hH => ?_⟩
  have hxM := hTrans ha hx
  have hCkM := check_mem poset.one_mem hxM
  have hCkN := isName_check poset.one_mem_P x
  constructor
  · intro hxVal
    have hCkVal : val H (check poset.one x) ∈ val H τ := by rwa [val_check hH.one_mem]
    obtain ⟨p, hpH, hpF⟩ := (truth_mem hH hCkM hτM hCkN hτName).mp hCkVal
    have hpP := hH.subset hpH
    have hpM := hTrans poset.P_mem hpP
    have hFxM : apply F x ∈ M.carrier := apply_mem hFM hxM
    -- `E = { r ∈ P | (∃ q ∈ apply F x, r ≤ q) ∨ ¬ Compat r p }` is in `M` and dense in `poset`.
    let E := ZFSet.sep (fun r => (∃ q ∈ apply F x, poset.Le r q) ∨ ¬ poset.Compat r p) poset.P
    have hEM : E ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          -- `0=r, 1=Fx, 2=le, 3=P, 4=p`
          (∃ q ∈ ρ 1, ZFSet.pair (ρ 0) q ∈ ρ 2) ∨
          ¬ ∃ s ∈ ρ 3, ZFSet.pair s (ρ 0) ∈ ρ 2 ∧ ZFSet.pair s (ρ 4) ∈ ρ 2) :=
        (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).or
          (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 5 3))).not
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [apply F x, poset.le, poset.P, p]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact hFxM
          · exact poset.le_mem
          · exact poset.P_mem
          · exact hpM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]; rfl) poset.P_mem
    have hEDense : poset.IsDense E := by
      intro t htP
      by_cases hComp : poset.Compat t p
      · obtain ⟨r, hrP, hrt, hrp⟩ := hComp
        obtain ⟨q, hqFx, s, hsP, hsr, hsq⟩ := (hFSpec x hx).2 r hrP (ForcesMem.mono hpF hrp)
        exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, Or.inl ⟨q, hqFx, hsq⟩⟩, hsr.trans hrt⟩
      · exact ⟨t, ZFSet.mem_sep.mpr ⟨htP, Or.inr hComp⟩, poset.le_refl _ htP⟩
    obtain ⟨r, hrH, hrE⟩ := hH.meets_dense E hEM hEDense
    rcases (ZFSet.mem_sep.mp hrE).2 with ⟨q, hqFx, hrq⟩ | hIncomp
    · have hqP : q ∈ poset.P :=
        ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc hx)).2.1 hqFx
      exact ⟨q, hqFx, hH.upward hrH hqP hrq⟩
    · obtain ⟨w, hwH, hwr, hwp⟩ := hH.directed hrH hpH
      exact (hIncomp ⟨w, hH.subset hwH, hwr, hwp⟩).elim
  · rintro ⟨q, hqFx, hqH⟩
    have hF := (hFSpec x hx).1 q hqFx
    have hVal := (truth_mem hH hCkM hτM hCkN hτName).mpr ⟨q, hqH, hF⟩
    rwa [val_check hH.one_mem] at hVal

/-- **CCC Nice-Name Counting Bound**: for any `poset` in `M : CTM`, `M`-generic `G`, and `a ∈ M`,
`𝒫^{M[G]}(a)` injects in `M[G]` into `funsIn M a (antichainsIn M poset)`. -/
theorem ccc_powersetIn_injects_funsIn_antichains (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {a : ZFSet.{u}} (ha : a ∈ M.carrier) :
    let MG := (M.extend poset hG).carrier
    HasInjectionIn MG (TransitiveModel.powersetIn MG a)
      (TransitiveModel.funsIn M.carrier a (antichainsIn M.carrier poset)) := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hAntM := antichainsIn_mem poset
  let Funs := TransitiveModel.funsIn M.carrier a (antichainsIn M.carrier poset)
  have hFunsM : Funs ∈ M.carrier := TransitiveModel.funsIn_mem ha hAntM
  have hFunsMG : Funs ∈ MG := subset_genericExtension poset hG.one_mem hFunsM
  have haMG : a ∈ MG := subset_genericExtension poset hG.one_mem ha
  have hPowMG : TransitiveModel.powersetIn MG a ∈ MG := TransitiveModel.powersetIn_mem haMG
  let Gset := genericSet poset G
  have hGsetMG : Gset ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  -- `evalG : Funs ↠ 𝒫^{MG}(a)` sending `F ↦ { x ∈ a | ∃ q ∈ apply F x, q ∈ Gset }` is in `MG`.
  let evalG := ZFSet.sep (fun p => ∃ F X, p = ZFSet.pair F X ∧ F ∈ Funs ∧
      X ∈ TransitiveModel.powersetIn MG a ∧
      (∀ x ∈ X, x ∈ a ∧ ∃ A ∈ ran F, ZFSet.pair x A ∈ F ∧ ∃ q ∈ A, q ∈ Gset) ∧
      (∀ x ∈ a, (∃ A ∈ ran F, ZFSet.pair x A ∈ F ∧ ∃ q ∈ A, q ∈ Gset) → x ∈ X))
    (ZFSet.prod Funs (TransitiveModel.powersetIn MG a))
  have hevalMG : evalG ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=Funs, 2=Pow, 3=a, 4=Gset`
        ∃ F X, ρ 0 = ZFSet.pair F X ∧ F ∈ ρ 1 ∧ X ∈ ρ 2 ∧
          (∀ x ∈ X, x ∈ ρ 3 ∧ ∃ A ∈ ran F, ZFSet.pair x A ∈ F ∧ ∃ q ∈ A, q ∈ ρ 4) ∧
          (∀ x ∈ ρ 3, (∃ A ∈ ran F, ZFSet.pair x A ∈ F ∧ ∃ q ∈ A, q ∈ ρ 4) → x ∈ X)) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and
          (PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and
            (PureDelta0.bex 0 (PureDelta0.mem 0 9)))))).and
         (PureDelta0.ball 5 ((PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and
            (PureDelta0.bex 0 (PureDelta0.mem 0 9)))).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := MG) [Funs, TransitiveModel.powersetIn MG a, a, Gset]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hFunsMG hPowMG)
  have hSurj : HasSurjectionIn MG Funs (TransitiveModel.powersetIn MG a) := by
    refine ⟨evalG, hevalMG, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun F hF => ?_⟩, fun X hX => ?_⟩
    · have hFMG := TransitiveModel.trans hFunsMG hF
      let X := ZFSet.sep (fun x => ∃ A ∈ ran F, ZFSet.pair x A ∈ F ∧ ∃ q ∈ A, q ∈ Gset) a
      have hXMG : X ∈ MG := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ A ∈ ran (ρ 1), ZFSet.pair (ρ 0) A ∈ ρ 1 ∧ ∃ q ∈ A, q ∈ ρ 2) :=
          PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and
            (PureDelta0.bex 0 (PureDelta0.mem 0 4)))
        have hD1 := hRaw.toDefinable1 (M := MG) [F, Gset] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) haMG
      have hXP : X ∈ TransitiveModel.powersetIn MG a :=
        (TransitiveModel.mem_powersetIn haMG).mpr ⟨hXMG, ZFSet.sep_subset⟩
      refine ⟨X, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hF, hXP⟩, F, X, rfl, hF, hXP,
        fun x hx => ZFSet.mem_sep.mp hx, fun x hx hEx => ZFSet.mem_sep.mpr ⟨hx, hEx⟩⟩,
        fun X' hX' => ?_⟩
      obtain ⟨_, _, _, hp, _, _, h1, h2⟩ := ZFSet.mem_sep.mp hX'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      ext x; rw [ZFSet.mem_sep]
      exact ⟨fun hx' => h1 x hx', fun ⟨hxa, hEx⟩ => h2 x hxa hEx⟩
    · obtain ⟨hXMG, hXa⟩ := (TransitiveModel.mem_powersetIn haMG).mp hX
      obtain ⟨τ, hτM, hτName, rfl⟩ := hXMG
      obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset ha hτM hτName
      have hFFunc := ((TransitiveModel.mem_funsIn ha hAntM).mp hFFuns).2
      refine ⟨F, hFFuns, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hFFuns, hX⟩,
        F, val G τ, rfl, hFFuns, hX, fun x hxVal => ?_, fun x hxa ⟨A, _, hxA, q, hqA, hqGs⟩ => ?_⟩⟩
      · have hxa := hXa hxVal
        obtain ⟨q, hqFx, hqG⟩ := (hFIff x hxa G hG).mp hxVal
        have hxF := pair_apply_mem (isFunction_of_isFunc hFFunc)
          ((dom_eq_of_isFunc hFFunc).symm ▸ hxa)
        exact ⟨hxa, apply F x, mem_ran.mpr ⟨x, hxF⟩, hxF, q, hqFx,
          (mem_genericSet hG.subset).mpr hqG⟩
      · have hAEq : A = apply F x := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hxA).symm
        exact (hFIff x hxa G hG).mpr ⟨q, hAEq ▸ hqA, (mem_genericSet hG.subset).mp hqGs⟩
  exact hasInjectionIn_of_hasSurjectionIn hPowMG hFunsMG hSurj

/-! ### Section 3: Cardinal Arithmetic under `GCH` and Model 2 (`Add(ω, ω₂)` over `L`) -/

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- For every `a ∈ M`, `cardSuccIn M a` injects into `𝒫^M(a)` inside `M`. -/
theorem hasInjectionIn_cardSuccIn_powersetIn {a : ZFSet.{u}} (ha : a ∈ M) :
    HasInjectionIn M (cardSuccIn M a) (TransitiveModel.powersetIn M a) := by
  have hPowM := TransitiveModel.powersetIn_mem ha
  obtain ⟨θ, hθM, hθOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hPowM
  have hNotInj : ¬ HasInjectionIn M θ a := fun hinj => by
    have hPowInj : HasInjectionIn M (TransitiveModel.powersetIn M a) a :=
      hasInjectionIn_trans hPowM hθM ha
        (hasInjectionIn_of_hasSurjectionIn hPowM hθM ⟨e, heM, heFunc, heSurj⟩) hinj
    exact not_hasSurjectionIn_powersetIn ha
      (hasSurjectionIn_of_hasInjectionIn hPowM ha
        ((TransitiveModel.mem_powersetIn ha).mpr
          ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩) hPowInj)
  have hSub : cardSuccIn M a ⊆ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hθOrd (isOrdinal_cardSuccIn ha) with hlt | heq | hgt
    · exact (hNotInj (hasInjectionIn_of_mem_cardSuccIn ha hlt)).elim
    · rw [heq]
    · exact hθOrd.isTransitive _ hgt
  have hInjPow : HasInjectionIn M (cardSuccIn M a) θ :=
    hasInjectionIn_of_subset (cardSuccIn_mem ha) hSub
  -- Invert `e : θ ↠ 𝒫^M(a)`? No: `cardSuccIn M a ⊆ θ`, so `restrict e (cardSuccIn M a)` might not
  -- be injective! Instead, build a bijection `γ ≃ 𝒫^M(a)` via least preimage!
  let h := ZFSet.sep (fun p => ∃ x ξ, p = ZFSet.pair x ξ ∧ x ∈ TransitiveModel.powersetIn M a ∧
      ξ ∈ θ ∧ ZFSet.pair ξ x ∈ e ∧ ∀ η ∈ ξ, ZFSet.pair η x ∉ e)
    (ZFSet.prod (TransitiveModel.powersetIn M a) θ)
  have hhM : h ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ξ, ρ 0 = ZFSet.pair x ξ ∧ x ∈ ρ 1 ∧ ξ ∈ ρ 2 ∧
          ZFSet.pair ξ x ∈ ρ 3 ∧ ∀ η ∈ ξ, ZFSet.pair η x ∉ ρ 3) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.pair_mem 0 1 5).and (PureDelta0.ball 0 (PureDelta0.pair_mem 0 2 6).not))))
    have hD1 := hRaw.toDefinable1 (M := M) [TransitiveModel.powersetIn M a, θ, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hPowM hθM)
  -- Actually even simpler: `ran h ⊆ θ` is well-ordered of order type `γ ≤ θ`, wait: we just
  -- need `¬ HasInjectionIn M (𝒫^M a) a`, and `TransitiveModel.choice` only gives a SURJECTION!
  -- Wait: if `cardSuccIn M a` did NOT inject into `𝒫^M(a)`, then by Mostowski collapse of
  -- `S := ran h ⊆ θ`, `S` collapses to an ordinal `γ` with a BIJECTION `γ ≃ 𝒫^M(a)`!
  -- Let's collapse `S = { ξ ∈ θ | ∀ η ∈ ξ, apply e η ≠ apply e ξ }` — or even simpler:
  -- since `cardSuccIn M a` is a cardinal, use `hasInjectionIn_of_hasSurjectionIn` on a surjection
  -- `𝒫^M(a) ↠ cardSuccIn M a`? No, we need `cardSuccIn M a ↪ 𝒫^M(a)`!
  -- Wait: `h : 𝒫^M(a) ↪ θ` is an INJECTION, so `S := ran h ⊆ θ` has a BIJECTION `h : 𝒫^M(a) ≃ S`!
  -- And the Mostowski collapse `π : S ≃ γ` (an ordinal `γ ∈ M`!) gives a BIJECTION `γ ≃ 𝒫^M(a)`!
  -- By Cantor, `¬ (γ ↪ a)`, so `cardSuccIn M a ⊆ γ`, hence `cardSuccIn M a ↪ γ ≃ 𝒫^M(a)`!!
  have hhInj : IsInjection (TransitiveModel.powersetIn M a) (ran h) h := by
    refine ⟨⟨fun p hp => ?_, fun x hx => ?_⟩, fun x₁ _ x₂ _ ξ _ h1 h2 => ?_⟩
    · obtain ⟨x, hx, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hp⟩⟩
    · obtain ⟨ξ₀, hξ₀θ, hξ₀x⟩ := heSurj x hx
      have hne : { ξ | ξ ∈ θ ∧ ZFSet.pair ξ x ∈ e }.Nonempty := ⟨ξ₀, hξ₀θ, hξ₀x⟩
      let ξ := ZFSet.mem_wf.min _ hne
      obtain ⟨hξθ, hξx⟩ := ZFSet.mem_wf.min_mem _ hne
      have hMin : ∀ η ∈ ξ, ZFSet.pair η x ∉ e := fun η hη hηx =>
        ZFSet.mem_wf.not_lt_min { ξ | ξ ∈ θ ∧ ZFSet.pair ξ x ∈ e }
          ⟨hθOrd.isTransitive _ hξθ hη, hηx⟩ hη
      refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hξθ⟩,
        x, ξ, rfl, hx, hξθ, hξx, hMin⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, hp, _, hξ'θ, hξ'x, hMin'⟩ := ZFSet.mem_sep.mp hξ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ'θ) (hθOrd.mem hξθ) with hlt | heq | hgt
      · exact (hMin ξ' hlt hξ'x).elim
      · exact heq
      · exact (hMin' ξ hgt hξx).elim
    · obtain ⟨_, _, _, hp1, _, _, hξ1, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, hp2, _, _, hξ2, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact (isFunction_of_isFunc heFunc).2 ξ x₁ x₂ hξ1 hξ2
  have hhBij : HasBijectionIn M (TransitiveModel.powersetIn M a) (ran h) :=
    ⟨h, hhM, hhInj, hhInj.1, fun ξ hξ => by
      obtain ⟨x, hxξ⟩ := mem_ran.mp hξ
      exact ⟨x, (ZFSet.pair_mem_prod.mp (hhInj.1.1 hxξ)).1, hxξ⟩⟩
  have hSsub : ran h ⊆ θ := fun ξ hξ => by
    obtain ⟨x, hxξ⟩ := mem_ran.mp hξ
    exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hxξ).1).2
  have hSExt : IsExtensionalIn (ran h) := fun x hx y hy hext => by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem (hSsub hx)) (hθOrd.mem (hSsub hy)) with
      hlt | heq | hgt
    · exact (ZFSet.mem_irrefl x ((hext x hx).mpr hlt)).elim
    · exact heq
    · exact (ZFSet.mem_irrefl y ((hext y hy).mp hgt)).elim
  have hColM := mostowskiCollapseGraph_mem (ran_mem hhM)
  let colG := mostowskiCollapseGraph (ran h)
  let γ := ran colG
  have hγM' : γ ∈ M := ran_mem hColM
  have hColBij : HasBijectionIn M (ran h) γ := by
    refine ⟨colG, hColM, ⟨⟨fun p hp => ?_, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ y _ h1 h2 => ?_⟩,
      ⟨fun p hp => ?_, fun x hx => ?_⟩, fun y hy => ?_⟩
    · obtain ⟨x, hx, rfl⟩ := mem_wfRecGraph.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hp⟩⟩
    · refine ⟨_, mem_wfRecGraph.mpr ⟨x, hx, rfl⟩, fun y hy => ?_⟩
      obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2; obtain ⟨rfl, hEq⟩ := ZFSet.pair_inj.mp hp2
      rw [wfRec_collapseStep_eq (ran h) x₁, wfRec_collapseStep_eq (ran h) x₂] at hEq
      exact mostowskiCollapse_injOn hSExt hx₁ hx₂ hEq
    · obtain ⟨x, hx, rfl⟩ := mem_wfRecGraph.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hp⟩⟩
    · refine ⟨_, mem_wfRecGraph.mpr ⟨x, hx, rfl⟩, fun y hy => ?_⟩
      obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨x, hxy⟩ := mem_ran.mp hy
      obtain ⟨x', hx', hp⟩ := mem_wfRecGraph.mp hxy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨x, hx', hxy⟩
  have hγOrd' : ZFSet.IsOrdinal γ := by
    have hγEq : γ = mostowskiCollapse (ran h) (ran h) := by
      ext y; rw [mem_ran, mem_mostowskiCollapse]
      constructor
      · rintro ⟨x, hxy⟩
        obtain ⟨x', hx', hp⟩ := mem_wfRecGraph.mp hxy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ⟨x, hx', hx', (wfRec_collapseStep_eq (ran h) x).symm⟩
      · rintro ⟨x, hx, _, rfl⟩
        exact ⟨x, (wfRec_collapseStep_eq (ran h) x) ▸ mem_wfRecGraph.mpr ⟨x, hx, rfl⟩⟩
    rw [hγEq]
    refine ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun y hy z hzy => ?_, fun y hy => ?_⟩
    · obtain ⟨x, hx, _, rfl⟩ := mem_mostowskiCollapse.mp hy
      obtain ⟨w, hwS, _, rfl⟩ := mem_mostowskiCollapse.mp hzy
      exact mem_mostowskiCollapse.mpr ⟨w, hwS, hwS, rfl⟩
    · obtain ⟨x, hx, _, rfl⟩ := mem_mostowskiCollapse.mp hy
      refine ZFSet.mem_wf.induction (C := fun x => x ∈ ran h →
          ZFSet.IsOrdinal (mostowskiCollapse (ran h) x)) x (fun x ih hx => ?_) hx
      refine ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun u hu v hvu => ?_, fun u hu => ?_⟩
      · obtain ⟨w, hwS, hwx, rfl⟩ := mem_mostowskiCollapse.mp hu
        obtain ⟨t, htS, htw, rfl⟩ := mem_mostowskiCollapse.mp hvu
        exact mem_mostowskiCollapse.mpr
          ⟨t, htS, (hθOrd.mem (hSsub hx)).isTransitive _ hwx htw, rfl⟩
      · obtain ⟨w, hwS, hwx, rfl⟩ := mem_mostowskiCollapse.mp hu
        exact ih w hwx hwS
  have hPowBijγ : HasBijectionIn M (TransitiveModel.powersetIn M a) γ :=
    hasBijectionIn_trans hPowM (ran_mem hhM) hγM' hhBij hColBij
  have hγBijPow : HasBijectionIn M γ (TransitiveModel.powersetIn M a) :=
    hasBijectionIn_symm hPowM hγM' hPowBijγ
  have hγNotInj : ¬ HasInjectionIn M γ a := fun hinj => by
    have hPowInj := hasInjectionIn_trans hPowM hγM' ha
      (let ⟨f, hfM, hfI, _⟩ := hPowBijγ; ⟨f, hfM, hfI⟩) hinj
    exact not_hasSurjectionIn_powersetIn ha
      (hasSurjectionIn_of_hasInjectionIn hPowM ha
        ((TransitiveModel.mem_powersetIn ha).mpr
          ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩) hPowInj)
  have hSuccSubγ : cardSuccIn M a ⊆ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hγOrd' (isOrdinal_cardSuccIn ha) with hlt | heq | hgt
    · exact (hγNotInj (hasInjectionIn_of_mem_cardSuccIn ha hlt)).elim
    · rw [heq]
    · exact hγOrd'.isTransitive _ hgt
  exact hasInjectionIn_trans (cardSuccIn_mem ha) hγM' hPowM
    (hasInjectionIn_of_subset (cardSuccIn_mem ha) hSuccSubγ)
    (let ⟨f, hfM, hfI, _⟩ := hγBijPow; ⟨f, hfM, hfI⟩)

/-- An injection `a ↪ b` in `M` induces an injection `𝒫^M(a) ↪ 𝒫^M(b)` in `M` (via direct image). -/
theorem hasInjectionIn_powersetIn_of_hasInjectionIn {a b : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hinj : HasInjectionIn M a b) :
    HasInjectionIn M (TransitiveModel.powersetIn M a) (TransitiveModel.powersetIn M b) := by
  obtain ⟨f, hfM, hfInj⟩ := hinj
  have hPowA := TransitiveModel.powersetIn_mem ha
  have hPowB := TransitiveModel.powersetIn_mem hb
  let g := ZFSet.sep (fun p => ∃ X Y, p = ZFSet.pair X Y ∧ X ∈ TransitiveModel.powersetIn M a ∧
      Y ∈ TransitiveModel.powersetIn M b ∧
      (∀ y ∈ Y, ∃ x ∈ X, ZFSet.pair x y ∈ f) ∧ (∀ x ∈ X, ∀ y ∈ b, ZFSet.pair x y ∈ f → y ∈ Y))
    (ZFSet.prod (TransitiveModel.powersetIn M a) (TransitiveModel.powersetIn M b))
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=PA, 2=PB, 3=f, 4=b`
        ∃ X Y, ρ 0 = ZFSet.pair X Y ∧ X ∈ ρ 1 ∧ Y ∈ ρ 2 ∧
          (∀ y ∈ Y, ∃ x ∈ X, ZFSet.pair x y ∈ ρ 3) ∧
          (∀ x ∈ X, ∀ y ∈ ρ 4, ZFSet.pair x y ∈ ρ 3 → y ∈ Y)) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 7))).and
         (PureDelta0.ball 1 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 7).imp
           (PureDelta0.mem 0 2)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.powersetIn M a, TransitiveModel.powersetIn M b, f, b] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hPowA hPowB)
  refine ⟨g, hgM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun X hX => ?_⟩,
    fun X₁ hX₁ X₂ hX₂ Y _ h1 h2 => ?_⟩
  · have hXM := TransitiveModel.trans hPowA hX
    let Y := ZFSet.sep (fun y => ∃ x ∈ X, ZFSet.pair x y ∈ f) b
    have hYM : Y ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ x ∈ ρ 1, ZFSet.pair x (ρ 0) ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
      have hD1 := hRaw.toDefinable1 (M := M) [X, f] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hb
    have hYP : Y ∈ TransitiveModel.powersetIn M b :=
      (TransitiveModel.mem_powersetIn hb).mpr ⟨hYM, ZFSet.sep_subset⟩
    refine ⟨Y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hX, hYP⟩, X, Y, rfl, hX, hYP,
      fun y hy => (ZFSet.mem_sep.mp hy).2, fun x hx y hy hxy => ZFSet.mem_sep.mpr ⟨hy, x, hx, hxy⟩⟩,
      fun Y' hY' => ?_⟩
    obtain ⟨_, _, _, hp, _, hY'P, h1, h2⟩ := ZFSet.mem_sep.mp hY'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    ext y; rw [ZFSet.mem_sep]
    exact ⟨fun hy' => ⟨((TransitiveModel.mem_powersetIn hb).mp hY'P).2 hy', h1 y hy'⟩,
      fun ⟨hyb, x, hx, hxy⟩ => h2 x hx y hyb hxy⟩
  · obtain ⟨_, _, _, hp1, _, _, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, _, _, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hX1a := ((TransitiveModel.mem_powersetIn ha).mp hX₁).2
    have hX2a := ((TransitiveModel.mem_powersetIn ha).mp hX₂).2
    ext x; constructor
    · intro hx1
      obtain ⟨y, hxy, _⟩ := hfInj.1.2 x (hX1a hx1)
      have hyb := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxy)).2
      obtain ⟨x', hx'2, hx'y⟩ := h2a y (h1b x hx1 y hyb hxy)
      exact (hfInj.2 x (hX1a hx1) x' (hX2a hx'2) y hyb hxy hx'y) ▸ hx'2
    · intro hx2
      obtain ⟨y, hxy, _⟩ := hfInj.1.2 x (hX2a hx2)
      have hyb := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxy)).2
      obtain ⟨x', hx'1, hx'y⟩ := h1a y (h2b x hx2 y hyb hxy)
      exact (hfInj.2 x (hX2a hx2) x' (hX1a hx'1) y hyb hxy hx'y) ▸ hx'1

/-- Postcomposition with an injection `b ↪ c` gives `funsIn M a b ↪ funsIn M a c` in `M`. -/
theorem hasInjectionIn_funsIn_of_codomain {a b c : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M) (hinj : HasInjectionIn M b c) :
    HasInjectionIn M (TransitiveModel.funsIn M a b) (TransitiveModel.funsIn M a c) := by
  obtain ⟨e, heM, heInj⟩ := hinj
  have hFab := TransitiveModel.funsIn_mem ha hb
  have hFac := TransitiveModel.funsIn_mem ha hc
  let Φ := ZFSet.sep (fun p => ∃ f g, p = ZFSet.pair f g ∧ f ∈ TransitiveModel.funsIn M a b ∧
      g ∈ TransitiveModel.funsIn M a c ∧
      ∀ x ∈ a, ∀ y ∈ b, ZFSet.pair x y ∈ f → ∀ z ∈ c, ZFSet.pair y z ∈ e → ZFSet.pair x z ∈ g)
    (ZFSet.prod (TransitiveModel.funsIn M a b) (TransitiveModel.funsIn M a c))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=Fab, 2=Fac, 3=a, 4=b, 5=c, 6=e`
        ∃ f g, ρ 0 = ZFSet.pair f g ∧ f ∈ ρ 1 ∧ g ∈ ρ 2 ∧
          ∀ x ∈ ρ 3, ∀ y ∈ ρ 4, ZFSet.pair x y ∈ f →
            ∀ z ∈ ρ 5, ZFSet.pair y z ∈ ρ 6 → ZFSet.pair x z ∈ g) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        (PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 3).imp
          (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 11).imp (PureDelta0.pair_mem 2 0 3))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M a b, TransitiveModel.funsIn M a c, a, b, c, e] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hFab hFac)
  refine ⟨Φ, hΦM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun f hf => ?_⟩,
    fun f₁ hf₁ f₂ hf₂ g _ h1 h2 => ?_⟩
  · obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn ha hb).mp hf
    let g := compFunc a b c f e
    have hgM : g ∈ M := compFunc_mem ha hb hc hfM heM
    have hgFunc : ZFSet.IsFunc a c g := isFunc_compFunc hfFunc heInj.1
    have hgFac : g ∈ TransitiveModel.funsIn M a c :=
      (TransitiveModel.mem_funsIn ha hc).mpr ⟨hgM, hgFunc⟩
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hgFac⟩, f, g, rfl, hf, hgFac,
      fun x hx y hy hxy z hz hyz => pair_mem_compFunc.mpr ⟨hx, hz, y, hy, hxy, hyz⟩⟩,
      fun g' hg' => ?_⟩
    obtain ⟨_, _, _, hp, _, hg'Fac, hComp⟩ := ZFSet.mem_sep.mp hg'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hg'Func := ((TransitiveModel.mem_funsIn ha hc).mp hg'Fac).2
    ext u; constructor
    · intro hu
      obtain ⟨x, hx, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hg'Func.1 hu)
      obtain ⟨y, hxy, _⟩ := hfFunc.2 x hx
      have hyb := (ZFSet.pair_mem_prod.mp (hfFunc.1 hxy)).2
      obtain ⟨z', hyz', _⟩ := heInj.1.2 y hyb
      have hz'c := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyz')).2
      have hxz' := hComp x hx y hyb hxy z' hz'c hyz'
      have hzeq := (isFunction_of_isFunc hg'Func).2 x z z' hu hxz'
      exact hzeq ▸ pair_mem_compFunc.mpr ⟨hx, hz'c, y, hyb, hxy, hyz'⟩
    · intro hu
      obtain ⟨x, hx, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hu)
      obtain ⟨_, _, y, hy, hxy, hyz⟩ := pair_mem_compFunc.mp hu
      exact hComp x hx y hy hxy z hz hyz
  · obtain ⟨_, _, _, hp1, _, hgFac, hC1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, _, _, hC2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hf1F := ((TransitiveModel.mem_funsIn ha hb).mp hf₁).2
    have hf2F := ((TransitiveModel.mem_funsIn ha hb).mp hf₂).2
    have hgF := ((TransitiveModel.mem_funsIn ha hc).mp hgFac).2
    ext u; constructor
    · intro hu
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf1F.1 hu)
      obtain ⟨y₂, hxy2, _⟩ := hf2F.2 x hx
      have hy₂b := (ZFSet.pair_mem_prod.mp (hf2F.1 hxy2)).2
      obtain ⟨z₁, hyz1, _⟩ := heInj.1.2 y hy
      have hz1c := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyz1)).2
      obtain ⟨z₂, hyz2, _⟩ := heInj.1.2 y₂ hy₂b
      have hz2c := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyz2)).2
      have hzeq := (isFunction_of_isFunc hgF).2 x z₁ z₂
        (hC1 x hx y hy hu z₁ hz1c hyz1) (hC2 x hx y₂ hy₂b hxy2 z₂ hz2c hyz2)
      have hyeq := heInj.2 y hy y₂ hy₂b z₂ hz2c (hzeq ▸ hyz1) hyz2
      exact hyeq ▸ hxy2
    · intro hu
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf2F.1 hu)
      obtain ⟨y₁, hxy1, _⟩ := hf1F.2 x hx
      have hy₁b := (ZFSet.pair_mem_prod.mp (hf1F.1 hxy1)).2
      obtain ⟨z₁, hyz1, _⟩ := heInj.1.2 y₁ hy₁b
      have hz1c := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyz1)).2
      obtain ⟨z₂, hyz2, _⟩ := heInj.1.2 y hy
      have hz2c := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyz2)).2
      have hzeq := (isFunction_of_isFunc hgF).2 x z₁ z₂
        (hC1 x hx y₁ hy₁b hxy1 z₁ hz1c hyz1) (hC2 x hx y hy hu z₂ hz2c hyz2)
      have hyeq := heInj.2 y₁ hy₁b y hy z₂ hz2c (hzeq ▸ hyz1) hyz2
      exact hyeq ▸ hxy1

/-- Currying injection `funsIn M a (𝒫^M(b)) ↪ 𝒫^M(a × b)` inside `M`. -/
theorem hasInjectionIn_funsIn_powersetIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    HasInjectionIn M (TransitiveModel.funsIn M a (TransitiveModel.powersetIn M b))
      (TransitiveModel.powersetIn M (ZFSet.prod a b)) := by
  have hPowB := TransitiveModel.powersetIn_mem hb
  have hFunsM := TransitiveModel.funsIn_mem ha hPowB
  have hProdM := TransitiveModel.prod_mem ha hb
  have hPowProd := TransitiveModel.powersetIn_mem hProdM
  let Φ := ZFSet.sep (fun p => ∃ f S, p = ZFSet.pair f S ∧
      f ∈ TransitiveModel.funsIn M a (TransitiveModel.powersetIn M b) ∧
      S ∈ TransitiveModel.powersetIn M (ZFSet.prod a b) ∧
      (∀ z ∈ S, ∃ x y, z = ZFSet.pair x y ∧ ∃ B ∈ ran f, ZFSet.pair x B ∈ f ∧ y ∈ B) ∧
      (∀ x ∈ a, ∀ B ∈ ran f, ZFSet.pair x B ∈ f → ∀ y ∈ B, ZFSet.pair x y ∈ S))
    (ZFSet.prod (TransitiveModel.funsIn M a (TransitiveModel.powersetIn M b))
      (TransitiveModel.powersetIn M (ZFSet.prod a b)))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=Funs, 2=PowProd, 3=a`
        ∃ f S, ρ 0 = ZFSet.pair f S ∧ f ∈ ρ 1 ∧ S ∈ ρ 2 ∧
          (∀ z ∈ S, ∃ x y, z = ZFSet.pair x y ∧ ∃ B ∈ ran f, ZFSet.pair x B ∈ f ∧ y ∈ B) ∧
          (∀ x ∈ ρ 3, ∀ B ∈ ran f, ZFSet.pair x B ∈ f → ∀ y ∈ B, ZFSet.pair x y ∈ S)) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.ball 0 (PureDelta0.bex_pair 0
          (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 2 0 5).and (PureDelta0.mem 1 0))))).and
         (PureDelta0.ball 5 (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 1 0 3).imp
           (PureDelta0.ball 0 (PureDelta0.pair_mem 2 0 3))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M a (TransitiveModel.powersetIn M b),
       TransitiveModel.powersetIn M (ZFSet.prod a b), a] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hFunsM hPowProd)
  refine ⟨Φ, hΦM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun f hf => ?_⟩,
    fun f₁ hf₁ f₂ hf₂ S _ h1 h2 => ?_⟩
  · obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn ha hPowB).mp hf
    let S := ZFSet.sep (fun z => ∃ x y, z = ZFSet.pair x y ∧
      ∃ B ∈ ran f, ZFSet.pair x B ∈ f ∧ y ∈ B) (ZFSet.prod a b)
    have hSM : S ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x y, ρ 0 = ZFSet.pair x y ∧ ∃ B ∈ ran (ρ 1), ZFSet.pair x B ∈ ρ 1 ∧ y ∈ B) :=
        PureDelta0.bex_pair 0 (PureDelta0.bex_ran 3
          ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.mem 1 0)))
      have hD1 := hRaw.toDefinable1 (M := M) [f] (by simp [hfM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hProdM
    have hSP : S ∈ TransitiveModel.powersetIn M (ZFSet.prod a b) :=
      (TransitiveModel.mem_powersetIn hProdM).mpr ⟨hSM, ZFSet.sep_subset⟩
    refine ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hSP⟩, f, S, rfl, hf, hSP,
      fun z hz => (ZFSet.mem_sep.mp hz).2, fun x hx B hBran hxB y hyB => ?_⟩, fun S' hS' => ?_⟩
    · have hBP := (ZFSet.pair_mem_prod.mp (hfFunc.1 hxB)).2
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hx, ((TransitiveModel.mem_powersetIn hb).mp hBP).2 hyB⟩, x, y, rfl, B, hBran, hxB, hyB⟩
    · obtain ⟨_, _, _, hp, _, hS'P, h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      ext z; rw [ZFSet.mem_sep]
      refine ⟨fun hz' => ⟨((TransitiveModel.mem_powersetIn hProdM).mp hS'P).2 hz', h1 z hz'⟩,
        fun ⟨hzab, x, y, hzeq, B, hBran, hxB, hyB⟩ => hzeq ▸
          h2 x (ZFSet.pair_mem_prod.mp (hzeq ▸ hzab)).1 B hBran hxB y hyB⟩
  · obtain ⟨_, _, _, hp1, _, _, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, _, _, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hf1F := ((TransitiveModel.mem_funsIn ha hPowB).mp hf₁).2
    have hf2F := ((TransitiveModel.mem_funsIn ha hPowB).mp hf₂).2
    ext u
    have hEqApp : ∀ x ∈ a, apply f₁ x = apply f₂ x := fun x hx => by
      have hx1 := pair_apply_mem (isFunction_of_isFunc hf1F) ((dom_eq_of_isFunc hf1F).symm ▸ hx)
      have hx2 := pair_apply_mem (isFunction_of_isFunc hf2F) ((dom_eq_of_isFunc hf2F).symm ▸ hx)
      ext y; constructor
      · intro hy
        obtain ⟨x', y', hp, B, _, hx'B, hy'B⟩ := h2a _ (h1b x hx _ (mem_ran.mpr ⟨x, hx1⟩) hx1 y hy)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ((isFunction_of_isFunc hf2F).2 x B _ hx'B hx2) ▸ hy'B
      · intro hy
        obtain ⟨x', y', hp, B, _, hx'B, hy'B⟩ := h1a _ (h2b x hx _ (mem_ran.mpr ⟨x, hx2⟩) hx2 y hy)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ((isFunction_of_isFunc hf1F).2 x B _ hx'B hx1) ▸ hy'B
    constructor
    · intro hu
      obtain ⟨x, hx, B, _, rfl⟩ := ZFSet.mem_prod.mp (hf1F.1 hu)
      have hBeq := (apply_eq_of_mem (isFunction_of_isFunc hf1F) hu).symm.trans (hEqApp x hx)
      exact hBeq ▸ pair_apply_mem (isFunction_of_isFunc hf2F) ((dom_eq_of_isFunc hf2F).symm ▸ hx)
    · intro hu
      obtain ⟨x, hx, B, _, rfl⟩ := ZFSet.mem_prod.mp (hf2F.1 hu)
      have hBeq := (apply_eq_of_mem (isFunction_of_isFunc hf2F) hu).symm.trans (hEqApp x hx).symm
      exact hBeq ▸ pair_apply_mem (isFunction_of_isFunc hf1F) ((dom_eq_of_isFunc hf1F).symm ▸ hx)

/-- `finSeqs A ∈ M` for any `A ∈ M` in any `[TransitiveModel M]`. -/
theorem finSeqs_mem_of_mem {A : ZFSet.{u}} (hAM : A ∈ M) : finSeqs A ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowM := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hW hAM)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ n ∈ ρ 1, ZFSet.IsFunc n (ρ 2) (ρ 0)) :=
    PureDelta0.bex 1 (PureDelta0.isFunc 0 3 1)
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, A] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  have hMemOfFunc : ∀ m : ℕ, ∀ s, ZFSet.IsFunc (zfNat.{u} m) A s → s ∈ M := by
    intro m; induction m with
    | zero =>
      intro s hF
      have hs0 : s = ∅ := by
        ext p; simp only [ZFSet.notMem_empty, iff_false]; intro hp
        obtain ⟨k, hk, _, _, _⟩ := ZFSet.mem_prod.mp (hF.1 hp)
        exact ZFSet.notMem_empty k hk
      exact hs0 ▸ TransitiveModel.empty_mem M
    | succ m ih =>
      intro s hF
      let s' := ZFSet.sep (fun p => ∃ k ∈ zfNat.{u} m, ∃ a ∈ A, p = ZFSet.pair k a) s
      have hs'F : ZFSet.IsFunc (zfNat.{u} m) A s' := by
        refine ⟨fun p hp => ?_, fun k hk => ?_⟩
        · obtain ⟨_, k, hk, a, ha, rfl⟩ := ZFSet.mem_sep.mp hp
          exact ZFSet.pair_mem_prod.mpr ⟨hk, ha⟩
        · obtain ⟨a, hka, hU⟩ := hF.2 k (ZFSet.mem_insert_of_mem _ hk)
          have haA := (ZFSet.pair_mem_prod.mp (hF.1 hka)).2
          exact ⟨a, ZFSet.mem_sep.mpr ⟨hka, k, hk, a, haA, rfl⟩,
            fun a' ha' => hU a' (ZFSet.mem_sep.mp ha').1⟩
      obtain ⟨am, hma, _⟩ := hF.2 (zfNat.{u} m) (ZFSet.mem_insert _ _)
      have hamA := (ZFSet.pair_mem_prod.mp (hF.1 hma)).2
      have hsEq : s = insert (ZFSet.pair (zfNat.{u} m) am) s' := by
        ext p; rw [ZFSet.mem_insert_iff, ZFSet.mem_sep]
        constructor
        · intro hp
          obtain ⟨k, hk, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
          rcases ZFSet.mem_insert_iff.mp hk with rfl | hkm
          · left; rw [(isFunction_of_isFunc hF).2 _ a am hp hma]
          · right; exact ⟨hp, k, hkm, a, ha, rfl⟩
        · rintro (rfl | ⟨hp, _⟩)
          · exact hma
          · exact hp
      rw [hsEq]
      exact TransitiveModel.insert_mem
        (TransitiveModel.pair_mem (TransitiveModel.trans hW (zfNat_mem_omega m))
          (TransitiveModel.trans hAM hamA)) (ih s' hs'F)
  have hEq : finSeqs A = ZFSet.sep (fun s => ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n A s)
      (TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega.{u} A)) := by
    ext s; rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hW hAM)]
    constructor
    · intro hs
      obtain ⟨n, hn, hF⟩ := mem_finSeqs.mp hs
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨⟨hMemOfFunc m s hF, fun p hp => by
        obtain ⟨k, hk, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
        exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn hk, ha⟩⟩,
        zfNat m, hn, hF⟩
    · rintro ⟨_, n, hn, hF⟩; exact mem_finSeqs.mpr ⟨n, hn, hF⟩
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]) hPowM

/-- An injection `B ↪ κ` in `M` induces an injection `finSeqs B ↪ finSeqs κ` in `M`. -/
theorem hasInjectionIn_finSeqs_map {B κ : ZFSet.{u}} (hBM : B ∈ M) (hκM : κ ∈ M)
    (hBInj : HasInjectionIn M B κ) :
    HasInjectionIn M (finSeqs B) (finSeqs κ) := by
  have hFB := finSeqs_mem_of_mem hBM
  have hFκ := finSeqs_mem_of_mem hκM
  obtain ⟨e, heM, heInj⟩ := hBInj
  let Ψ := ZFSet.sep (fun pr => ∃ s t, pr = ZFSet.pair s t ∧ s ∈ finSeqs B ∧ t ∈ finSeqs κ ∧
      dom s = dom t ∧ ∀ i ∈ dom s, ∀ x ∈ B, ZFSet.pair i x ∈ s →
        ∀ y ∈ κ, ZFSet.pair x y ∈ e → ZFSet.pair i y ∈ t)
    (ZFSet.prod (finSeqs B) (finSeqs κ))
  have hΨM : Ψ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s t, ρ 0 = ZFSet.pair s t ∧ s ∈ ρ 1 ∧ t ∈ ρ 2 ∧
          (∀ i ∈ dom s, i ∈ dom t) ∧ (∀ i ∈ dom t, i ∈ dom s) ∧
          ∀ i ∈ dom s, ∀ x ∈ ρ 3, ZFSet.pair i x ∈ s →
            ∀ y ∈ ρ 4, ZFSet.pair x y ∈ ρ 5 → ZFSet.pair i y ∈ t) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.ball_dom 1 (PureDelta0.mem_dom 0 1)).and
         ((PureDelta0.ball_dom 0 (PureDelta0.mem_dom 0 2)).and
          (PureDelta0.ball_dom 1 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 3).imp
            (PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 10).imp
              (PureDelta0.pair_mem 2 0 3))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs B, finSeqs κ, B, κ, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun s => exists_congr fun t => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ =>
        ⟨fun ⟨h1, h2, h3⟩ => ⟨ZFSet.ext fun i => ⟨h1 i, h2 i⟩, h3⟩,
         fun ⟨heq, h3⟩ => ⟨fun _ hi => heq ▸ hi, fun _ hi => heq.symm ▸ hi, h3⟩⟩)
      (TransitiveModel.prod_mem hFB hFκ)
  refine ⟨Ψ, hΨM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun s hs => ?_⟩,
    fun s₁ hs₁ s₂ hs₂ t _ h1 h2 => ?_⟩
  · obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
    let t := compFunc n B κ s e
    have htF : ZFSet.IsFunc n κ t := isFunc_compFunc hsF heInj.1
    have htIn : t ∈ finSeqs κ := mem_finSeqs.mpr ⟨n, hnW, htF⟩
    have hDomS := dom_eq_of_isFunc hsF
    have hDomT := dom_eq_of_isFunc htF
    refine ⟨t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, htIn⟩,
      s, t, rfl, hs, htIn, hDomS.trans hDomT.symm, fun i hi x hx hix y hy hxy =>
        pair_mem_compFunc.mpr ⟨hDomS ▸ hi, hy, x, hx, hix, hxy⟩⟩, fun t' ht' => ?_⟩
    obtain ⟨_, _, _, hp, _, ht'In, hDomEq, hComp⟩ := ZFSet.mem_sep.mp ht'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨n', _, ht'F⟩ := mem_finSeqs.mp ht'In
    have hnEq : n' = n := (dom_eq_of_isFunc ht'F).symm.trans (hDomEq.symm.trans hDomS)
    subst hnEq
    ext u; constructor
    · intro hu
      obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ht'F.1 hu)
      obtain ⟨x, hix, _⟩ := hsF.2 i hi
      have hxB := (ZFSet.pair_mem_prod.mp (hsF.1 hix)).2
      obtain ⟨y', hxy', _⟩ := heInj.1.2 x hxB
      have hy'κ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy')).2
      have hiy' := hComp i (hDomS.symm ▸ hi) x hxB hix y' hy'κ hxy'
      rw [(isFunction_of_isFunc ht'F).2 i y y' hu hiy']
      exact pair_mem_compFunc.mpr ⟨hi, hy'κ, x, hxB, hix, hxy'⟩
    · intro hu
      obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hu)
      obtain ⟨_, _, x, hx, hix, hxy⟩ := pair_mem_compFunc.mp hu
      exact hComp i (hDomS.symm ▸ hi) x hx hix y hy hxy
  · obtain ⟨_, _, _, hp1, _, htIn, hD1, hC1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, _, _, hD2, hC2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨n1, _, hs1F⟩ := mem_finSeqs.mp hs₁
    obtain ⟨n2, _, hs2F⟩ := mem_finSeqs.mp hs₂
    obtain ⟨nt, _, htF⟩ := mem_finSeqs.mp htIn
    have hn1 : n1 = nt := (dom_eq_of_isFunc hs1F).symm.trans (hD1.trans (dom_eq_of_isFunc htF))
    have hn2 : n2 = nt := (dom_eq_of_isFunc hs2F).symm.trans (hD2.trans (dom_eq_of_isFunc htF))
    subst hn1; subst hn2
    ext u; constructor
    · intro hu
      obtain ⟨i, hi, x₁, hx₁, rfl⟩ := ZFSet.mem_prod.mp (hs1F.1 hu)
      obtain ⟨x₂, hix₂, _⟩ := hs2F.2 i hi
      have hx₂ := (ZFSet.pair_mem_prod.mp (hs2F.1 hix₂)).2
      obtain ⟨y₁, hxy₁, _⟩ := heInj.1.2 x₁ hx₁
      have hy₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy₁)).2
      obtain ⟨y₂, hxy₂, _⟩ := heInj.1.2 x₂ hx₂
      have hy₂ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy₂)).2
      have hyeq := (isFunction_of_isFunc htF).2 i y₁ y₂
        (hC1 i ((dom_eq_of_isFunc hs1F).symm ▸ hi) x₁ hx₁ hu y₁ hy₁ hxy₁)
        (hC2 i ((dom_eq_of_isFunc hs2F).symm ▸ hi) x₂ hx₂ hix₂ y₂ hy₂ hxy₂)
      have hxeq := heInj.2 x₁ hx₁ x₂ hx₂ y₂ hy₂ (hyeq ▸ hxy₁) hxy₂
      exact hxeq ▸ hix₂
    · intro hu
      obtain ⟨i, hi, x₂, hx₂, rfl⟩ := ZFSet.mem_prod.mp (hs2F.1 hu)
      obtain ⟨x₁, hix₁, _⟩ := hs1F.2 i hi
      have hx₁ := (ZFSet.pair_mem_prod.mp (hs1F.1 hix₁)).2
      obtain ⟨y₁, hxy₁, _⟩ := heInj.1.2 x₁ hx₁
      have hy₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy₁)).2
      obtain ⟨y₂, hxy₂, _⟩ := heInj.1.2 x₂ hx₂
      have hy₂ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy₂)).2
      have hyeq := (isFunction_of_isFunc htF).2 i y₁ y₂
        (hC1 i ((dom_eq_of_isFunc hs1F).symm ▸ hi) x₁ hx₁ hix₁ y₁ hy₁ hxy₁)
        (hC2 i ((dom_eq_of_isFunc hs2F).symm ▸ hi) x₂ hx₂ hu y₂ hy₂ hxy₂)
      have hxeq := heInj.2 x₁ hx₁ x₂ hx₂ y₂ hy₂ (hyeq ▸ hxy₁) hxy₂
      exact hxeq ▸ hix₁

/-- Any Cohen forcing poset `Add(ω, κ)` for an infinite cardinal `κ ∈ M` injects into `κ` in `M`. -/
theorem hasInjectionIn_cohenPoset_card {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) :
    HasInjectionIn M (cohenPoset M κ hκM).P κ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  let B := ZFSet.prod (ZFSet.prod κ ZFSet.omega.{u}) (zfNat.{u} 2)
  have hBM : B ∈ M := TransitiveModel.prod_mem (TransitiveModel.prod_mem hκM hW) h2M
  have hPM := (cohenPoset M κ hκM).P_mem
  have hFB := finSeqs_mem_of_mem hBM
  have hFκ := finSeqs_mem_of_mem hκM
  -- Step 1: `finSeqs B` surjects onto `poset.P` via `s ↦ if ran s ∈ poset.P then ran s else ∅`.
  let Φ := ZFSet.sep (fun pr => ∃ s p, pr = ZFSet.pair s p ∧ s ∈ finSeqs B ∧
      p ∈ (cohenPoset M κ hκM).P ∧
      ((ran s ∈ (cohenPoset M κ hκM).P ∧ p = ran s) ∨
       (ran s ∉ (cohenPoset M κ hκM).P ∧ p = ∅)))
    (ZFSet.prod (finSeqs B) (cohenPoset M κ hκM).P)
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=FB, 2=P`
        ∃ s p, ρ 0 = ZFSet.pair s p ∧ s ∈ ρ 1 ∧ p ∈ ρ 2 ∧
          ((∃ r ∈ ρ 2, (∀ z ∈ r, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ r) ∧ p = r) ∨
           ((∀ r ∈ ρ 2, ¬ ((∀ z ∈ r, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ r))) ∧ p = ∅))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.bex 4 ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          ((PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).and (PureDelta0.eq 1 0)))).or
         ((PureDelta0.ball 4 (((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1))).not)).and (PureDelta0.isEmpty 0)))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs B, (cohenPoset M κ hκM).P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun s => exists_congr fun p => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ => ?_
      have hEqRan : ∀ r, ((∀ z ∈ r, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ r)) ↔ r = ran s := fun r =>
        ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => ⟨h1 z, h2 z⟩,
         fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩
      exact or_congr
        ⟨fun ⟨r, hrP, h1, h2, hpr⟩ => by rw [hpr, ← (hEqRan r).mp ⟨h1, h2⟩]; exact ⟨hrP, rfl⟩,
         fun ⟨hrP, hpr⟩ => ⟨ran s, hrP, fun _ h => h, fun _ h => h, hpr⟩⟩
        (and_congr_left fun _ =>
          ⟨fun hall hrP => hall (ran s) hrP ⟨fun _ h => h, fun _ h => h⟩,
           fun hnot r hrP hiff => hnot ((hEqRan r).mp hiff ▸ hrP)⟩))
      (TransitiveModel.prod_mem hFB hPM)
  have hSurj : HasSurjectionIn M (finSeqs B) (cohenPoset M κ hκM).P := by
    refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun s hs => ?_⟩, fun p hp => ?_⟩
    · by_cases hrP : ran s ∈ (cohenPoset M κ hκM).P
      · refine ⟨ran s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hrP⟩,
          s, ran s, rfl, hs, hrP, Or.inl ⟨hrP, rfl⟩⟩, fun p' hp' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨_, rfl⟩ | ⟨hno, _⟩⟩ := ZFSet.mem_sep.mp hp'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hno hrP).elim
      · have h0P := (cohenPoset M κ hκM).one_mem_P
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, h0P⟩,
          s, ∅, rfl, hs, h0P, Or.inr ⟨hrP, rfl⟩⟩, fun p' hp' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨hyes, _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hp'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hrP hyes).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨hpM, hpSub, hpFn, k, f, hfM, hfI, hfS⟩ := (mem_cohenPoset_P hκM).mp hp
      let s := compFunc (zfNat.{u} k) (dom p) B f
        (ZFSet.sep (fun q => ∃ x y, q = ZFSet.pair x y ∧ ∃ v, y = ZFSet.pair x v ∧ y ∈ p)
          (ZFSet.prod (dom p) B))
      have hEvalM : ZFSet.sep (fun q => ∃ x y, q = ZFSet.pair x y ∧
          ∃ v, y = ZFSet.pair x v ∧ y ∈ p) (ZFSet.prod (dom p) B) ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x y, ρ 0 = ZFSet.pair x y ∧ ∃ x' v, y = ZFSet.pair x' v ∧ x' = x ∧ y ∈ ρ 1) :=
          PureDelta0.bex_pair 0 (PureDelta0.bex_pair 0
            ((PureDelta0.eq 1 3).and (PureDelta0.mem 2 5)))
        have hD1 := hRaw.toDefinable1 (M := M) [p] (by simp [hpM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
          refine exists_congr fun x => exists_congr fun y => and_congr_right fun _ =>
            ⟨fun ⟨_, v, hy, rfl, hyp⟩ => ⟨v, hy, hyp⟩, fun ⟨v, hy, hyp⟩ => ⟨x, v, hy, rfl, hyp⟩⟩)
          (TransitiveModel.prod_mem (dom_mem hpM) hBM)
      have hEvalFunc : ZFSet.IsFunc (dom p) B (ZFSet.sep (fun q => ∃ x y, q = ZFSet.pair x y ∧
          ∃ v, y = ZFSet.pair x v ∧ y ∈ p) (ZFSet.prod (dom p) B)) := by
        refine ⟨fun q hq => (ZFSet.mem_sep.mp hq).1, fun x hx => ?_⟩
        obtain ⟨v, hxv⟩ := mem_dom.mp hx
        refine ⟨ZFSet.pair x v, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hpSub hxv⟩,
          x, ZFSet.pair x v, rfl, v, rfl, hxv⟩, fun y hy => ?_⟩
        obtain ⟨_, _, _, hq, v', rfl, hxv'⟩ := ZFSet.mem_sep.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
        rw [hpFn.2 x v' v hxv' hxv]
      have hsFunc : ZFSet.IsFunc (zfNat.{u} k) B s := isFunc_compFunc hfI.1 hEvalFunc
      have hsIn : s ∈ finSeqs B := mem_finSeqs.mpr ⟨zfNat k, zfNat_mem_omega k, hsFunc⟩
      have hRanEq : ran s = p := by
        ext y; rw [mem_ran]
        constructor
        · rintro ⟨i, hiy⟩
          obtain ⟨_, _, x, _, _, hxy⟩ := pair_mem_compFunc.mp hiy
          obtain ⟨_, _, _, hq, v, rfl, hxv⟩ := ZFSet.mem_sep.mp hxy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq; exact hxv
        · intro hyp
          obtain ⟨x, v, rfl⟩ := hpFn.1 y hyp
          obtain ⟨i, hik, hix⟩ := hfS.2 x (mem_dom.mpr ⟨v, hyp⟩)
          exact ⟨i, pair_mem_compFunc.mpr ⟨hik, hpSub hyp, x, mem_dom.mpr ⟨v, hyp⟩, hix,
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨v, hyp⟩, hpSub hyp⟩,
              x, ZFSet.pair x v, rfl, v, rfl, hyp⟩⟩⟩
      exact ⟨s, hsIn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsIn, hp⟩,
        s, p, rfl, hsIn, hp, Or.inl ⟨hRanEq.symm ▸ hp, hRanEq.symm⟩⟩⟩
  -- Step 2: `B = (κ × ω) × 2 ↪ κ`, so `finSeqs B ↪ finSeqs κ ↪ κ`.
  have hBInj : HasInjectionIn M B κ := by
    have hκ2 := hasInjectionIn_card_prod_self hκM hκCard hWκ
    have hκW : HasInjectionIn M (ZFSet.prod κ ZFSet.omega.{u}) κ :=
      hasInjectionIn_trans (TransitiveModel.prod_mem hκM hW) (TransitiveModel.prod_mem hκM hκM) hκM
        (hasInjectionIn_prod_map hκM hW hκM hκM (hasInjectionIn_refl hκM)
          (hasInjectionIn_of_subset hW hWκ)) hκ2
    have h2Sub : zfNat.{u} 2 ⊆ κ := fun z hz =>
      hWκ (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hz)
    exact hasInjectionIn_trans hBM (TransitiveModel.prod_mem hκM hκM) hκM
      (hasInjectionIn_prod_map (TransitiveModel.prod_mem hκM hW) h2M hκM hκM
        hκW (hasInjectionIn_of_subset h2M h2Sub)) hκ2
  have hFBInj : HasInjectionIn M (finSeqs B) (finSeqs κ) :=
    hasInjectionIn_finSeqs_map hBM hκM hBInj
  exact hasInjectionIn_trans hPM hFB hκM (hasInjectionIn_of_hasSurjectionIn hPM hFB hSurj)
    (hasInjectionIn_trans hFB hFκ hκM hFBInj (hasInjectionIn_finSeqs_card hκM hκCard hWκ hFκ))

/-- Under `GCHIn M`, `funsIn M ω₁^M ω₂^M` injects into `ω₂^M` (`ℵ₂^{ℵ₁} = (2^{ℵ₁})^{ℵ₁} = ℵ₂`). -/
theorem hasInjectionIn_funsIn_aleph1_aleph2_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) (aleph2In M)) (aleph2In M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hPow1M : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem hω1M
  have hProd11M : ZFSet.prod (aleph1In M) (aleph1In M) ∈ M :=
    TransitiveModel.prod_mem hω1M hω1M
  have hPow11M : TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (aleph1In M)) ∈ M :=
    TransitiveModel.powersetIn_mem hProd11M
  have hF12M := TransitiveModel.funsIn_mem hω1M hω2M
  have hF1PowM := TransitiveModel.funsIn_mem hω1M hPow1M
  have h2ToPow1 : HasInjectionIn M (aleph2In M) (TransitiveModel.powersetIn M (aleph1In M)) :=
    hasInjectionIn_cardSuccIn_powersetIn hω1M
  have hStep1 := hasInjectionIn_funsIn_of_codomain hω1M hω2M hPow1M h2ToPow1
  have hStep2 := hasInjectionIn_funsIn_powersetIn hω1M hω1M
  have hStep3 := hasInjectionIn_powersetIn_of_hasInjectionIn hProd11M hω1M
    (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  have hStep4 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M) :=
    hGCH (aleph1In M) hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  exact hasInjectionIn_trans hF12M hF1PowM hω2M hStep1
    (hasInjectionIn_trans hF1PowM hPow11M hω2M hStep2
      (hasInjectionIn_trans hPow11M hPow1M hω2M hStep3 hStep4))

/-- Extending functions on `ω` by `∅` on `ω₁^M \ ω` gives `funsIn M ω b ↪ funsIn M ω₁^M b`
whenever `∅ ∈ b`. -/
theorem hasInjectionIn_funsIn_omega_to_aleph1 {b : ZFSet.{u}}
    (hb : b ∈ M) (h0b : (∅ : ZFSet.{u}) ∈ b) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} b)
      (TransitiveModel.funsIn M (aleph1In M) b) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hFWb := TransitiveModel.funsIn_mem hW hb
  have hF1b := TransitiveModel.funsIn_mem hω1M hb
  let Φ := ZFSet.sep (fun pr => ∃ f g, pr = ZFSet.pair f g ∧
      f ∈ TransitiveModel.funsIn M ZFSet.omega.{u} b ∧
      g ∈ TransitiveModel.funsIn M (aleph1In M) b ∧
      f ⊆ g ∧ ∀ α ∈ aleph1In M, α ∉ ZFSet.omega.{u} → ZFSet.pair α ∅ ∈ g)
    (ZFSet.prod (TransitiveModel.funsIn M ZFSet.omega.{u} b)
      (TransitiveModel.funsIn M (aleph1In M) b))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=FWb, 2=F1b, 3=ω₁, 4=ω, 5=∅`
        ∃ f g, ρ 0 = ZFSet.pair f g ∧ f ∈ ρ 1 ∧ g ∈ ρ 2 ∧
          f ⊆ g ∧ ∀ α ∈ ρ 3, α ∉ ρ 4 → ZFSet.pair α (ρ 5) ∈ g) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.subset 1 0).and (PureDelta0.ball 5
          ((PureDelta0.mem 0 7).not.imp (PureDelta0.pair_mem 0 8 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M ZFSet.omega.{u} b, TransitiveModel.funsIn M (aleph1In M) b,
       aleph1In M, ZFSet.omega.{u}, ∅] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hFWb
        · exact hF1b
        · exact hω1M
        · exact hW
        · exact TransitiveModel.empty_mem M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hFWb hF1b)
  refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun f hf => ?_⟩,
    fun f₁ hf₁ f₂ hf₂ g _ h1 h2 => ?_⟩
  · obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW hb).mp hf
    let pad := ZFSet.prod (aleph1In M \ ZFSet.omega.{u}) {∅}
    have hPadM : pad ∈ M := TransitiveModel.prod_mem (TransitiveModel.sdiff_mem hω1M hW)
      (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))
    let g := f ∪ pad
    have hgM : g ∈ M := TransitiveModel.union_mem hfM hPadM
    have hgFunc : ZFSet.IsFunc (aleph1In M) b g := by
      refine ⟨fun p hp => ?_, fun α hα => ?_⟩
      · rcases ZFSet.mem_union.mp hp with h | h
        · obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 h)
          exact ZFSet.pair_mem_prod.mpr ⟨omega_subset_alephNatIn 1 hn, hy⟩
        · obtain ⟨α, hα, y, hy, rfl⟩ := ZFSet.mem_prod.mp h
          exact ZFSet.pair_mem_prod.mpr
            ⟨(ZFSet.mem_sdiff.mp hα).1, (ZFSet.mem_singleton.mp hy) ▸ h0b⟩
      · by_cases hαW : α ∈ ZFSet.omega.{u}
        · obtain ⟨y, hαy, hU⟩ := hfF.2 α hαW
          refine ⟨y, ZFSet.mem_union.mpr (Or.inl hαy), fun y' hy' => ?_⟩
          rcases ZFSet.mem_union.mp hy' with h | h
          · exact hU y' h
          · exact ((ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp h).1).2 hαW).elim
        · refine ⟨∅, ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.mem_sdiff.mpr ⟨hα, hαW⟩, ZFSet.mem_singleton.mpr rfl⟩)), fun y' hy' => ?_⟩
          rcases ZFSet.mem_union.mp hy' with h | h
          · exact (hαW (ZFSet.pair_mem_prod.mp (hfF.1 h)).1).elim
          · exact ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2
    have hgF1 : g ∈ TransitiveModel.funsIn M (aleph1In M) b :=
      (TransitiveModel.mem_funsIn hω1M hb).mpr ⟨hgM, hgFunc⟩
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hgF1⟩, f, g, rfl, hf, hgF1,
      fun _ h => ZFSet.mem_union.mpr (Or.inl h), fun α hα hαW =>
        ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_sdiff.mpr ⟨hα, hαW⟩, ZFSet.mem_singleton.mpr rfl⟩))⟩, fun g' hg' => ?_⟩
    obtain ⟨_, _, _, hp, _, hg'F1, hSub, hPad⟩ := ZFSet.mem_sep.mp hg'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hg'Func := ((TransitiveModel.mem_funsIn hω1M hb).mp hg'F1).2
    ext p; constructor
    · intro hp'
      obtain ⟨α, hα, y, _, rfl⟩ := ZFSet.mem_prod.mp (hg'Func.1 hp')
      by_cases hαW : α ∈ ZFSet.omega.{u}
      · obtain ⟨y₀, hαy₀, _⟩ := hfF.2 α hαW
        rw [(isFunction_of_isFunc hg'Func).2 α y y₀ hp' (hSub hαy₀)]
        exact ZFSet.mem_union.mpr (Or.inl hαy₀)
      · rw [(isFunction_of_isFunc hg'Func).2 α y ∅ hp' (hPad α hα hαW)]
        exact ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_sdiff.mpr ⟨hα, hαW⟩, ZFSet.mem_singleton.mpr rfl⟩))
    · intro hp'
      rcases ZFSet.mem_union.mp hp' with h | h
      · exact hSub h
      · obtain ⟨α, hα, y, hy, rfl⟩ := ZFSet.mem_prod.mp h
        obtain ⟨hα1, hαW⟩ := ZFSet.mem_sdiff.mp hα
        rw [ZFSet.mem_singleton.mp hy]; exact hPad α hα1 hαW
  · obtain ⟨_, _, _, hp1, _, hgF1, hSub1, _⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, _, _, hSub2, _⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hf1F := ((TransitiveModel.mem_funsIn hW hb).mp hf₁).2
    have hf2F := ((TransitiveModel.mem_funsIn hW hb).mp hf₂).2
    have hgFunc := ((TransitiveModel.mem_funsIn hω1M hb).mp hgF1).2
    ext p; constructor
    · intro hp
      obtain ⟨n, hnW, y₁, _, rfl⟩ := ZFSet.mem_prod.mp (hf1F.1 hp)
      obtain ⟨y₂, hny₂, _⟩ := hf2F.2 n hnW
      rw [(isFunction_of_isFunc hgFunc).2 n y₁ y₂ (hSub1 hp) (hSub2 hny₂)]; exact hny₂
    · intro hp
      obtain ⟨n, hnW, y₂, _, rfl⟩ := ZFSet.mem_prod.mp (hf2F.1 hp)
      obtain ⟨y₁, hny₁, _⟩ := hf1F.2 n hnW
      rw [(isFunction_of_isFunc hgFunc).2 n y₂ y₁ (hSub2 hp) (hSub1 hny₁)]; exact hny₁

/-- Under `GCHIn M`, `funsIn M ω ω₂^M` injects into `ω₂^M`. -/
theorem hasInjectionIn_funsIn_omega_aleph2_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph2In M)) (aleph2In M) :=
  hasInjectionIn_trans
    (TransitiveModel.funsIn_mem TransitiveModel.omega_mem aleph2In_mem)
    (TransitiveModel.funsIn_mem aleph1In_mem aleph2In_mem) aleph2In_mem
    (hasInjectionIn_funsIn_omega_to_aleph1 aleph2In_mem
      (omega_subset_alephNatIn 2 (zfNat_mem_omega 0)))
    (hasInjectionIn_funsIn_aleph1_aleph2_of_gch hGCH)

/-- Helper: every nonempty countable `S ∈ M` with `S ⊆ B` is the range of some
`f ∈ funsIn M ω B`. -/
theorem exists_funsIn_ran_eq_of_isCountableIn {S B : ZFSet.{u}}
    (hSM : S ∈ M) (hBM : B ∈ M) (hSB : S ⊆ B) (hCnt : IsCountableIn M S)
    {s₀ : ZFSet.{u}} (hs₀ : s₀ ∈ S) :
    ∃ g ∈ TransitiveModel.funsIn M ZFSet.omega.{u} B, ran g = S := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨e, heM, heInj⟩ := hCnt
  have hs₀M : s₀ ∈ M := TransitiveModel.trans hSM hs₀
  let g := ZFSet.sep (fun p => ∃ n s, p = ZFSet.pair n s ∧ n ∈ ZFSet.omega.{u} ∧ s ∈ S ∧
      (ZFSet.pair s n ∈ e ∨ ((∀ s' ∈ S, ZFSet.pair s' n ∉ e) ∧ s = s₀)))
    (ZFSet.prod ZFSet.omega.{u} S)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n s, ρ 0 = ZFSet.pair n s ∧ n ∈ ρ 1 ∧ s ∈ ρ 2 ∧
          (ZFSet.pair s n ∈ ρ 3 ∨ ((∀ s' ∈ ρ 2, ZFSet.pair s' n ∉ ρ 3) ∧ s = ρ 4))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.pair_mem 0 1 5).or
          ((PureDelta0.ball 4 (PureDelta0.pair_mem 0 2 6).not).and (PureDelta0.eq 0 6)))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, S, e, s₀] (fun x hx => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW hSM)
  have hgFunc : ZFSet.IsFunc ZFSet.omega.{u} B g := by
    refine ⟨fun p hp => ?_, fun n hnW => ?_⟩
    · obtain ⟨n, hn, s, hs, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hSB hs⟩
    · by_cases hHit : ∃ s ∈ S, ZFSet.pair s n ∈ e
      · obtain ⟨s, hsS, hsn⟩ := hHit
        refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hsS⟩,
          n, s, rfl, hnW, hsS, Or.inl hsn⟩, fun s' hs' => ?_⟩
        obtain ⟨_, _, _, hp, _, hs'S, hsn' | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hs'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact heInj.2 s' hs'S s hsS n hnW hsn' hsn
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo s hsS hsn).elim
      · have hNo : ∀ s' ∈ S, ZFSet.pair s' n ∉ e := fun s' hs' h => hHit ⟨s', hs', h⟩
        refine ⟨s₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hs₀⟩,
          n, s₀, rfl, hnW, hs₀, Or.inr ⟨hNo, rfl⟩⟩, fun s' hs' => ?_⟩
        obtain ⟨_, _, _, hp, _, hs'S, hsn' | ⟨_, hEq⟩⟩ := ZFSet.mem_sep.mp hs'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo s' hs'S hsn').elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hEq
  refine ⟨g, (TransitiveModel.mem_funsIn hW hBM).mpr ⟨hgM, hgFunc⟩, ?_⟩
  ext s; rw [mem_ran]; constructor
  · rintro ⟨n, hns⟩; exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hns).1).2
  · intro hsS
    obtain ⟨n, hsn, _⟩ := heInj.1.2 s hsS
    have hnW := (ZFSet.pair_mem_prod.mp (heInj.1.1 hsn)).2
    exact ⟨n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hsS⟩,
      n, s, rfl, hnW, hsS, Or.inl hsn⟩⟩

/-- Under `GCHIn M`, `antichainsIn M (cohenPoset M ω₂)` injects into `ω₂^M`. -/
theorem hasInjectionIn_antichains_cohen_aleph2_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (antichainsIn M (cohenPoset M (aleph2In M) aleph2In_mem)) (aleph2In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  let poset := cohenPoset M (aleph2In M) aleph2In_mem
  have hAntM := antichainsIn_mem poset
  have hccc := cohenPoset_hasCCC (M := M) (aleph2In_mem (M := M))
  have hPInj : HasInjectionIn M poset.P (aleph2In M) :=
    hasInjectionIn_cohenPoset_card hω2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  have hFunsPTo2 :
      HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} poset.P) (aleph2In M) :=
    hasInjectionIn_trans (TransitiveModel.funsIn_mem hW poset.P_mem)
      (TransitiveModel.funsIn_mem hW hω2M) hω2M
      (hasInjectionIn_funsIn_of_codomain hW poset.P_mem hω2M hPInj)
      (hasInjectionIn_funsIn_omega_aleph2_of_gch hGCH)
  -- `funsIn M ω poset.P` surjects onto `NonemptyAnt := antichainsIn M poset \ {∅}` via `ran`!
  let NonemptyAnt := antichainsIn M poset \ {∅}
  have hNAM : NonemptyAnt ∈ M := TransitiveModel.sdiff_mem hAntM
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))
  have hFPM := TransitiveModel.funsIn_mem hW poset.P_mem
  let p0A : ZFSet.{u} := {poset.one}
  have hp0AM : p0A ∈ NonemptyAnt := ZFSet.mem_sdiff.mpr
    ⟨(mem_antichainsIn poset).mpr ⟨TransitiveModel.singleton_mem poset.one_mem,
      fun q hq => (ZFSet.mem_singleton.mp hq) ▸ poset.one_mem_P,
      fun p hp q hq hne => (hne ((ZFSet.mem_singleton.mp hp).trans
        (ZFSet.mem_singleton.mp hq).symm)).elim⟩,
     fun h => ZFSet.notMem_empty poset.one
       ((ZFSet.mem_singleton.mp h) ▸ ZFSet.mem_singleton.mpr rfl)⟩
  have hp0M : p0A ∈ M := TransitiveModel.trans hNAM hp0AM
  let Φ := ZFSet.sep (fun pr => ∃ f A, pr = ZFSet.pair f A ∧
      f ∈ TransitiveModel.funsIn M ZFSet.omega.{u} poset.P ∧ A ∈ NonemptyAnt ∧
      ((ran f ∈ NonemptyAnt ∧ A = ran f) ∨ (ran f ∉ NonemptyAnt ∧ A = p0A)))
    (ZFSet.prod (TransitiveModel.funsIn M ZFSet.omega.{u} poset.P) NonemptyAnt)
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=FP, 2=NA, 3=p0A`
        ∃ f A, ρ 0 = ZFSet.pair f A ∧ f ∈ ρ 1 ∧ A ∈ ρ 2 ∧
          ((∃ B ∈ ρ 2, (∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B) ∧ A = B) ∨
           ((∀ B ∈ ρ 2, ¬ ((∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B))) ∧ A = ρ 3))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.bex 4 ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          ((PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).and (PureDelta0.eq 1 0)))).or
         ((PureDelta0.ball 4 (((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1))).not)).and (PureDelta0.eq 0 5)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M ZFSet.omega.{u} poset.P, NonemptyAnt, p0A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun f => exists_congr fun A => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ => ?_
      have hEqRan : ∀ B, ((∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B)) ↔ B = ran f := fun B =>
        ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => ⟨h1 z, h2 z⟩,
         fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩
      exact or_congr
        ⟨fun ⟨B, hB, h1, h2, hAB⟩ => by rw [hAB, ← (hEqRan B).mp ⟨h1, h2⟩]; exact ⟨hB, rfl⟩,
         fun ⟨hB, hAB⟩ => ⟨ran f, hB, fun _ h => h, fun _ h => h, hAB⟩⟩
        (and_congr_left fun _ =>
          ⟨fun hall hr => hall (ran f) hr ⟨fun _ h => h, fun _ h => h⟩,
           fun hnot B hB hiff => hnot ((hEqRan B).mp hiff ▸ hB)⟩))
      (TransitiveModel.prod_mem hFPM hNAM)
  have hSurj :
      HasSurjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} poset.P) NonemptyAnt := by
    refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun f hf => ?_⟩, fun A hA => ?_⟩
    · by_cases hrNA : ran f ∈ NonemptyAnt
      · refine ⟨ran f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hrNA⟩,
          f, ran f, rfl, hf, hrNA, Or.inl ⟨hrNA, rfl⟩⟩, fun A' hA' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨_, rfl⟩ | ⟨hno, _⟩⟩ := ZFSet.mem_sep.mp hA'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hno hrNA).elim
      · refine ⟨p0A, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hp0AM⟩,
          f, p0A, rfl, hf, hp0AM, Or.inr ⟨hrNA, rfl⟩⟩, fun A' hA' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨hyes, _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hA'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hrNA hyes).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨hAAnt, hAne⟩ := ZFSet.mem_sdiff.mp hA
      obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp hAAnt
      have hne : ∃ s₀, s₀ ∈ A := by
        rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨s₀, hs₀⟩
        · exact (hAne (ZFSet.mem_singleton.mpr rfl)).elim
        · exact ⟨s₀, hs₀⟩
      obtain ⟨s₀, hs₀⟩ := hne
      obtain ⟨f, hfFP, hran⟩ :=
        exists_funsIn_ran_eq_of_isCountableIn hAM poset.P_mem hAnti.1 (hccc A hAM hAnti) hs₀
      exact ⟨f, hfFP, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfFP, hA⟩,
        f, A, rfl, hfFP, hA, Or.inl ⟨hran.symm ▸ hA, hran.symm⟩⟩⟩
  have hNATo2 : HasInjectionIn M NonemptyAnt (aleph2In M) :=
    hasInjectionIn_trans hNAM hFPM hω2M
      (hasInjectionIn_of_hasSurjectionIn hNAM hFPM hSurj) hFunsPTo2
  have hSubIns : antichainsIn M poset ⊆ insert ∅ NonemptyAnt := fun A hA => by
    by_cases h0 : A = ∅
    · exact h0 ▸ ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _
        (ZFSet.mem_sdiff.mpr ⟨hA, fun h => h0 (ZFSet.mem_singleton.mp h)⟩)
  obtain ⟨eNA, heNAM, heNAInj⟩ := hNATo2
  let eAll := insert (ZFSet.pair ∅ (aleph2In M)) eNA
  have heAllM : eAll ∈ M := TransitiveModel.insert_mem
    (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) hω2M) heNAM
  have hIns2M : insert (aleph2In M) (aleph2In M) ∈ M := TransitiveModel.insert_mem hω2M hω2M
  have heAllInj : HasInjectionIn M (insert ∅ NonemptyAnt) (insert (aleph2In M) (aleph2In M)) := by
    refine ⟨eAll, heAllM, ⟨fun p hp => ?_, fun A hA => ?_⟩, fun A₁ hA₁ A₂ hA₂ y _ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hp with rfl | h'
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
      · obtain ⟨A, hA, y, hy, rfl⟩ := ZFSet.mem_prod.mp (heNAInj.1.1 h')
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hA, ZFSet.mem_insert_of_mem _ hy⟩
    · rcases ZFSet.mem_insert_iff.mp hA with rfl | hA'
      · refine ⟨aleph2In M, ZFSet.mem_insert _ _, fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | h'
        · exact (ZFSet.pair_inj.mp hp).2
        · exact ((ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (heNAInj.1.1 h')).1).2
            (ZFSet.mem_singleton.mpr rfl)).elim
      · obtain ⟨y, hAy, hU⟩ := heNAInj.1.2 A hA'
        refine ⟨y, ZFSet.mem_insert_of_mem _ hAy, fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | h'
        · exact ((ZFSet.mem_sdiff.mp hA').2 (ZFSet.mem_singleton.mpr (ZFSet.pair_inj.mp hp).1)).elim
        · exact hU y' h'
    · rcases ZFSet.mem_insert_iff.mp h1 with hp1 | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with hp2 | h2'
      · exact (ZFSet.pair_inj.mp hp1).1.trans (ZFSet.pair_inj.mp hp2).1.symm
      · have hyEq := (ZFSet.pair_inj.mp hp1).2
        exact (ZFSet.mem_irrefl (aleph2In M)
          (hyEq ▸ (ZFSet.pair_mem_prod.mp (heNAInj.1.1 h2')).2)).elim
      · have hyEq := (ZFSet.pair_inj.mp hp2).2
        exact (ZFSet.mem_irrefl (aleph2In M)
          (hyEq ▸ (ZFSet.pair_mem_prod.mp (heNAInj.1.1 h1')).2)).elim
      · have hA1' := (ZFSet.pair_mem_prod.mp (heNAInj.1.1 h1')).1
        have hA2' := (ZFSet.pair_mem_prod.mp (heNAInj.1.1 h2')).1
        have hy2 := (ZFSet.pair_mem_prod.mp (heNAInj.1.1 h1')).2
        exact heNAInj.2 A₁ hA1' A₂ hA2' y hy2 h1' h2'
  exact hasInjectionIn_trans hAntM (TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hNAM)
    hω2M (hasInjectionIn_of_subset hAntM hSubIns)
    (hasInjectionIn_trans (TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hNAM)
      hIns2M hω2M heAllInj (hasInjectionIn_insert_card hω2M (omega_subset_alephNatIn 2) hω2M))

/-- **Model 2 Cardinal Arithmetic**: forcing with `Add(ω, ω₂)` over a `CTM` satisfying `GCH` yields
`𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`, `¬ CH`, and `¬ ♢`. -/
theorem cohenPoset_aleph2_cardinal_axioms (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    let MG := (M.extend (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) hG).carrier
    ContinuumEqAleph2In MG ∧ PowerAleph1EqContinuumIn MG ∧ ¬ CHIn MG ∧ ¬ DiamondIn MG := by
  have : TransitiveModel M.carrier := M.model
  let poset := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hccc := cohenPoset_hasCCC (M := M.carrier) (aleph2In_mem (M := M.carrier))
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have h2Eq : aleph2In MG = aleph2In M.carrier := ccc_aleph2In_eq M poset hccc hG
  have hW_MG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have hPowWMG := TransitiveModel.powersetIn_mem (M := MG) hW_MG
  have hPow1MG := TransitiveModel.powersetIn_mem (M := MG) (aleph1In_mem (M := MG))
  have hAntTo2 := hasInjectionIn_antichains_cohen_aleph2_of_gch (M := M.carrier) hGCH
  -- Lower bound `ω₂^{MG} ↪ 𝒫^{MG}(ω)`.
  have h2ToPowW : HasInjectionIn MG (aleph2In MG) (TransitiveModel.powersetIn MG ZFSet.omega) := by
    rw [h2Eq]
    exact cohenPoset_hasInjectionIn_powersetIn_omega M aleph2In_mem hG
  -- Upper bound `𝒫^{MG}(ω) ↪ ω₂^{MG}` via `ccc_powersetIn_injects_funsIn_antichains`.
  have hPowWTo2 : HasInjectionIn MG (TransitiveModel.powersetIn MG ZFSet.omega) (aleph2In MG) := by
    have h1 := ccc_powersetIn_injects_funsIn_antichains M poset hG TransitiveModel.omega_mem
    have h2 : HasInjectionIn M.carrier
        (TransitiveModel.funsIn M.carrier ZFSet.omega.{u} (antichainsIn M.carrier poset))
        (aleph2In M.carrier) :=
      hasInjectionIn_trans
        (TransitiveModel.funsIn_mem TransitiveModel.omega_mem (antichainsIn_mem poset))
        (TransitiveModel.funsIn_mem TransitiveModel.omega_mem aleph2In_mem) aleph2In_mem
        (hasInjectionIn_funsIn_of_codomain TransitiveModel.omega_mem (antichainsIn_mem poset)
          aleph2In_mem hAntTo2)
        (hasInjectionIn_funsIn_omega_aleph2_of_gch hGCH)
    obtain ⟨f, hfM, hfInj⟩ := h2
    have hFunsMG : TransitiveModel.funsIn M.carrier ZFSet.omega.{u}
        (antichainsIn M.carrier poset) ∈ MG :=
      subset_genericExtension poset hG.one_mem
        (TransitiveModel.funsIn_mem TransitiveModel.omega_mem (antichainsIn_mem poset))
    exact hasInjectionIn_trans hPowWMG hFunsMG (aleph2In_mem (M := MG)) h1
      ⟨f, subset_genericExtension poset hG.one_mem hfM, h2Eq.symm ▸ hfInj⟩
  -- `2^{ℵ₁} = 𝔠`: `𝒫^{MG}(ω₁) ↪ funsIn M ω₁ Antichains ↪ ω₂ ↪ 𝒫^{MG}(ω)`.
  have hPow1ToPowW : PowerAleph1EqContinuumIn MG := by
    have h1 := ccc_powersetIn_injects_funsIn_antichains M poset hG (aleph1In_mem (M := M.carrier))
    have h2 : HasInjectionIn M.carrier
        (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (antichainsIn M.carrier poset))
        (aleph2In M.carrier) :=
      hasInjectionIn_trans
        (TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem poset))
        (TransitiveModel.funsIn_mem aleph1In_mem aleph2In_mem) aleph2In_mem
        (hasInjectionIn_funsIn_of_codomain aleph1In_mem (antichainsIn_mem poset)
          aleph2In_mem hAntTo2)
        (hasInjectionIn_funsIn_aleph1_aleph2_of_gch hGCH)
    obtain ⟨f, hfM, hfInj⟩ := h2
    have hFunsMG : TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (antichainsIn M.carrier poset) ∈ MG :=
      subset_genericExtension poset hG.one_mem
        (TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem poset))
    have hPow1To2 :
        HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph1In MG)) (aleph2In MG) := by
      rw [h1Eq]
      exact hasInjectionIn_trans (h1Eq ▸ hPow1MG) hFunsMG (aleph2In_mem (M := MG)) h1
        ⟨f, subset_genericExtension poset hG.one_mem hfM, h2Eq.symm ▸ hfInj⟩
    exact hasInjectionIn_trans hPow1MG (aleph2In_mem (M := MG)) hPowWMG hPow1To2 h2ToPowW
  have hNotCH : ¬ CHIn MG := cohenPoset_not_CH M hG
  have hNotD : ¬ DiamondIn MG := fun hD => hNotCH (diamondIn_implies_chIn hD)
  exact ⟨⟨h2ToPowW, hPowWTo2⟩, hPow1ToPowW, hNotCH, hNotD⟩

/-! ### Section 4: Tower Preservation under `Add(ω, κ)` and `¬ (𝔱 = 𝔠)` -/

/-- Helper: `cohenPoset M I hIM` is countable in `M` whenever `I ∈ M` is countable in `M`. -/
private theorem isCountableIn_cohenPoset_of_isCountableIn {I : ZFSet.{u}}
    (hIM : I ∈ M) (hICnt : IsCountableIn M I) :
    IsCountableIn M (cohenPoset M I hIM).P := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  obtain ⟨e, heM, heInj⟩ := hICnt
  let posI := cohenPoset M I hIM
  let posW := cohenPoset M ZFSet.omega.{u} hW
  have hPI_to_PW : HasInjectionIn M posI.P posW.P := by
    let Φ := ZFSet.sep (fun pr => ∃ p q, pr = ZFSet.pair p q ∧ p ∈ posI.P ∧ q ∈ posW.P ∧
        (∀ z ∈ q, ∃ α ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ∃ k ∈ ZFSet.omega.{u},
          ZFSet.pair α k ∈ e ∧ ZFSet.pair (ZFSet.pair α m) b ∈ p ∧
          z = ZFSet.pair (ZFSet.pair k m) b) ∧
        (∀ α ∈ I, ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
          ZFSet.pair (ZFSet.pair α m) b ∈ p → ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair α k ∈ e →
          ZFSet.pair (ZFSet.pair k m) b ∈ q))
      (ZFSet.prod posI.P posW.P)
    have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
      (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
          ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
    have hIsPairPair (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [huv, hu, hv],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hΦM : Φ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p q, ρ 0 = ZFSet.pair p q ∧ p ∈ ρ 1 ∧ q ∈ ρ 2 ∧
            (∀ z ∈ q, ∃ α ∈ ρ 3, ∃ m ∈ ρ 4, ∃ b ∈ ρ 5, ∃ k ∈ ρ 4,
              ZFSet.pair α k ∈ ρ 6 ∧ ZFSet.pair (ZFSet.pair α m) b ∈ p ∧
              z = ZFSet.pair (ZFSet.pair k m) b) ∧
            (∀ α ∈ ρ 3, ∀ m ∈ ρ 4, ∀ b ∈ ρ 5,
              ZFSet.pair (ZFSet.pair α m) b ∈ p → ∀ k ∈ ρ 4, ZFSet.pair α k ∈ ρ 6 →
              ZFSet.pair (ZFSet.pair k m) b ∈ q)) :=
        PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
          ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 10
            (PureDelta0.bex 10 ((PureDelta0.pair_mem 3 0 13).and
              ((hPairMem 3 2 1 6).and (hIsPairPair 0 2 1 4)))))))).and
           (PureDelta0.ball 5 (PureDelta0.ball 7 (PureDelta0.ball 9
            ((hPairMem 2 1 0 4).imp (PureDelta0.ball 9 ((PureDelta0.pair_mem 3 0 12).imp
              (hPairMem 0 2 1 4))))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [posI.P, posW.P, I, ZFSet.omega.{u}, zfNat.{u} 2, e]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact posI.P_mem
          · exact posW.P_mem
          · exact hIM
          · exact hW
          · exact h2M
          · exact heM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem posI.P_mem posW.P_mem)
    refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun p hp => ?_⟩,
      fun p₁ hp₁ p₂ hp₂ q _ h1 h2 => ?_⟩
    · obtain ⟨hpM, hpSub, hpFn, k_fin, f_fin, hfM, hfI, hfS⟩ := (mem_cohenPoset_P hIM).mp hp
      let q := ZFSet.sep (fun z => ∃ α ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
          ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair α k ∈ e ∧ ZFSet.pair (ZFSet.pair α m) b ∈ p ∧
          z = ZFSet.pair (ZFSet.pair k m) b)
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (zfNat.{u} 2))
      have hqM : q ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ α ∈ ρ 1, ∃ m ∈ ρ 2, ∃ b ∈ ρ 3, ∃ k ∈ ρ 2,
              ZFSet.pair α k ∈ ρ 4 ∧ ZFSet.pair (ZFSet.pair α m) b ∈ ρ 5 ∧
              ρ 0 = ZFSet.pair (ZFSet.pair k m) b) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 5
            ((PureDelta0.pair_mem 3 0 8).and ((hPairMem 3 2 1 9).and (hIsPairPair 0 2 1 4))))))
        have hD1 := hRaw.toDefinable1 (M := M) [I, ZFSet.omega.{u}, zfNat.{u} 2, e, p]
          (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ])
          (TransitiveModel.prod_mem (TransitiveModel.prod_mem hW hW) h2M)
      have hqFn : IsFunction q := by
        refine ⟨fun z hz => ?_, fun u b₁ b₂ h1' h2' => ?_⟩
        · obtain ⟨_, _, _, _, _, b, _, k, _, _, _, rfl⟩ := ZFSet.mem_sep.mp hz
          exact ⟨_, b, rfl⟩
        · obtain ⟨_, α₁, hα₁, m₁, hm₁, _, _, k₁, hk₁, hα₁k, h1p, heq1⟩ := ZFSet.mem_sep.mp h1'
          obtain ⟨_, α₂, hα₂, m₂, hm₂, _, _, k₂, hk₂, hα₂k, h2p, heq2⟩ := ZFSet.mem_sep.mp h2'
          obtain ⟨hu1, rfl⟩ := ZFSet.pair_inj.mp heq1
          obtain ⟨hu2, rfl⟩ := ZFSet.pair_inj.mp heq2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hu1.symm.trans hu2)
          have hαEq := heInj.2 α₁ hα₁ α₂ hα₂ k₁ hk₁ hα₁k hα₂k
          subst hαEq
          exact hpFn.2 _ _ _ h1p h2p
      have hDomqFin : IsFiniteIn M (dom q) := by
        -- `dom p ≃ dom q` via `(α, m) ↦ (e(α), m)`, so `k_fin ≃ dom p ≃ dom q`!
        let ψ := ZFSet.sep (fun pr => ∃ u v, pr = ZFSet.pair u v ∧
            ∃ α ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
              u = ZFSet.pair α m ∧ v = ZFSet.pair k m ∧ ZFSet.pair α k ∈ e)
          (ZFSet.prod (dom p) (dom q))
        have hψM : ψ ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ u v, ρ 0 = ZFSet.pair u v ∧ ∃ α ∈ ρ 1, ∃ m ∈ ρ 2, ∃ k ∈ ρ 2,
                u = ZFSet.pair α m ∧ v = ZFSet.pair k m ∧ ZFSet.pair α k ∈ ρ 3) :=
            PureDelta0.bex_pair 0 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 6
              ((PureDelta0.isPair 2 1 4).and ((PureDelta0.isPair 0 1 3).and
                (PureDelta0.pair_mem 2 0 8))))))
          have hD1 := hRaw.toDefinable1 (M := M) [I, ZFSet.omega.{u}, e] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl <;> assumption)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList,
              List.getD_cons_zero, List.getD_cons_succ])
            (TransitiveModel.prod_mem (dom_mem hpM) (dom_mem hqM))
        have hψFunc : ZFSet.IsFunc (dom p) (dom q) ψ := by
          refine ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun u hu => ?_⟩
          obtain ⟨b, hub⟩ := mem_dom.mp hu
          obtain ⟨huP, hb2⟩ := ZFSet.pair_mem_prod.mp (hpSub hub)
          obtain ⟨α, hα, m, hm, rfl⟩ := ZFSet.mem_prod.mp huP
          obtain ⟨k, hαk, _⟩ := heInj.1.2 α hα
          have hkW := (ZFSet.pair_mem_prod.mp (heInj.1.1 hαk)).2
          have hvDom : ZFSet.pair k m ∈ dom q := mem_dom.mpr ⟨b, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hkW, hm⟩, hb2⟩,
              α, hα, m, hm, b, hb2, k, hkW, hαk, hub, rfl⟩⟩
          refine ⟨ZFSet.pair k m, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hvDom⟩, ZFSet.pair α m, ZFSet.pair k m, rfl,
              α, hα, m, hm, k, hkW, rfl, rfl, hαk⟩, fun v' hv' => ?_⟩
          obtain ⟨_, _, _, hp', α', _, m', _, k', _, hu', rfl, hα'k'⟩ := ZFSet.mem_sep.mp hv'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu'
          rw [(isFunction_of_isFunc heInj.1).2 α k' k hα'k' hαk]
        have hψBij : HasBijectionIn M (dom p) (dom q) := by
          refine ⟨ψ, hψM, ⟨hψFunc, fun u₁ _ u₂ _ v _ h1' h2' => ?_⟩, hψFunc, fun v hv => ?_⟩
          · obtain ⟨_, _, _, hp1, α₁, hα₁, m₁, _, k₁, hk₁, rfl, hv1, hα₁k⟩ := ZFSet.mem_sep.mp h1'
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
            obtain ⟨_, _, _, hp2, α₂, hα₂, m₂, _, k₂, _, rfl, hv2, hα₂k⟩ := ZFSet.mem_sep.mp h2'
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hv1.symm.trans hv2)
            rw [heInj.2 α₁ hα₁ α₂ hα₂ k₁ hk₁ hα₁k hα₂k]
          · obtain ⟨b, hvb⟩ := mem_dom.mp hv
            obtain ⟨_, α, hα, m, hm, _, _, k, hk, hαk, hpab, hveq⟩ := ZFSet.mem_sep.mp hvb
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hveq
            have huDom : ZFSet.pair α m ∈ dom p := mem_dom.mpr ⟨b, hpab⟩
            exact ⟨ZFSet.pair α m, huDom, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huDom, hv⟩,
              ZFSet.pair α m, ZFSet.pair k m, rfl, α, hα, m, hm, k, hk, rfl, rfl, hαk⟩⟩
        exact ⟨k_fin, hasBijectionIn_trans (TransitiveModel.trans hW (zfNat_mem_omega k_fin))
          (dom_mem hpM) (dom_mem hqM) ⟨f_fin, hfM, hfI, hfS⟩ hψBij⟩
      have hqP : q ∈ posW.P := (mem_cohenPoset_P hW).mpr ⟨hqM, ZFSet.sep_subset, hqFn, hDomqFin⟩
      refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hqP⟩, p, q, rfl, hp, hqP,
        fun z hz => (ZFSet.mem_sep.mp hz).2, fun α hα m hm b hb hpab k hk hαk =>
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hm⟩, hb⟩,
            α, hα, m, hm, b, hb, k, hk, hαk, hpab, rfl⟩⟩, fun q' hq' => ?_⟩
      obtain ⟨_, _, _, hp', _, _, h1', h2'⟩ := ZFSet.mem_sep.mp hq'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      ext z; rw [ZFSet.mem_sep]
      constructor
      · intro hz'
        obtain ⟨α, hα, m, hm, b, hb, k, hk, hαk, hpab, rfl⟩ := h1' z hz'
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hm⟩, hb⟩,
          α, hα, m, hm, b, hb, k, hk, hαk, hpab, rfl⟩
      · rintro ⟨_, α, hα, m, hm, b, hb, k, hk, hαk, hpab, rfl⟩
        exact h2' α hα m hm b hb hpab k hk hαk
    · obtain ⟨_, _, _, hp1, _, _, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, hp2, _, _, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      have hp1Sub := ((mem_cohenPoset_P hIM).mp hp₁).2.1
      have hp2Sub := ((mem_cohenPoset_P hIM).mp hp₂).2.1
      ext z; constructor
      · intro hz
        obtain ⟨u, hu, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hp1Sub hz)
        obtain ⟨α, hα, m, hm, rfl⟩ := ZFSet.mem_prod.mp hu
        obtain ⟨k, hαk, _⟩ := heInj.1.2 α hα
        have hkW := (ZFSet.pair_mem_prod.mp (heInj.1.1 hαk)).2
        obtain ⟨α', hα', m', _, b', _, k', _, hα'k', hp2', hzeq⟩ :=
          h2a _ (h1b α hα m hm b hb hz k hkW hαk)
        obtain ⟨hu', rfl⟩ := ZFSet.pair_inj.mp hzeq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu'
        rw [heInj.2 α hα α' hα' k hkW hαk hα'k']; exact hp2'
      · intro hz
        obtain ⟨u, hu, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hp2Sub hz)
        obtain ⟨α, hα, m, hm, rfl⟩ := ZFSet.mem_prod.mp hu
        obtain ⟨k, hαk, _⟩ := heInj.1.2 α hα
        have hkW := (ZFSet.pair_mem_prod.mp (heInj.1.1 hαk)).2
        obtain ⟨α', hα', m', _, b', _, k', _, hα'k', hp1', hzeq⟩ :=
          h1a _ (h2b α hα m hm b hb hz k hkW hαk)
        obtain ⟨hu', rfl⟩ := ZFSet.pair_inj.mp hzeq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu'
        rw [heInj.2 α hα α' hα' k hkW hαk hα'k']; exact hp1'
  exact hasInjectionIn_trans posI.P_mem posW.P_mem hW hPI_to_PW
    (hasInjectionIn_cohenPoset_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h))

/-- Helper: given a `poset`-name `τ` for an infinite subset of `ω` in `Add(ω, κ)`, the set of
coordinates `I ⊆ κ` mentioned by a nice-antichain map `F : ω → antichainsIn M poset` is countable
in `M`. -/
private theorem cohenPoset_nice_support_countable {κ F : ZFSet.{u}} (hκM : κ ∈ M)
    (hFFuns : F ∈ TransitiveModel.funsIn M ZFSet.omega.{u} (antichainsIn M (cohenPoset M κ hκM))) :
    let I := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ apply F n,
      ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair α m) b ∈ p) κ
    I ∈ M ∧ IsCountableIn M I := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  let poset := cohenPoset M κ hκM
  have hAntM := antichainsIn_mem poset
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hW hAntM).mp hFFuns
  have hccc := cohenPoset_hasCCC (M := M) hκM
  let I := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ apply F n,
    ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair α m) b ∈ p) κ
  have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
    (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  have hIM : I ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=α, 1=ω, 2=F, 3=2`
        ∃ n ∈ ρ 1, ∃ A ∈ ran (ρ 2), ZFSet.pair n A ∈ ρ 2 ∧ ∃ p ∈ A,
          ∃ m ∈ ρ 1, ∃ b ∈ ρ 3, ZFSet.pair (ZFSet.pair (ρ 0) m) b ∈ p) :=
      PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.bex 0 (PureDelta0.bex 4 (PureDelta0.bex 7 (hPairMem 5 1 0 2))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, F, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun n => and_congr_right fun hnW => ?_
      have hnF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hnW)
      constructor
      · rintro ⟨A, _, hnA, hrest⟩
        exact ((isFunction_of_isFunc hFFunc).2 n A _ hnA hnF) ▸ hrest
      · intro hrest; exact ⟨apply F n, mem_ran.mpr ⟨n, hnF⟩, hnF, hrest⟩) hκM
  -- `U := ⋃_{n ∈ ω} apply F n` is countable, `D := ⋃_{p ∈ U} dom p` is countable, and `I` is a
  -- surjective image of `D` (or `I = ∅`)!
  let U := ZFSet.sUnion (ran F)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hFM)
  have hRanCnt : IsCountableIn M (ran F) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hFM) hW ⟨F, hFM,
      ⟨fun z hz => let ⟨n, A, h⟩ := (isFunction_of_isFunc hFFunc).1 z hz
        h ▸ ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (hFFunc.1 (h ▸ hz))).1,
          mem_ran.mpr ⟨n, h ▸ hz⟩⟩,
       fun n hn => hFFunc.2 n hn⟩,
      fun A hA => let ⟨n, hnA⟩ := mem_ran.mp hA
        ⟨n, (ZFSet.pair_mem_prod.mp (hFFunc.1 hnA)).1, hnA⟩⟩ (hasInjectionIn_refl hW)
  have hUCnt : IsCountableIn M U := isCountableIn_sUnion_of_isCountableIn (ran_mem hFM) hRanCnt
    fun A hA => by
      obtain ⟨n, hnA⟩ := mem_ran.mp hA
      have hAAnt := (ZFSet.pair_mem_prod.mp (hFFunc.1 hnA)).2
      obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp hAAnt
      exact hccc A hAM hAnti
  -- `D := ⋃_{p ∈ U} dom p` via `mkFuncIn_mem` (or direct `sep` inside `κ × ω`).
  let D := ZFSet.sep (fun u => ∃ p ∈ U, u ∈ dom p) (ZFSet.prod κ ZFSet.omega.{u})
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ρ 0 ∈ dom p) :=
      PureDelta0.bex 1 (PureDelta0.mem_dom 1 0)
    have hD1 := hRaw.toDefinable1 (M := M) [U] (by simp [hUM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hκM hW)
  have hDCnt : IsCountableIn M D := by
    let Doms := ZFSet.sep (fun d => ∃ p ∈ U, d = dom p)
      (TransitiveModel.powersetIn M (ZFSet.prod κ ZFSet.omega.{u}))
    have hDomsM : Doms ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, (∀ u ∈ ρ 0, u ∈ dom p) ∧ (∀ u ∈ dom p, u ∈ ρ 0)) :=
        PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
          (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))
      have hD1 := hRaw.toDefinable1 (M := M) [U] (by simp [hUM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
        exact exists_congr fun p => and_congr_right fun _ =>
          ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun u => ⟨h1 u, h2 u⟩,
           fun h => h ▸ ⟨fun _ hu => hu, fun _ hu => hu⟩⟩)
        (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM hW))
    have hDomsCnt : IsCountableIn M Doms := by
      let Φ := ZFSet.sep (fun pr => ∃ p d, pr = ZFSet.pair p d ∧ p ∈ U ∧ d ∈ Doms ∧ d = dom p)
        (ZFSet.prod U Doms)
      have hΦM : Φ ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ p d, ρ 0 = ZFSet.pair p d ∧ p ∈ ρ 1 ∧ d ∈ ρ 2 ∧
              (∀ u ∈ d, u ∈ dom p) ∧ (∀ u ∈ dom p, u ∈ d)) :=
          PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
            ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
             (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1)))))
        have hD1 := hRaw.toDefinable1 (M := M) [U, Doms] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]
          refine exists_congr fun p => exists_congr fun d => and_congr_right fun _ =>
            and_congr_right fun _ => and_congr_right fun _ =>
            ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun u => ⟨h1 u, h2 u⟩,
             fun h => h ▸ ⟨fun _ hu => hu, fun _ hu => hu⟩⟩) (TransitiveModel.prod_mem hUM hDomsM)
      refine isCountableIn_of_hasSurjectionIn hDomsM hUM
        ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun p hp => ?_⟩, fun d hd => ?_⟩ hUCnt
      · obtain ⟨A, hAran, hpA⟩ := ZFSet.mem_sUnion.mp hp
        obtain ⟨n, hnA⟩ := mem_ran.mp hAran
        have hpP := ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hnA)).2).2.1 hpA
        obtain ⟨hpM, hpSub, _, _⟩ := (mem_cohenPoset_P hκM).mp hpP
        have hdpD : dom p ∈ Doms := ZFSet.mem_sep.mpr
          ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hW)).mpr
            ⟨dom_mem hpM, fun u hu => let ⟨b, hub⟩ := mem_dom.mp hu
              (ZFSet.pair_mem_prod.mp (hpSub hub)).1⟩, p, hp, rfl⟩
        refine ⟨dom p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hdpD⟩,
          p, dom p, rfl, hp, hdpD, rfl⟩, fun d' hd' => ?_⟩
        obtain ⟨_, _, _, hp', _, _, rfl⟩ := ZFSet.mem_sep.mp hd'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'; rfl
      · obtain ⟨_, p, hpU, rfl⟩ := ZFSet.mem_sep.mp hd
        exact ⟨p, hpU, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpU, hd⟩,
          p, dom p, rfl, hpU, hd, rfl⟩⟩
    have hDEq : D = ZFSet.sUnion Doms := by
      ext u; rw [ZFSet.mem_sep, ZFSet.mem_sUnion]
      constructor
      · rintro ⟨huP, p, hpU, hup⟩
        obtain ⟨A, hAran, hpA⟩ := ZFSet.mem_sUnion.mp hpU
        obtain ⟨n, hnA⟩ := mem_ran.mp hAran
        have hpP := ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hnA)).2).2.1 hpA
        obtain ⟨hpM, hpSub, _, _⟩ := (mem_cohenPoset_P hκM).mp hpP
        exact ⟨dom p, ZFSet.mem_sep.mpr
          ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hW)).mpr
            ⟨dom_mem hpM, fun v hv => let ⟨b, hvb⟩ := mem_dom.mp hv
              (ZFSet.pair_mem_prod.mp (hpSub hvb)).1⟩, p, hpU, rfl⟩, hup⟩
      · rintro ⟨d, hd, hud⟩
        obtain ⟨hdP, p, hpU, rfl⟩ := ZFSet.mem_sep.mp hd
        exact ⟨((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hW)).mp hdP).2 hud,
          p, hpU, hud⟩
    rw [hDEq]
    refine isCountableIn_sUnion_of_isCountableIn hDomsM hDomsCnt fun d hd => ?_
    obtain ⟨_, p, hpU, rfl⟩ := ZFSet.mem_sep.mp hd
    obtain ⟨A, hAran, hpA⟩ := ZFSet.mem_sUnion.mp hpU
    obtain ⟨n, hnA⟩ := mem_ran.mp hAran
    have hpP := ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hnA)).2).2.1 hpA
    obtain ⟨k, f, hfM, hfI, hfS⟩ := ((mem_cohenPoset_P hκM).mp hpP).2.2.2
    have hInv := hasBijectionIn_symm (TransitiveModel.trans hW (zfNat_mem_omega k))
      (dom_mem (TransitiveModel.trans hUM hpU)) ⟨f, hfM, hfI, hfS⟩
    obtain ⟨g, hgM, hgI, _⟩ := hInv
    exact hasInjectionIn_trans (dom_mem (TransitiveModel.trans hUM hpU))
      (TransitiveModel.trans hW (zfNat_mem_omega k)) hW ⟨g, hgM, hgI⟩
      (hasInjectionIn_of_subset (TransitiveModel.trans hW (zfNat_mem_omega k))
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k)))
  -- Project `D ↠ I` via `(α, m) ↦ α`.
  refine ⟨hIM, ?_⟩
  let proj := ZFSet.sep (fun pr => ∃ u α, pr = ZFSet.pair u α ∧ u ∈ D ∧ α ∈ I ∧
      ∃ m ∈ ZFSet.omega.{u}, u = ZFSet.pair α m) (ZFSet.prod D I)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u α, ρ 0 = ZFSet.pair u α ∧ u ∈ ρ 1 ∧ α ∈ ρ 2 ∧ ∃ m ∈ ρ 3, u = ZFSet.pair α m) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        (PureDelta0.bex 5 (PureDelta0.isPair 1 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [D, I, ZFSet.omega.{u}] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hDM hIM)
  have hSurj : HasSurjectionIn M D I := by
    refine ⟨proj, hProjM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun u hu => ?_⟩, fun α hα => ?_⟩
    · obtain ⟨huP, p, hpU, hup⟩ := ZFSet.mem_sep.mp hu
      obtain ⟨α, hακ, m, hmW, rfl⟩ := ZFSet.mem_prod.mp huP
      obtain ⟨A, hAran, hpA⟩ := ZFSet.mem_sUnion.mp hpU
      obtain ⟨n, hnA⟩ := mem_ran.mp hAran
      have hnW := (ZFSet.pair_mem_prod.mp (hFFunc.1 hnA)).1
      have hAEq : A = apply F n := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hnA).symm
      have hpP := ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hnA)).2).2.1 hpA
      obtain ⟨b, hub⟩ := mem_dom.mp hup
      have hb2 := (ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P hκM).mp hpP).2.1 hub)).2
      have hαI : α ∈ I := ZFSet.mem_sep.mpr ⟨hακ, n, hnW, p, hAEq ▸ hpA, m, hmW, b, hb2, hub⟩
      refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hαI⟩,
        ZFSet.pair α m, α, rfl, hu, hαI, m, hmW, rfl⟩, fun α' hα' => ?_⟩
      obtain ⟨_, _, _, hp', _, _, m', _, hu'⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      exact (ZFSet.pair_inj.mp hu').1.symm
    · obtain ⟨hακ, n, hnW, p, hpFn, m, hmW, b, _, hmem⟩ := ZFSet.mem_sep.mp hα
      have hnF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hnW)
      have hpU : p ∈ U := ZFSet.mem_sUnion.mpr ⟨apply F n, mem_ran.mpr ⟨n, hnF⟩, hpFn⟩
      have huD : ZFSet.pair α m ∈ D := ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hακ, hmW⟩, p, hpU, mem_dom.mpr ⟨b, hmem⟩⟩
      exact ⟨ZFSet.pair α m, huD, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huD, hα⟩,
        ZFSet.pair α m, α, rfl, huD, hα, m, hmW, rfl⟩⟩
  exact isCountableIn_of_hasSurjectionIn hIM hDM hSurj hDCnt

/-- Helper: pigeonhole inside `M` over the countable set `posI.P × ω` for `Good`. -/
private theorem cohenPoset_tower_pigeonhole {κ I r₀ F T : ZFSet.{u}}
    (hκM : κ ∈ M) (hIM : I ∈ M) (hr₀M : r₀ ∈ M) (hFM : F ∈ M) (hTM : T ∈ M)
    (hFFunc : ZFSet.IsFunc ZFSet.omega.{u} (antichainsIn M (cohenPoset M κ hκM)) F)
    (hTFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega.{u}) T)
    (hPICnt : IsCountableIn M (cohenPoset M I hIM).P)
    (hExGood : ∀ α ∈ aleph1In M, ∃ r ∈ (cohenPoset M I hIM).P, ∃ N ∈ ZFSet.omega.{u},
      r₀ ⊆ r ∧ ∀ n ∈ ZFSet.omega.{u}, N ∈ n →
        (∃ u ∈ apply F n, (cohenPoset M κ hκM).Compat r u) → n ∈ apply T α) :
    ∃ r ∈ (cohenPoset M I hIM).P, ∃ N ∈ ZFSet.omega.{u}, r₀ ⊆ r ∧
      (ZFSet.sep (fun α =>
        r₀ ⊆ r ∧ ∀ n ∈ ZFSet.omega.{u}, N ∈ n →
          (∃ u ∈ apply F n, (cohenPoset M κ hκM).Compat r u) → n ∈ apply T α) (aleph1In M)) ∈ M ∧
      ¬ IsCountableIn M (ZFSet.sep (fun α =>
        r₀ ⊆ r ∧ ∀ n ∈ ZFSet.omega.{u}, N ∈ n →
          (∃ u ∈ apply F n, (cohenPoset M κ hκM).Compat r u) → n ∈ apply T α) (aleph1In M)) := by
  have hTransM := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  let poset := cohenPoset M κ hκM
  let posI := cohenPoset M I hIM
  let Good (α r N : ZFSet.{u}) : Prop :=
    r₀ ⊆ r ∧ ∀ n ∈ ZFSet.omega.{u}, N ∈ n → (∃ u ∈ apply F n, poset.Compat r u) → n ∈ apply T α
  by_contra hAllCnt; push Not at hAllCnt
  have hProdM : ZFSet.prod posI.P ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem posI.P_mem hW
  have hProdCnt : IsCountableIn M (ZFSet.prod posI.P ZFSet.omega.{u}) :=
    hasInjectionIn_trans hProdM (TransitiveModel.prod_mem hW hW) hW
      (hasInjectionIn_prod_map posI.P_mem hW hW hW hPICnt (hasInjectionIn_refl hW))
      (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) (fun _ h => h))
  have hGoodRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 3 ⊆ ρ 1 ∧ ∀ n ∈ ρ 4, ρ 2 ∈ n →
        (∃ A ∈ ran (ρ 5), ZFSet.pair n A ∈ ρ 5 ∧ ∃ u ∈ A,
          ∃ w ∈ ρ 6, ZFSet.pair w (ρ 1) ∈ ρ 7 ∧ ZFSet.pair w u ∈ ρ 7) →
        ∃ B ∈ ran (ρ 8), ZFSet.pair (ρ 0) B ∈ ρ 8 ∧ n ∈ B) :=
    (PureDelta0.subset 3 1).and (PureDelta0.ball 4 ((PureDelta0.mem 3 0).imp
      ((PureDelta0.bex_ran 6 ((PureDelta0.pair_mem 1 0 7).and (PureDelta0.bex 0
        (PureDelta0.bex 9 ((PureDelta0.pair_mem 0 5 11).and (PureDelta0.pair_mem 0 1 11)))))).imp
       (PureDelta0.bex_ran 9 ((PureDelta0.pair_mem 2 0 10).and (PureDelta0.mem 1 0))))))
  have hGoodIff : ∀ r N, ∀ α ∈ aleph1In M, Good α r N ↔
      (r₀ ⊆ r ∧ ∀ n ∈ ZFSet.omega.{u}, N ∈ n →
        (∃ A ∈ ran F, ZFSet.pair n A ∈ F ∧ ∃ u ∈ A,
          ∃ w ∈ poset.P, ZFSet.pair w r ∈ poset.le ∧ ZFSet.pair w u ∈ poset.le) →
        ∃ B ∈ ran T, ZFSet.pair α B ∈ T ∧ n ∈ B) := fun r N α hα => by
    refine and_congr_right fun _ => forall_congr' fun n => imp_congr_right fun hnW =>
      imp_congr_right fun _ => ?_
    have hnF := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hnW)
    have hαT := pair_apply_mem (isFunction_of_isFunc hTFunc) ((dom_eq_of_isFunc hTFunc).symm ▸ hα)
    refine imp_congr ?_ ?_
    · exact ⟨fun ⟨u, hu, hC⟩ => ⟨apply F n, mem_ran.mpr ⟨n, hnF⟩, hnF, u, hu, hC⟩,
        fun ⟨A, _, hnA, u, hu, hC⟩ =>
          ⟨u, ((isFunction_of_isFunc hFFunc).2 n A _ hnA hnF) ▸ hu, hC⟩⟩
    · exact ⟨fun hnT => ⟨apply T α, mem_ran.mpr ⟨α, hαT⟩, hαT, hnT⟩,
        fun ⟨B, _, hαB, hnB⟩ => ((isFunction_of_isFunc hTFunc).2 α B _ hαB hαT) ▸ hnB⟩
  let Fib (r N : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun α => Good α r N) (aleph1In M)
  have hFibMem : ∀ r ∈ posI.P, ∀ N ∈ ZFSet.omega.{u}, Fib r N ∈ M := by
    intro r hrP N hNW
    have hD1 := hGoodRaw.toDefinable1 (M := M)
      [r, N, r₀, ZFSet.omega.{u}, F, poset.P, poset.le, T] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hTransM posI.P_mem hrP
        · exact hTransM hW hNW
        · exact hr₀M
        · exact hW
        · exact hFM
        · exact poset.P_mem
        · exact poset.le_mem
        · exact hTM)
    have hEq : Fib r N = ZFSet.sep (fun α => r₀ ⊆ r ∧ ∀ n ∈ ZFSet.omega.{u}, N ∈ n →
        (∃ A ∈ ran F, ZFSet.pair n A ∈ F ∧ ∃ u ∈ A,
          ∃ w ∈ poset.P, ZFSet.pair w r ∈ poset.le ∧ ZFSet.pair w u ∈ poset.le) →
        ∃ B ∈ ran T, ZFSet.pair α B ∈ T ∧ n ∈ B) (aleph1In M) := by
      ext α; simp only [Fib, ZFSet.mem_sep]
      exact and_congr_right fun hα => hGoodIff r N α hα
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hω1M
  let Φ := ZFSet.sep (fun z => ∃ pr S, z = ZFSet.pair pr S ∧
      pr ∈ ZFSet.prod posI.P ZFSet.omega.{u} ∧
      S ∈ TransitiveModel.powersetIn M (aleph1In M) ∧
      ∃ r N, pr = ZFSet.pair r N ∧ (∀ α ∈ S, Good α r N) ∧
        (∀ α ∈ aleph1In M, Good α r N → α ∈ S))
    (ZFSet.prod (ZFSet.prod posI.P ZFSet.omega.{u}) (TransitiveModel.powersetIn M (aleph1In M)))
  have hΦM : Φ ∈ M := by
    let sh1 : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 1 | k => k + 6
    let sh2 : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 1 | k => k + 6
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ pr S, ρ 0 = ZFSet.pair pr S ∧ pr ∈ ρ 1 ∧ S ∈ ρ 2 ∧
          ∃ r N, pr = ZFSet.pair r N ∧
            (∀ α ∈ S, ρ 4 ⊆ r ∧ ∀ n ∈ ρ 5, N ∈ n →
              (∃ A ∈ ran (ρ 6), ZFSet.pair n A ∈ ρ 6 ∧ ∃ u ∈ A,
                ∃ w ∈ ρ 7, ZFSet.pair w r ∈ ρ 8 ∧ ZFSet.pair w u ∈ ρ 8) →
              ∃ B ∈ ran (ρ 9), ZFSet.pair α B ∈ ρ 9 ∧ n ∈ B) ∧
            (∀ α ∈ ρ 3, (ρ 4 ⊆ r ∧ ∀ n ∈ ρ 5, N ∈ n →
              (∃ A ∈ ran (ρ 6), ZFSet.pair n A ∈ ρ 6 ∧ ∃ u ∈ A,
                ∃ w ∈ ρ 7, ZFSet.pair w r ∈ ρ 8 ∧ ZFSet.pair w u ∈ ρ 8) →
              ∃ B ∈ ran (ρ 9), ZFSet.pair α B ∈ ρ 9 ∧ n ∈ B) → α ∈ S)) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        (PureDelta0.bex_pair 1 ((PureDelta0.ball 2 (hGoodRaw.reindex sh1)).and
          (PureDelta0.ball 7 ((hGoodRaw.reindex sh2).imp (PureDelta0.mem 0 3)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.prod posI.P ZFSet.omega.{u}, TransitiveModel.powersetIn M (aleph1In M),
       aleph1In M, r₀, ZFSet.omega.{u}, F, poset.P, poset.le, T] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hProdM
        · exact TransitiveModel.powersetIn_mem hω1M
        · exact hω1M
        · exact hr₀M
        · exact hW
        · exact hFM
        · exact poset.P_mem
        · exact poset.le_mem
        · exact hTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun pr => exists_congr fun S => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun hSP =>
        exists_congr fun r => exists_congr fun N => and_congr_right fun _ => ?_
      have hS1 := ((TransitiveModel.mem_powersetIn hω1M).mp hSP).2
      exact and_congr
        (forall_congr' fun α => imp_congr_right fun hαS => (hGoodIff r N α (hS1 hαS)).symm)
        (forall_congr' fun α => imp_congr_right fun hα =>
          imp_congr (hGoodIff r N α hα).symm Iff.rfl))
      (TransitiveModel.prod_mem hProdM (TransitiveModel.powersetIn_mem hω1M))
  have hΦFunc : ZFSet.IsFunc (ZFSet.prod posI.P ZFSet.omega.{u}) (ran Φ) Φ := by
    refine ⟨fun z hz => ?_, fun pr hpr => ?_⟩
    · obtain ⟨pr, hpr, S, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      exact ZFSet.pair_mem_prod.mpr ⟨hpr, mem_ran.mpr ⟨pr, hz⟩⟩
    · obtain ⟨r, hrP, N, hNW, rfl⟩ := ZFSet.mem_prod.mp hpr
      have hFP : Fib r N ∈ TransitiveModel.powersetIn M (aleph1In M) :=
        (TransitiveModel.mem_powersetIn hω1M).mpr ⟨hFibMem r hrP N hNW, ZFSet.sep_subset⟩
      refine ⟨Fib r N, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hFP⟩,
        ZFSet.pair r N, Fib r N, rfl, hpr, hFP, r, N, rfl,
        fun α hα => (ZFSet.mem_sep.mp hα).2, fun α hα hG => ZFSet.mem_sep.mpr ⟨hα, hG⟩⟩,
        fun S' hS' => ?_⟩
      obtain ⟨_, _, _, hp', _, hS'P, r', N', hp'', h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp''
      ext α; rw [ZFSet.mem_sep]
      exact ⟨fun hα => ⟨((TransitiveModel.mem_powersetIn hω1M).mp hS'P).2 hα, h1 α hα⟩,
        fun ⟨hα, hG⟩ => h2 α hα hG⟩
  have hRanCnt : IsCountableIn M (ran Φ) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hΦM) hProdM ⟨Φ, hΦM, hΦFunc, fun S hS =>
      let ⟨pr, hprS⟩ := mem_ran.mp hS
      ⟨pr, (ZFSet.pair_mem_prod.mp (hΦFunc.1 hprS)).1, hprS⟩⟩ hProdCnt
  have hω1Eq : aleph1In M = ZFSet.sUnion (ran Φ) := by
    ext α; rw [ZFSet.mem_sUnion]; constructor
    · intro hα
      obtain ⟨r, hrP, N, hNW, hGα⟩ := hExGood α hα
      have hpr : ZFSet.pair r N ∈ ZFSet.prod posI.P ZFSet.omega.{u} :=
        ZFSet.pair_mem_prod.mpr ⟨hrP, hNW⟩
      have hFP : Fib r N ∈ TransitiveModel.powersetIn M (aleph1In M) :=
        (TransitiveModel.mem_powersetIn hω1M).mpr ⟨hFibMem r hrP N hNW, ZFSet.sep_subset⟩
      have hInΦ : ZFSet.pair (ZFSet.pair r N) (Fib r N) ∈ Φ := ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hFP⟩, ZFSet.pair r N, Fib r N, rfl, hpr, hFP, r, N, rfl,
          fun β hβ => (ZFSet.mem_sep.mp hβ).2, fun β hβ hG => ZFSet.mem_sep.mpr ⟨hβ, hG⟩⟩
      exact ⟨Fib r N, mem_ran.mpr ⟨ZFSet.pair r N, hInΦ⟩, ZFSet.mem_sep.mpr ⟨hα, hGα⟩⟩
    · rintro ⟨S, hSran, hαS⟩
      obtain ⟨pr, hprS⟩ := mem_ran.mp hSran
      have hSP := (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hprS).1).2
      exact ((TransitiveModel.mem_powersetIn hω1M).mp hSP).2 hαS
  have hω1Cnt : IsCountableIn M (aleph1In M) := by
    rw [hω1Eq]
    refine isCountableIn_sUnion_of_isCountableIn (ran_mem hΦM) hRanCnt fun S hS => ?_
    obtain ⟨pr, hprS⟩ := mem_ran.mp hS
    obtain ⟨_, _, _, hp', hpr, hSP, r, N, rfl, h1, h2⟩ := ZFSet.mem_sep.mp hprS
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    obtain ⟨hrP, hNW⟩ := ZFSet.pair_mem_prod.mp hpr
    have hSEq : S = Fib r N := by
      ext α; rw [ZFSet.mem_sep]
      exact ⟨fun hα => ⟨((TransitiveModel.mem_powersetIn hω1M).mp hSP).2 hα, h1 α hα⟩,
        fun ⟨hα, hG⟩ => h2 α hα hG⟩
    rw [hSEq]
    by_cases hr₀r : r₀ ⊆ r
    · exact hAllCnt r hrP N hNW hr₀r (hFibMem r hrP N hNW)
    · have hEmpty : Fib r N = ∅ := by
        ext α; simp only [Fib, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
        rintro ⟨_, hr₀r', _⟩; exact hr₀r hr₀r'
      rw [hEmpty]; exact isCountableIn_empty
  exact not_isCountableIn_aleph1In hω1Cnt

/-- Helper: build the ground-model witness `(r, N)` for a given `α ∈ ω₁^M` in `cohenPoset`. -/
private theorem cohenPoset_tower_good_exists (M : CTM.{u}) {κ I F T τ p₀ α : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hIM : I ∈ M.carrier) (hTM : T ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G)
    (hτM : τ ∈ M.carrier) (hτName : IsName (cohenPoset M.carrier κ hκM).P τ)
    (hFFunc : ZFSet.IsFunc ZFSet.omega.{u} (antichainsIn M.carrier (cohenPoset M.carrier κ hκM)) F)
    (hFIff : ∀ x ∈ ZFSet.omega.{u}, ∀ H : Set ZFSet.{u}, IsGeneric (cohenPoset M.carrier κ hκM) H →
      (x ∈ val H τ ↔ ∃ q ∈ apply F x, q ∈ H))
    (hISupp : ∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ apply F n, ∀ z ∈ u,
      ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair (ZFSet.pair α' m) b)
    (hp₀G : p₀ ∈ G) (hα : α ∈ aleph1In M.carrier)
    (hAS : AlmostSubset (val G τ) (apply T α)) :
    let restrictI (q : ZFSet.{u}) := ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u},
      ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair (ZFSet.pair α' m) b) q
    ∃ r ∈ (cohenPoset M.carrier I hIM).P, ∃ N ∈ ZFSet.omega.{u},
      restrictI p₀ ⊆ r ∧ ∀ n ∈ ZFSet.omega.{u}, N ∈ n →
        (∃ u ∈ apply F n, (cohenPoset M.carrier κ hκM).Compat r u) → n ∈ apply T α := by
  have : TransitiveModel M.carrier := M.model
  have hTransM := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M.carrier := hTransM hW (zfNat_mem_omega 2)
  let poset := cohenPoset M.carrier κ hκM
  let posI := cohenPoset M.carrier I hIM
  let restrictI (q : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      z = ZFSet.pair (ZFSet.pair α' m) b) q
  obtain ⟨N, hNW, hNAS⟩ := hAS
  have hNM : N ∈ M.carrier := hTransM hW hNW
  have hTαM : apply T α ∈ M.carrier := apply_mem hTM (hTransM aleph1In_mem hα)
  let φAS : ZFFormula :=
    ZFFormula.ball 0 ((ZFFormula.mem 2 0).imp ((ZFFormula.mem 0 3).imp (ZFFormula.mem 0 4)))
  let ρAS : ℕ → ZFSet.{u} := envCons (check poset.one ZFSet.omega.{u})
    (envCons (check poset.one N) (envCons τ (envCons (check poset.one (apply T α)) (fun _ => ∅))))
  have hρASM : ∀ i, ρAS i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem hW | 1 => check_mem poset.one_mem hNM
    | 2 => hτM | 3 => check_mem poset.one_mem hTαM | _ + 4 => TransitiveModel.empty_mem M.carrier
  have hρASN : ∀ i, IsName poset.P (ρAS i) := fun
    | 0 => isName_check poset.one_mem_P _ | 1 => isName_check poset.one_mem_P _
    | 2 => hτName | 3 => isName_check poset.one_mem_P _ | _ + 4 => isName_empty poset.P
  have hRealAS : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φAS (val H ∘ ρAS) ↔
        ∀ n ∈ ZFSet.omega.{u}, N ∈ n → n ∈ val H τ → n ∈ apply T α) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension hTransM poset.P H
    have hWH : (val H ∘ ρAS) 0 ∈ genericExtension M.carrier poset.P H := by
      simp only [Function.comp_apply, ρAS, envCons_zero, val_check hH.one_mem]
      exact subset_genericExtension poset hH.one_mem hW
    dsimp only [φAS]
    rw [realize_ball_of_transitive hTransH hWH]
    simp only [realize_imp, realize_mem, Function.comp_apply, ρAS, envCons_zero, envCons_succ,
      val_check hH.one_mem]
  obtain ⟨q₁, hq₁G, hq₁F⟩ := (truth_lemma hG φAS hρASM hρASN).mp
    ((hRealAS G hG).mpr fun n _ hNn hnS => hNAS n hnS hNn)
  obtain ⟨q, hqG, hqp₀, hqq₁⟩ := hG.directed hp₀G hq₁G
  have hqP : q ∈ poset.P := hG.subset hqG
  have hqF := hq₁F.mono hqq₁
  obtain ⟨hqM, hqSub, hqFn, hqFin⟩ := (mem_cohenPoset_P hκM).mp hqP
  let r := restrictI q
  have hrM : r ∈ M.carrier := by
    have hIsPairPair (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α' ∈ ρ 1, ∃ m ∈ ρ 2, ∃ b ∈ ρ 3, ρ 0 = ZFSet.pair (ZFSet.pair α' m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (hIsPairPair 2 1 0 3)))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [I, ZFSet.omega.{u}, zfNat.{u} 2]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hqM
  have hrP : r ∈ posI.P := (mem_cohenPoset_P hIM).mpr
    ⟨hrM, fun z hz => by
      obtain ⟨_, α', hα', m, hm, b, hb, rfl⟩ := ZFSet.mem_sep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα', hm⟩, hb⟩,
     ⟨fun z hz => hqFn.1 z (ZFSet.sep_subset hz),
      fun x y₁ y₂ h1 h2 => hqFn.2 x y₁ y₂ (ZFSet.sep_subset h1) (ZFSet.sep_subset h2)⟩,
     isFiniteIn_of_subset (dom_mem hrM) (dom_mem hqM)
       (fun x hx => let ⟨y, hxy⟩ := mem_dom.mp hx; mem_dom.mpr ⟨y, ZFSet.sep_subset hxy⟩) hqFin⟩
  have hr₀Subr : restrictI p₀ ⊆ r := fun z hz => by
    obtain ⟨hzp₀, hpred⟩ := ZFSet.mem_sep.mp hz
    exact ZFSet.mem_sep.mpr ⟨((cohenPoset_le_iff hκM).mp hqp₀).2.2 hzp₀, hpred⟩
  refine ⟨r, hrP, N, hNW, hr₀Subr, fun n hnW hNn ⟨u, huFn, w, hwP, hwr, hwu⟩ => ?_⟩
  have huP : u ∈ poset.P :=
    ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc hnW)).2.1 huFn
  obtain ⟨huM, huSub, huFunc, huFin⟩ := (mem_cohenPoset_P hκM).mp huP
  have hwFn := ((mem_cohenPoset_P hκM).mp hwP).2.2.1
  have hquFn : IsFunction (q ∪ u) := by
    refine ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (hqFn.1 z) (huFunc.1 z),
      fun x y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
    · exact hqFn.2 x y₁ y₂ h1 h2
    · obtain ⟨α', hα'I, m, hmW, b₂, _, h2eq⟩ := hISupp n hnW u huFn _ h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2eq
      have hb₁ := (ZFSet.pair_mem_prod.mp (hqSub h1)).2
      have h1r : ZFSet.pair (ZFSet.pair α' m) y₁ ∈ r :=
        ZFSet.mem_sep.mpr ⟨h1, α', hα'I, m, hmW, y₁, hb₁, rfl⟩
      exact hwFn.2 _ y₁ y₂ (((cohenPoset_le_iff hκM).mp hwr).2.2 h1r)
        (((cohenPoset_le_iff hκM).mp hwu).2.2 h2)
    · obtain ⟨α', hα'I, m, hmW, b₁, _, h1eq⟩ := hISupp n hnW u huFn _ h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1eq
      have hb₂ := (ZFSet.pair_mem_prod.mp (hqSub h2)).2
      have h2r : ZFSet.pair (ZFSet.pair α' m) y₂ ∈ r :=
        ZFSet.mem_sep.mpr ⟨h2, α', hα'I, m, hmW, y₂, hb₂, rfl⟩
      exact hwFn.2 _ y₁ y₂ (((cohenPoset_le_iff hκM).mp hwu).2.2 h1)
        (((cohenPoset_le_iff hκM).mp hwr).2.2 h2r)
    · exact huFunc.2 x y₁ y₂ h1 h2
  have hDomU : dom (q ∪ u) = dom q ∪ dom u := by
    ext x; simp only [mem_dom, ZFSet.mem_union]
    exact ⟨fun ⟨y, h⟩ => h.elim (fun h1 => Or.inl ⟨y, h1⟩) (fun h2 => Or.inr ⟨y, h2⟩),
      fun h => h.elim (fun ⟨y, h1⟩ => ⟨y, Or.inl h1⟩) (fun ⟨y, h2⟩ => ⟨y, Or.inr h2⟩)⟩
  have hquP : q ∪ u ∈ poset.P := (mem_cohenPoset_P hκM).mpr
    ⟨TransitiveModel.union_mem hqM huM,
     fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hqSub h) (fun h => huSub h),
     hquFn, hDomU ▸ isFiniteIn_union (dom_mem hqM) (dom_mem huM) hqFin huFin⟩
  obtain ⟨H, hH, hquH⟩ := exists_generic M poset hquP
  have hqH : q ∈ H := hH.upward hquH hqP
    ((cohenPoset_le_iff hκM).mpr ⟨hquP, hqP, fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩)
  have huH : u ∈ H := hH.upward hquH huP
    ((cohenPoset_le_iff hκM).mpr ⟨hquP, huP, fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩)
  have hnValH : n ∈ val H τ := (hFIff n hnW H hH).mpr ⟨u, huFn, huH⟩
  exact (hRealAS H hH).mp ((truth_lemma hH φAS hρASM hρASN).mpr ⟨q, hqH, hqF⟩) n hnW hNn hnValH

/-- **Tower Preservation under Cohen Forcing**: any ground-model `ω₁`-tower `T ∈ M` remains an
`ω₁`-tower in `M[G]` for `Add(ω, κ)` (`κ ∈ M`). -/
theorem cohenPoset_preserves_omega1_tower (M : CTM.{u}) {κ T : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G)
    (hTM : T ∈ M.carrier) (hTower : IsTowerIn M.carrier (aleph1In M.carrier) T) :
    let MG := (M.extend (cohenPoset M.carrier κ hκM) hG).carrier
    IsTowerIn MG (aleph1In MG) T := by
  have : TransitiveModel M.carrier := M.model
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransM := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M.carrier) := isOrdinal_aleph1In
  have h2M : zfNat.{u} 2 ∈ M.carrier := hTransM hW (zfNat_mem_omega 2)
  have hccc := cohenPoset_hasCCC (M := M.carrier) hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  obtain ⟨_, hTFunc, hTInf, hTDec, hTNoPI⟩ := hTower
  have hTFuncMG : ZFSet.IsFunc (aleph1In MG) (TransitiveModel.powersetIn MG ZFSet.omega) T := by
    rw [h1Eq]
    refine ⟨fun p hp => ?_, fun α hα => hTFunc.2 α hα⟩
    obtain ⟨α, hα, a, haP, rfl⟩ := ZFSet.mem_prod.mp (hTFunc.1 hp)
    obtain ⟨haM, haW⟩ := (TransitiveModel.mem_powersetIn hW).mp haP
    exact ZFSet.pair_mem_prod.mpr
      ⟨hα, (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr
        ⟨subset_genericExtension poset hG.one_mem haM, haW⟩⟩
  refine ⟨isOrdinal_aleph1In, hTFuncMG, h1Eq.symm ▸ hTInf, h1Eq.symm ▸ hTDec, fun S hSP hSInf => ?_⟩
  by_contra hAllAS; push Not at hAllAS; rw [h1Eq] at hAllAS
  obtain ⟨⟨τ, hτM, hτName, rfl⟩, _⟩ :=
    (TransitiveModel.mem_powersetIn (M := MG) TransitiveModel.omega_mem).mp hSP
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset hW hτM hτName
  have hFFunc := ((TransitiveModel.mem_funsIn hW (antichainsIn_mem poset)).mp hFFuns).2
  have hFM := ((TransitiveModel.mem_funsIn hW (antichainsIn_mem poset)).mp hFFuns).1
  let I := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ apply F n,
    ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair α m) b ∈ p) κ
  obtain ⟨hIM, hICnt⟩ := cohenPoset_nice_support_countable (M := M.carrier) hκM hFFuns
  let posI := cohenPoset M.carrier I hIM
  have hPICnt := isCountableIn_cohenPoset_of_isCountableIn (M := M.carrier) hIM hICnt
  -- Find `p₀ ∈ G` forcing that `τ` is cofinal in `ω`.
  let φInf : ZFFormula :=
    ZFFormula.ball 0 (ZFFormula.bex 1 ((ZFFormula.mem 1 0).and (ZFFormula.mem 0 3)))
  let ρInf : ℕ → ZFSet.{u} := envCons (check poset.one ZFSet.omega.{u}) (envCons τ (fun _ => ∅))
  have hρInfM : ∀ i, ρInf i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem hW | 1 => hτM | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρInfN : ∀ i, IsName poset.P (ρInf i) := fun
    | 0 => isName_check poset.one_mem_P _ | 1 => hτName | _ + 2 => isName_empty poset.P
  have hRealInf : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φInf (val H ∘ ρInf) ↔
        ∀ K ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, K ∈ n ∧ n ∈ val H τ) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension hTransM poset.P H
    have hWH : (val H ∘ ρInf) 0 ∈ genericExtension M.carrier poset.P H := by
      simp only [Function.comp_apply, ρInf, envCons_zero, val_check hH.one_mem]
      exact subset_genericExtension poset hH.one_mem hW
    dsimp only [φInf]
    rw [realize_ball_of_transitive hTransH hWH]
    simp only [Function.comp_apply, ρInf, envCons_zero, val_check hH.one_mem]
    refine forall_congr' fun K => imp_congr_right fun _ => ?_
    have hWH1 : envCons K (val H ∘ ρInf) 1 ∈ genericExtension M.carrier poset.P H := by
      simp only [envCons_succ, Function.comp_apply, ρInf, envCons_zero, val_check hH.one_mem]
      exact subset_genericExtension poset hH.one_mem hW
    rw [realize_bex_of_transitive hTransH hWH1]
    simp only [Realize, Function.comp_apply, ρInf, envCons_zero, envCons_succ, val_check hH.one_mem]
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φInf hρInfM hρInfN).mp
    ((hRealInf G hG).mpr fun K hKW =>
      let ⟨n, hnS, hKn⟩ := hSInf.2 K hKW; ⟨n, hSInf.1 hnS, hKn, hnS⟩)
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  obtain ⟨hp₀M, hp₀Sub, hp₀Fn, hp₀Fin⟩ := (mem_cohenPoset_P hκM).mp hp₀P
  let r₀ := ZFSet.sep (fun z => ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
    z = ZFSet.pair (ZFSet.pair α' m) b) p₀
  have hr₀M : r₀ ∈ M.carrier := by
    have hIsPairPair (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α' ∈ ρ 1, ∃ m ∈ ρ 2, ∃ b ∈ ρ 3, ρ 0 = ZFSet.pair (ZFSet.pair α' m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (hIsPairPair 2 1 0 3)))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [I, ZFSet.omega.{u}, zfNat.{u} 2]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hp₀M
  have hISupp : ∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ apply F n, ∀ z ∈ u,
      ∃ α' ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair (ZFSet.pair α' m) b := by
    intro n hnW u huFn z hz
    have huP := ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc hnW)).2.1 huFn
    obtain ⟨pr, hpr, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (((mem_cohenPoset_P hκM).mp huP).2.1 hz)
    obtain ⟨α', hα'κ, m, hmW, rfl⟩ := ZFSet.mem_prod.mp hpr
    exact ⟨α', ZFSet.mem_sep.mpr ⟨hα'κ, n, hnW, u, huFn, m, hmW, b, hb2, hz⟩, m, hmW, b, hb2, rfl⟩
  -- Apply pigeonhole to get `(r, N)` with uncountable fiber `U`.
  obtain ⟨r, hrP, N, hNW, hr₀Subr, hUM, hUUnc⟩ := cohenPoset_tower_pigeonhole (M := M.carrier)
    hκM hIM hr₀M hFM hTM hFFunc hTFunc hPICnt (fun α hα =>
      cohenPoset_tower_good_exists M hκM hIM hTM hG hτM hτName hFFunc hFIff hISupp hp₀G hα
        (hAllAS α hα))
  have hrM : r ∈ M.carrier := hTransM posI.P_mem hrP
  have hNM : N ∈ M.carrier := hTransM hW hNW
  let U := ZFSet.sep (fun α => r₀ ⊆ r ∧ ∀ n ∈ ZFSet.omega.{u}, N ∈ n →
    (∃ u ∈ apply F n, poset.Compat r u) → n ∈ apply T α) (aleph1In M.carrier)
  let X := ZFSet.sep (fun n => N ∈ n ∧ ∃ u ∈ apply F n, poset.Compat r u) ZFSet.omega.{u}
  have hXM : X ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 1 ∈ ρ 0 ∧ ∃ A ∈ ran (ρ 2), ZFSet.pair (ρ 0) A ∈ ρ 2 ∧ ∃ u ∈ A,
          ∃ w ∈ ρ 3, ZFSet.pair w (ρ 5) ∈ ρ 4 ∧ ZFSet.pair w u ∈ ρ 4) :=
      (PureDelta0.mem 1 0).and (PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and
        (PureDelta0.bex 0 (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 8 7).and
          (PureDelta0.pair_mem 0 1 7))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [N, F, poset.P, poset.le, r] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hNM
      · exact hFM
      · exact poset.P_mem
      · exact poset.le_mem
      · exact hrM)
    have hEqX : X = ZFSet.sep (fun n => N ∈ n ∧ ∃ A ∈ ran F, ZFSet.pair n A ∈ F ∧ ∃ u ∈ A,
        ∃ w ∈ poset.P, ZFSet.pair w r ∈ poset.le ∧ ZFSet.pair w u ∈ poset.le) ZFSet.omega.{u} := by
      ext n; simp only [X, ZFSet.mem_sep]
      refine and_congr_right fun hnW => and_congr_right fun _ => ?_
      have hnF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hnW)
      exact ⟨fun ⟨u, hu, hC⟩ => ⟨apply F n, mem_ran.mpr ⟨n, hnF⟩, hnF, u, hu, hC⟩,
        fun ⟨A, _, hnA, u, hu, hC⟩ =>
          ⟨u, ((isFunction_of_isFunc hFFunc).2 n A _ hnA hnF) ▸ hu, hC⟩⟩
    rw [hEqX]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hW
  -- Show `p₀ ∪ r ∈ poset.P` and `r ∈ poset.P`.
  obtain ⟨_, hrSub, hrFn, hrFin⟩ := (mem_cohenPoset_P hIM).mp hrP
  have hrSubκ : r ⊆ ZFSet.prod (ZFSet.prod κ ZFSet.omega.{u}) (zfNat.{u} 2) := fun z hz => by
    obtain ⟨u, hu, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hrSub hz)
    obtain ⟨α, hαI, m, hm, rfl⟩ := ZFSet.mem_prod.mp hu
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.sep_subset hαI, hm⟩, hb⟩
  have hrPκ : r ∈ poset.P := (mem_cohenPoset_P hκM).mpr ⟨hrM, hrSubκ, hrFn, hrFin⟩
  have hp₀rP : p₀ ∪ r ∈ poset.P := by
    have hFn : IsFunction (p₀ ∪ r) := by
      refine ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (hp₀Fn.1 z) (hrFn.1 z),
        fun x y₁ y₂ h1 h2 => ?_⟩
      rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
      · exact hp₀Fn.2 x y₁ y₂ h1 h2
      · obtain ⟨u, hu, b₂, _, heq⟩ := ZFSet.mem_prod.mp (hrSub h2)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        obtain ⟨α, hαI, m, hmW, rfl⟩ := ZFSet.mem_prod.mp hu
        have hb₁ := (ZFSet.pair_mem_prod.mp (hp₀Sub h1)).2
        have h1r : ZFSet.pair (ZFSet.pair α m) y₁ ∈ r :=
          hr₀Subr (ZFSet.mem_sep.mpr ⟨h1, α, hαI, m, hmW, y₁, hb₁, rfl⟩)
        exact hrFn.2 _ y₁ y₂ h1r h2
      · obtain ⟨u, hu, b₁, _, heq⟩ := ZFSet.mem_prod.mp (hrSub h1)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        obtain ⟨α, hαI, m, hmW, rfl⟩ := ZFSet.mem_prod.mp hu
        have hb₂ := (ZFSet.pair_mem_prod.mp (hp₀Sub h2)).2
        have h2r : ZFSet.pair (ZFSet.pair α m) y₂ ∈ r :=
          hr₀Subr (ZFSet.mem_sep.mpr ⟨h2, α, hαI, m, hmW, y₂, hb₂, rfl⟩)
        exact hrFn.2 _ y₁ y₂ h1 h2r
      · exact hrFn.2 x y₁ y₂ h1 h2
    have hDomU : dom (p₀ ∪ r) = dom p₀ ∪ dom r := by
      ext x; simp only [mem_dom, ZFSet.mem_union]
      exact ⟨fun ⟨y, h⟩ => h.imp (fun h1 => ⟨y, h1⟩) (fun h2 => ⟨y, h2⟩),
        fun h => h.elim (fun ⟨y, h1⟩ => ⟨y, Or.inl h1⟩) (fun ⟨y, h2⟩ => ⟨y, Or.inr h2⟩)⟩
    exact (mem_cohenPoset_P hκM).mpr ⟨TransitiveModel.union_mem hp₀M hrM,
      fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hp₀Sub h) (fun h => hrSubκ h),
      hFn, hDomU ▸ isFiniteIn_union (dom_mem hp₀M) (dom_mem hrM) hp₀Fin hrFin⟩
  have hXInf : IsInfiniteSubOmega X := by
    refine ⟨ZFSet.sep_subset, fun K hKW => ?_⟩
    obtain ⟨kN, rfl⟩ := mem_omega_iff.mp hNW; obtain ⟨kK, rfl⟩ := mem_omega_iff.mp hKW
    obtain ⟨H, hH, hp₀rH⟩ := exists_generic M poset hp₀rP
    have hp₀H : p₀ ∈ H := hH.upward hp₀rH hp₀P
      ((cohenPoset_le_iff hκM).mpr ⟨hp₀rP, hp₀P, fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩)
    have hrH : r ∈ H := hH.upward hp₀rH hrPκ
      ((cohenPoset_le_iff hκM).mpr ⟨hp₀rP, hrPκ, fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩)
    have hInfH := (hRealInf H hH).mp ((truth_lemma hH φInf hρInfM hρInfN).mpr ⟨p₀, hp₀H, hp₀F⟩)
    obtain ⟨n, hnW, hMaxn, hnValH⟩ := hInfH (zfNat.{u} (max kN kK)) (zfNat_mem_omega _)
    obtain ⟨u, huFn, huH⟩ := (hFIff n hnW H hH).mp hnValH
    obtain ⟨w, hwH, hwr, hwu⟩ := hH.directed hrH huH
    obtain ⟨kn, rfl⟩ := mem_omega_iff.mp hnW; have hltMax : max kN kK < kn := zfNat_mem_iff.mp hMaxn
    exact ⟨zfNat kn, ZFSet.mem_sep.mpr ⟨hnW, zfNat_mem_iff.mpr (by omega),
      u, huFn, w, hH.subset hwH, hwr, hwu⟩, zfNat_mem_iff.mpr (by omega)⟩
  obtain ⟨α, hαω1, hNotAS⟩ :=
    hTNoPI X ((TransitiveModel.mem_powersetIn hW).mpr ⟨hXM, ZFSet.sep_subset⟩) hXInf
  have hExβ : ∃ β ∈ U, α ∈ β := by
    by_contra hNo; push Not at hNo
    have hSub : U ⊆ insert α α := fun β hβ => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hω1Ord.mem (ZFSet.mem_sep.mp hβ).1)
          (hω1Ord.mem hαω1) with hlt | heq | hgt
      · exact ZFSet.mem_insert_of_mem _ hlt
      · exact heq ▸ ZFSet.mem_insert _ _
      · exact (hNo β hβ hgt).elim
    have hαM := hTransM hω1M hαω1
    exact hUUnc (isCountableIn_of_hasInjectionIn hUM (TransitiveModel.insert_mem hαM hαM)
      (hasInjectionIn_of_subset hUM hSub)
      (isCountableIn_insert hαM hαM (isCountableIn_of_mem_aleph1In hαω1)))
  obtain ⟨β, hβU, hαβ⟩ := hExβ; obtain ⟨hβω1, _, hGoodβ⟩ := ZFSet.mem_sep.mp hβU
  have hXSubTβ : X ⊆ apply T β := fun n hnX =>
    let ⟨hnW, hNn, hEx⟩ := ZFSet.mem_sep.mp hnX; hGoodβ n hnW hNn hEx
  obtain ⟨M₀, hM₀W, hTβSubTα⟩ := (hTDec α hαω1 β hβω1 hαβ).1
  exact hNotAS ⟨M₀, hM₀W, fun n hnX hM₀n => hTβSubTα n (hXSubTβ hnX) hM₀n⟩

/-- **Model 2 (`Add(ω, ω₂)` over `L`)**: there exists a `CTM` satisfying `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`,
`¬ CH`, `¬ ♢`, and `¬ (𝔱 = 𝔠)` (`𝔱 = ℵ₁ < 𝔠`). -/
theorem exists_ctm_cohen_aleph2 :
    ∃ M : CTM.{u}, ContinuumEqAleph2In M.carrier ∧ PowerAleph1EqContinuumIn M.carrier ∧
      ¬ CHIn M.carrier ∧ ¬ DiamondIn M.carrier ∧ ¬ TowerNumberEqContinuumIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  let poset := cohenPoset M₀.carrier (aleph2In M₀.carrier) aleph2In_mem
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  let MG := (M₀.extend poset hG).carrier
  have : TransitiveModel MG := (M₀.extend poset hG).model
  obtain ⟨hC2, hP1, hNotCH, hNotD⟩ := cohenPoset_aleph2_cardinal_axioms M₀ hGCH hG
  obtain ⟨T, hTM, hTower⟩ := chIn_implies_towerNumberEqAleph1In (gchIn_implies_chIn hGCH)
  have hTowerMG : IsTowerIn MG (aleph1In MG) T :=
    cohenPoset_preserves_omega1_tower M₀ aleph2In_mem hG hTM hTower
  have hNotTC : ¬ TowerNumberEqContinuumIn MG := fun hTC =>
    hNotCH (hTC (aleph1In MG) (aleph1In_mem (M := MG)) isOrdinal_aleph1In
      ⟨T, subset_genericExtension poset hG.one_mem hTM, hTowerMG⟩)
  exact ⟨M₀.extend poset hG, hC2, hP1, hNotCH, hNotD, hNotTC⟩

/-- Model existence for `𝔠 = ℵ₂`. -/
theorem exists_ctm_continuumEqAleph2 : ∃ M : CTM.{u}, ContinuumEqAleph2In M.carrier :=
  let ⟨M, h, _, _, _, _⟩ := exists_ctm_cohen_aleph2.{u}; ⟨M, h⟩

/-- Model existence for `2^{ℵ₁} = 𝔠`. -/
theorem exists_ctm_powerAleph1EqContinuum : ∃ M : CTM.{u}, PowerAleph1EqContinuumIn M.carrier :=
  let ⟨M, _, h, _, _, _⟩ := exists_ctm_cohen_aleph2.{u}; ⟨M, h⟩

/-- Model existence for `¬ ♢`. -/
theorem exists_ctm_not_diamond : ∃ M : CTM.{u}, ¬ DiamondIn M.carrier :=
  let ⟨M, _, _, _, h, _⟩ := exists_ctm_cohen_aleph2.{u}; ⟨M, h⟩

/-- Model existence for `¬ (𝔱 = 𝔠)`. -/
theorem exists_ctm_not_towerNumberEqContinuum :
    ∃ M : CTM.{u}, ¬ TowerNumberEqContinuumIn M.carrier :=
  let ⟨M, _, _, _, _, h⟩ := exists_ctm_cohen_aleph2.{u}; ⟨M, h⟩

end TopologyByExample.Forcing

end

end _Consolidated_001

-- Source: TopologyByExample.Forcing.Internal.Functions
section _Consolidated_002

/-!
# Functions, injections and countable sets in a transitive model

General facts about functions coded as `ZFSet`s and about a transitive model `M`, used in the
study of the small precaliber principle:

* `union_mem_aleph1In`: the countable ordinals of `M` are closed under binary unions;
* `subset_of_subset_of_subset_isFunction`, `eq_of_subset_of_dom_eq`: two functions contained in
  a common function are comparable, and equal when their domains agree;
* `exists_domFunction`: for a set in `M` of functions on countable ordinals, the set of domains
  and the function taking a member to its domain belong to `M`;
* `hasInjectionIn_of_isInjection_restrict`: restricting an injection of `M`;
* `exists_isCountableIn_image`: the image of a set countable in `M` under a function of `M` is
  countable in `M`.

The proof of `union_mem_aleph1In` follows an argument that appears inline in
`TopologyByExample.Forcing.Examples.MartinAxiom` (written by Gemini, Google's AI model, working
under the direction of David R. MacIver).

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The union of two countable ordinals of `M` is a countable ordinal of `M`. -/
theorem union_mem_aleph1In {α β : ZFSet.{u}} (hα : α ∈ aleph1In M) (hβ : β ∈ aleph1In M) :
    α ∪ β ∈ aleph1In M := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα)
      (isOrdinal_aleph1In.mem hβ) with hlt | rfl | hgt
  · have hEq : α ∪ β = β := ZFSet.ext fun z => by
      rw [ZFSet.mem_union]
      exact ⟨fun h => h.elim (fun hz => (isOrdinal_aleph1In.mem hβ).isTransitive _ hlt hz) id,
        Or.inr⟩
    rw [hEq]; exact hβ
  · have hEq : α ∪ α = α := ZFSet.ext fun z => by
      rw [ZFSet.mem_union]; exact ⟨fun h => h.elim id id, Or.inl⟩
    rw [hEq]; exact hα
  · have hEq : α ∪ β = α := ZFSet.ext fun z => by
      rw [ZFSet.mem_union]
      exact ⟨fun h => h.elim id (fun hz => (isOrdinal_aleph1In.mem hα).isTransitive _ hgt hz),
        Or.inl⟩
    rw [hEq]; exact hα

/-- If two functions are contained in a common function, the one with the smaller domain is
contained in the other. -/
theorem subset_of_subset_of_subset_isFunction {α β c s t r : ZFSet.{u}}
    (hsF : ZFSet.IsFunc α c s) (htF : ZFSet.IsFunc β c t) (hr : IsFunction r) (hsr : s ⊆ r)
    (htr : t ⊆ r) (hαβ : α ⊆ β) : s ⊆ t := by
  intro z hz
  obtain ⟨γ, hγ, b, -, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
  obtain ⟨b', hb', -⟩ := htF.2 γ (hαβ hγ)
  rwa [hr.2 γ b b' (hsr hz) (htr hb')]

/-- A function contained in a function with the same domain is equal to it. -/
theorem eq_of_subset_of_dom_eq {α β c s t : ZFSet.{u}} (hsF : ZFSet.IsFunc α c s)
    (htF : ZFSet.IsFunc β c t) (hst : s ⊆ t) (hdom : dom s = dom t) : s = t := by
  have hβα : β ⊆ α := by
    rw [← dom_eq_of_isFunc hsF, ← dom_eq_of_isFunc htF, hdom]
  have hts : t ⊆ s := subset_of_subset_of_subset_isFunction htF hsF (isFunction_of_isFunc htF)
    (fun _ h => h) hst hβα
  exact ZFSet.ext fun z => ⟨fun h => hst h, fun h => hts h⟩

/-- For a set `Z ∈ M` of functions on countable ordinals of `M`, the set of their domains and
the function sending a member of `Z` to its domain belong to `M`. -/
theorem exists_domFunction {T Z : ZFSet.{u}}
    (hT : ∀ t ∈ T, ∃ α ∈ aleph1In M, ZFSet.IsFunc α (zfNat.{u} 2) t) (hZM : Z ∈ M)
    (hZT : Z ⊆ T) :
    ∃ W ∈ M, W ⊆ aleph1In M ∧ (∀ α, α ∈ W ↔ ∃ t ∈ Z, dom t = α) ∧
      ∃ g ∈ M, ZFSet.IsFunc Z W g ∧ ∀ t α, ZFSet.pair t α ∈ g ↔ t ∈ Z ∧ dom t = α := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  let W := ZFSet.sep (fun α => ∃ t ∈ Z, dom t = α) (aleph1In M)
  have hWM : W ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, (∀ x ∈ dom t, x ∈ ρ 0) ∧ (∀ x ∈ ρ 0, x ∈ dom t)) :=
      PureDelta0.bex 1 ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
        (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)))
    have hD1 := hRaw.toDefinable1 (M := M) [Z] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ hZM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact exists_congr fun t => and_congr_right fun _ =>
        ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
          fun h => ⟨fun x hx => h ▸ hx, fun x hx => h.symm ▸ hx⟩⟩) hω1M
  have hdom : ∀ t ∈ Z, dom t ∈ aleph1In M := fun t ht => by
    obtain ⟨α, hα, hF⟩ := hT t (hZT ht)
    rw [dom_eq_of_isFunc hF]; exact hα
  have hWiff : ∀ α, α ∈ W ↔ ∃ t ∈ Z, dom t = α := fun α =>
    ⟨fun h => (ZFSet.mem_sep.mp h).2, fun ⟨t, ht, h⟩ => ZFSet.mem_sep.mpr ⟨h ▸ hdom t ht, t, ht, h⟩⟩
  let g := ZFSet.sep (fun pr => ∃ t ∈ Z, ∃ α ∈ W, pr = ZFSet.pair t α ∧ dom t = α)
    (ZFSet.prod Z W)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair t α ∧
          (∀ x ∈ dom t, x ∈ α) ∧ (∀ x ∈ α, x ∈ dom t)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball_dom 1 (PureDelta0.mem 0 1)).and
          (PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)))))
    have hD1 := hRaw.toDefinable1 (M := M) [Z, W] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hZM
      · exact hWM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      exact exists_congr fun t => and_congr_right fun _ => exists_congr fun α =>
        and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
            fun h => ⟨fun x hx => h ▸ hx, fun x hx => h.symm ▸ hx⟩⟩)
      (TransitiveModel.prod_mem hZM hWM)
  have hgiff : ∀ t α, ZFSet.pair t α ∈ g ↔ t ∈ Z ∧ dom t = α := by
    intro t α
    constructor
    · intro h
      obtain ⟨-, t', ht', α', -, hpq, hd⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      exact ⟨ht', hd⟩
    · rintro ⟨ht, hd⟩
      have hαW : α ∈ W := (hWiff α).mpr ⟨t, ht, hd⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hαW⟩, t, ht, α, hαW, rfl, hd⟩
  exact ⟨W, hWM, ZFSet.sep_subset, hWiff, g, hgM,
    ⟨ZFSet.sep_subset, fun t ht => ⟨dom t, (hgiff _ _).mpr ⟨ht, rfl⟩,
      fun w hw => ((hgiff _ _).mp hw).2.symm⟩⟩, hgiff⟩

/-- The restriction of an injection in `M` to a subset of its domain in `M`, with a codomain in
`M` containing the values, is an injection in `M`. -/
theorem hasInjectionIn_of_isInjection_restrict {a b a' b' f : ZFSet.{u}} (hfM : f ∈ M)
    (hf : IsInjection a b f) (ha' : a' ∈ M) (hsub : a' ⊆ a) (hb' : b' ∈ M) (hb'sub : b' ⊆ b)
    (hmaps : ∀ x ∈ a', ∃ y ∈ b', ZFSet.pair x y ∈ f) : HasInjectionIn M a' b' := by
  refine ⟨ZFSet.prod a' b' ∩ f, TransitiveModel.inter_mem (TransitiveModel.prod_mem ha' hb') hfM,
    ⟨fun z hz => (ZFSet.mem_inter.mp hz).1, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ y hy h₁ h₂ => ?_⟩
  · obtain ⟨y, hy, hxy⟩ := hmaps x hx
    exact ⟨y, ZFSet.mem_inter.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, hxy⟩, fun w hw =>
      (isFunction_of_isFunc hf.1).2 x w y (ZFSet.mem_inter.mp hw).2 hxy⟩
  · exact hf.2 x₁ (hsub hx₁) x₂ (hsub hx₂) y (hb'sub hy) (ZFSet.mem_inter.mp h₁).2
      (ZFSet.mem_inter.mp h₂).2

/-- The image under a function in `M` of a subset of its domain that is countable in `M` is
contained in a subset of the codomain that is countable in `M`. -/
theorem exists_isCountableIn_image {a b f Z : ZFSet.{u}} (hfM : f ∈ M)
    (hf : ZFSet.IsFunc a b f) (hbM : b ∈ M) (hZM : Z ∈ M) (hZa : Z ⊆ a)
    (hZc : IsCountableIn M Z) :
    ∃ W ∈ M, W ⊆ b ∧ IsCountableIn M W ∧ ∀ x ∈ Z, ∀ y, ZFSet.pair x y ∈ f → y ∈ W := by
  let W := ZFSet.sep (fun y => ∃ x ∈ Z, ZFSet.pair x y ∈ f) b
  have hWM : W ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ x ∈ ρ 1, ZFSet.pair x (ρ 0) ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
    have hD1 := hRaw.toDefinable1 (M := M) [Z, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hZM
      · exact hfM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hbM
  have hfn := isFunction_of_isFunc hf
  have hval : ∀ x ∈ Z, ∀ y, ZFSet.pair x y ∈ f → y ∈ W := fun x hx y hxy =>
    ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hf.1 hxy)).2, x, hx, hxy⟩
  refine ⟨W, hWM, ZFSet.sep_subset, ?_, hval⟩
  refine isCountableIn_of_hasSurjectionIn hWM hZM ⟨ZFSet.prod Z W ∩ f,
    TransitiveModel.inter_mem (TransitiveModel.prod_mem hZM hWM) hfM,
    ⟨fun z hz => (ZFSet.mem_inter.mp hz).1, fun x hx => ?_⟩, fun y hy => ?_⟩ hZc
  · obtain ⟨y, hxy, -⟩ := hf.2 x (hZa hx)
    exact ⟨y, ZFSet.mem_inter.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hval x hx y hxy⟩, hxy⟩,
      fun w hw => hfn.2 x w y (ZFSet.mem_inter.mp hw).2 hxy⟩
  · obtain ⟨-, x, hx, hxy⟩ := ZFSet.mem_sep.mp hy
    exact ⟨x, hx, ZFSet.mem_inter.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, hxy⟩⟩

end TopologyByExample.Forcing

end

end _Consolidated_002
