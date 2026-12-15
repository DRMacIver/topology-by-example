/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.HigherSouslinGCH
import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Adding finitely indexed alephs of Cohen reals over CH

If CH holds, each uncountable finite-index aleph κ satisfies κ^ω = κ.
A ccc poset of size at most κ therefore has at most κ antichains, and
the same bound holds for countable sequences of antichains. Applying
this to the names for reals gives the upper bound for the continuum
after adding κ Cohen reals. In particular, we can make the continuum
ℵ₇ even when the ground model has a large power set of ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem definable2_funsIn_omega :
    Definable2 M (fun β F => F = TransitiveModel.funsIn M ZFSet.omega β) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hDef : DefinablePred M (fun ρ =>
      ∀ f ∈ M, f ∈ ρ 1 ↔ ZFSet.IsFunc ZFSet.omega (ρ 0) f) :=
    DefinablePred.all (((Delta0Pred.mem hNe 0 2).iff
      ((Delta0Pred.isFunc hT hNe 0 2 1).spec hW)).toDefinable)
  refine hDef.of_iff fun ρ hρ => ?_
  constructor
  · intro h
    ext f
    rw [TransitiveModel.mem_funsIn hW (hρ 0)]
    exact ⟨fun hf => ⟨hT (hρ 1) hf, (h f (hT (hρ 1) hf)).mp hf⟩,
      fun ⟨hfM, hf⟩ => (h f hfM).mpr hf⟩
  · intro h f hf
    rw [h, TransitiveModel.mem_funsIn hW (hρ 0)]
    exact and_iff_right hf

/-- If κ is infinite and κ^ω = κ, then (κ⁺)^ω = κ⁺ by boundedness in κ⁺. -/
private theorem hasInjectionIn_funsIn_omega_cardSucc {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hκ : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ)
    (hPow : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) κ) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (cardSuccIn M κ))
      (cardSuccIn M κ) := by
  let θ := cardSuccIn M κ
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hθM : θ ∈ M := cardSuccIn_mem hκM
  obtain ⟨hReg, hWθ⟩ := isRegularCardinalIn_cardSuccIn hκM hκ hωκ
  have hWsub : ZFSet.omega ⊆ θ := hReg.1.1.isTransitive _ hWθ
  have hκθ : κ ⊆ θ := hReg.1.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκ.1)
  obtain ⟨F, hFM, hFn, hDom, hApp⟩ := mkFuncIn_mem hθM
    (fun β hβ => TransitiveModel.funsIn_mem hW (hT hθM hβ)) definable2_funsIn_omega
  have hSub : TransitiveModel.funsIn M ZFSet.omega θ ⊆ ZFSet.sUnion (ran F) := by
    intro f hf
    obtain ⟨hfM, hfFn⟩ := (TransitiveModel.mem_funsIn hW hθM).mp hf
    obtain ⟨β, hβ, hb⟩ := hReg.2.2 ZFSet.omega hWθ f hfM hfFn
    have hβM := hT hθM hβ
    refine ZFSet.mem_sUnion.mpr ⟨apply F β, mem_ran.mpr
      ⟨β, pair_apply_mem hFn (by rw [hDom]; exact hβ)⟩, ?_⟩
    rw [hApp β hβ, TransitiveModel.mem_funsIn hW hβM]
    refine ⟨hfM, fun z hz => ?_, hfFn.2⟩
    obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfFn.1 hz)
    have hy : y = apply f n := (apply_eq_of_mem (isFunction_of_isFunc hfFn) hz).symm
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy.symm ▸ hb n hn⟩
  refine hasInjectionIn_trans (TransitiveModel.funsIn_mem hW hθM)
    (TransitiveModel.sUnion_mem (ran_mem hFM)) hθM
    (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem hW hθM) hSub)
    (hasInjectionIn_sUnion_of_indexed_card hθM hReg.1 hWsub hθM (hasInjectionIn_refl hθM)
      hFM hFn hDom fun β hβ => ?_)
  rw [hApp β hβ]
  have hβM := hT hθM hβ
  exact hasInjectionIn_trans (TransitiveModel.funsIn_mem hW hβM)
    (TransitiveModel.funsIn_mem hW hκM) hθM
    (hasInjectionIn_funsIn_of_codomain hW hβM hκM (hasInjectionIn_of_mem_cardSuccIn hκM hβ))
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem hW hκM) hκM hθM hPow
      (hasInjectionIn_of_subset hκM hκθ))

/-- Under CH, every positive finite-index aleph is closed under countable powers. -/
theorem hasInjectionIn_funsIn_omega_alephNat_of_ch (hCH : CHIn M) (n : ℕ) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (alephNatIn M (n + 1)))
      (alephNatIn M (n + 1)) := by
  induction n with
  | zero => exact hasInjectionIn_funsIn_omega_aleph1_of_ch hCH
  | succ n ih =>
    exact hasInjectionIn_funsIn_omega_cardSucc (alephNatIn_mem (n + 1))
      (isCardinalIn_alephNatIn (n + 1)) (omega_subset_alephNatIn (n + 1)) ih

private theorem definable2_rangeMap : Definable2 M (fun f S => S = ran f) := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 1, z ∈ ran (ρ 0)) ∧ (∀ z ∈ ran (ρ 0), z ∈ ρ 1)) :=
    (PureDelta0.ball 1 (PureDelta0.mem_ran 0 1)).and
      (PureDelta0.ball_ran 0 (PureDelta0.mem 0 2))
  refine (hRaw.toDefinablePred (M := M)).of_iff fun _ _ => ?_
  exact ⟨fun ⟨h, h'⟩ => ZFSet.ext fun z => ⟨h z, h' z⟩,
    fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩

/-- A ccc poset of size at most κ has at most κ antichains when κ^ω = κ. -/
theorem hasInjectionIn_antichains_of_countable_power {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hκ : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ)
    (hPow : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) κ)
    (P : ForcingPoset M) (hccc : HasCCC M P) (hP : HasInjectionIn M P.P κ) :
    HasInjectionIn M (antichainsIn M P) κ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hF := TransitiveModel.funsIn_mem hW P.P_mem
  have hFκ := hasInjectionIn_trans hF (TransitiveModel.funsIn_mem hW hκM) hκM
    (hasInjectionIn_funsIn_of_codomain hW P.P_mem hκM hP) hPow
  obtain ⟨R, hRM, hFn, hDom, hApp⟩ := mkFuncIn_mem hF
    (fun f hf => ran_mem (TransitiveModel.trans hF hf)) definable2_rangeMap
  have hSurj : HasSurjectionIn M (TransitiveModel.funsIn M ZFSet.omega P.P) (ran R) := by
    rw [← hDom]
    refine ⟨R, hRM, hFn.isFunc_dom_ran, fun S hS => ?_⟩
    obtain ⟨f, hf⟩ := mem_ran.mp hS
    exact ⟨f, mem_dom.mpr ⟨S, hf⟩, hf⟩
  have hRκ := hasInjectionIn_trans (ran_mem hRM) hF hκM
    (hasInjectionIn_of_hasSurjectionIn (ran_mem hRM) hF hSurj) hFκ
  have hSing := TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
  have hSingκ : HasInjectionIn M ({(∅ : ZFSet.{u})} : ZFSet.{u}) κ :=
    hasInjectionIn_of_subset hSing fun x hx => (ZFSet.mem_singleton.mp hx) ▸ hωκ ZFSet.omega_zero
  have hSub : antichainsIn M P ⊆ {∅} ∪ ran R := by
    intro A hA
    obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn P).mp hA
    rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, ha⟩
    · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_singleton.mpr rfl))
    obtain ⟨f, hf, hr⟩ :=
      exists_funsIn_ran_eq_of_isCountableIn hAM P.P_mem hAnti.1 (hccc A hAM hAnti) ha
    refine ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr ⟨f, ?_⟩))
    rw [← hr, ← hApp f hf]
    exact pair_apply_mem hFn (by rw [hDom]; exact hf)
  exact hasInjectionIn_trans (antichainsIn_mem P) (TransitiveModel.union_mem hSing (ran_mem hRM))
    hκM (hasInjectionIn_of_subset (antichainsIn_mem P) hSub)
    (hasInjectionIn_union_of_card hκM hκ hωκ hSing (ran_mem hRM) hSingκ hRκ)

/-- Over CH, adding ℵ_(n+1) Cohen reals makes the continuum exactly ℵ_(n+1). -/
theorem cohenPoset_alephNat_continuumEqAlephNat_of_ch (M : CTM.{u}) (hCH : CHIn M.carrier)
    (n : ℕ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (alephNatIn M.carrier (n + 1))
      (alephNatIn_mem (n + 1))) G) :
    let N := (M.extend (cohenPoset M.carrier (alephNatIn M.carrier (n + 1))
      (alephNatIn_mem (n + 1))) hG).carrier
    HasInjectionIn N (alephNatIn N (n + 1)) (TransitiveModel.powersetIn N ZFSet.omega) ∧
    HasInjectionIn N (TransitiveModel.powersetIn N ZFSet.omega) (alephNatIn N (n + 1)) := by
  have hκM := alephNatIn_mem (M := M.carrier) (n + 1)
  have hκ := isCardinalIn_alephNatIn (M := M.carrier) (n + 1)
  have hωκ := omega_subset_alephNatIn (M := M.carrier) (n + 1)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  let P := cohenPoset M.carrier (alephNatIn M.carrier (n + 1)) hκM
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hκM
  have hPow := hasInjectionIn_funsIn_omega_alephNat_of_ch hCH n
  have hAnt := hasInjectionIn_antichains_of_countable_power hκM hκ hωκ hPow P hccc
    (hasInjectionIn_cohenPoset_card hκM hκ hωκ)
  have hNames := TransitiveModel.funsIn_mem hW (antichainsIn_mem P)
  obtain ⟨f, hfM, hfInj⟩ := hasInjectionIn_trans hNames (TransitiveModel.funsIn_mem hW hκM) hκM
    (hasInjectionIn_funsIn_of_codomain hW (antichainsIn_mem P) hκM hAnt) hPow
  have hUpper := ccc_powersetIn_injects_funsIn_antichains M P hG hW
  have hLower := cohenPoset_hasInjectionIn_powersetIn_omega M hκM hG
  have hEq := ccc_alephNatIn_eq M P hccc hG (n + 1)
  dsimp only
  rw [hEq]
  exact ⟨hLower, hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    (subset_genericExtension P hG.one_mem hNames) (subset_genericExtension P hG.one_mem hκM)
    hUpper ⟨f, subset_genericExtension P hG.one_mem hfM, hfInj⟩⟩

/-- The ℵ₇ case used for the large power of the continuum. -/
theorem cohenPoset_aleph7_continuumEqAleph7_of_ch (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (alephNatIn M.carrier 7) (alephNatIn_mem 7)) G) :
    let N := (M.extend (cohenPoset M.carrier (alephNatIn M.carrier 7)
      (alephNatIn_mem 7)) hG).carrier
    HasInjectionIn N (alephNatIn N 7) (TransitiveModel.powersetIn N ZFSet.omega) ∧
    HasInjectionIn N (TransitiveModel.powersetIn N ZFSet.omega) (alephNatIn N 7) :=
  cohenPoset_alephNat_continuumEqAlephNat_of_ch M hCH 6 hG

assert_standard_axioms cohenPoset_aleph7_continuumEqAleph7_of_ch

end TopologyByExample.Forcing
