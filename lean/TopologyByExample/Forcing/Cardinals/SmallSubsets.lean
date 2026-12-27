/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Hessenberg
public import TopologyByExample.Forcing.Cardinals.Powerset
public import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Forcing.Cardinals.Regular
import TopologyByExample.Forcing.Definability.PureBridges

/-!
# Families of small sets under GCH

Under the generalized continuum hypothesis in a transitive model a set of size at most `ℵ₂` has at
most `ℵ₂` subsets of size at most `ℵ₁`, and there are at most `ℵ₃` functions from `ω₂` to `ω₂`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- Under `GCH`, a set of subsets of `X` which all have size at most `ℵ₁` has size at most `ℵ₂`, if
`X` has size at most `ℵ₂`. -/
theorem hasInjectionIn_aleph2_of_small_subsets_of_gch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {S X : ZFSet.{u}} (hSM : S ∈ M) (hXM : X ∈ M)
    (hX2 : HasInjectionIn M X (aleph2In M))
    (hSub : S ⊆ TransitiveModel.powersetIn M X)
    (hSmall : ∀ A ∈ S, HasInjectionIn M A (aleph1In M)) :
    HasInjectionIn M S (aleph2In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW2 : ZFSet.omega.{u} ∈ aleph2In M :=
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
      (mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega)
  have h2Reg : IsRegularCardinalIn M (aleph2In M) :=
    (isRegularCardinalIn_cardSuccIn h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)).1
  obtain ⟨e, heM, heInj⟩ := hX2
  -- Build the family `F_pow : β ↦ powersetIn M β` for `β ∈ ω₂`, whose union `U` has size `≤ ℵ₂`.
  have hPowDef : Definable2 M (fun β P => P = TransitiveModel.powersetIn M β) := by
    refine (DefinablePred.all ((PureDelta0.mem 0 2).toDefinablePred.iff
      (PureDelta0.subset 0 1).toDefinablePred)).of_iff fun ρ hρ => ?_
    simp only [envCons_zero, envCons_succ]
    constructor
    · intro hAll; ext A; rw [TransitiveModel.mem_powersetIn (hρ 0)]
      exact ⟨fun hA => ⟨hTrans (hρ 1) hA, (hAll A (hTrans (hρ 1) hA)).mp hA⟩,
        fun ⟨hAM, hASub⟩ => (hAll A hAM).mpr hASub⟩
    · intro hEq A hAM; rw [hEq, TransitiveModel.mem_powersetIn (hρ 0), and_iff_right hAM]
  obtain ⟨SPow, hSPowM, hSPowMem⟩ := TransitiveModel.replacement_of_definable hPowDef h2M
    fun β hβ => ⟨TransitiveModel.powersetIn M β,
      ⟨TransitiveModel.powersetIn_mem (hTrans h2M hβ), rfl⟩, fun _ ⟨_, h⟩ => h⟩
  let FPow := ZFSet.sep (fun pr => ∃ β ∈ aleph2In M, ∃ P ∈ SPow,
    pr = ZFSet.pair β P ∧ P = TransitiveModel.powersetIn M β) (ZFSet.prod (aleph2In M) SPow)
  have hFPowM : FPow ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans h2M (DefinablePred.bex_const hTrans hSPowM
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hPowDef.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem h2M hSPowM)
  have hFPowFunc : ZFSet.IsFunc (aleph2In M) SPow FPow := by
    refine ⟨ZFSet.sep_subset, fun β hβ => ?_⟩
    have hPM := TransitiveModel.powersetIn_mem (hTrans h2M hβ)
    have hPS : TransitiveModel.powersetIn M β ∈ SPow := (hSPowMem _).mpr ⟨hPM, β, hβ, rfl⟩
    refine ⟨TransitiveModel.powersetIn M β, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hPS⟩, β, hβ, _, hPS, rfl, rfl⟩, fun P' hP' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, hP'Eq⟩ := ZFSet.mem_sep.mp hP'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hP'Eq
  let U := ZFSet.sUnion (ran FPow)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hFPowM)
  have hUInj2 : HasInjectionIn M U (aleph2In M) := by
    refine hasInjectionIn_sUnion_of_indexed_card h2M isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2) h2M (hasInjectionIn_refl h2M) hFPowM
      (isFunction_of_isFunc hFPowFunc) (dom_eq_of_isFunc hFPowFunc) fun β hβ => ?_
    have hApp : apply FPow β = TransitiveModel.powersetIn M β := apply_eq_of_mem
      (isFunction_of_isFunc hFPowFunc) (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, (hSPowMem _).mpr
          ⟨TransitiveModel.powersetIn_mem (hTrans h2M hβ), β, hβ, rfl⟩⟩,
          β, hβ, _, (hSPowMem _).mpr ⟨TransitiveModel.powersetIn_mem (hTrans h2M hβ), β, hβ, rfl⟩,
          rfl, rfl⟩)
    rw [hApp]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hTrans h2M hβ))
      (TransitiveModel.powersetIn_mem h1M) h2M
      (hasInjectionIn_powersetIn_of_hasInjectionIn (hTrans h2M hβ) h1M
        (hasInjectionIn_of_mem_cardSuccIn h1M hβ))
      (hGCH (aleph1In M) h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  -- Map `A ∈ S` injectively into `U` via `A ↦ e[A]`.
  let Φ := ZFSet.sep (fun pr => ∃ A ∈ S, ∃ B ∈ U, pr = ZFSet.pair A B ∧
    (∀ y ∈ B, ∃ x ∈ A, ZFSet.pair x y ∈ e) ∧ ∀ x ∈ A, ∀ y ∈ aleph2In M, ZFSet.pair x y ∈ e → y ∈ B)
    (ZFSet.prod S U)
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=S, 2=U, 3=e, 4=ω₂`
        ∃ A ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair A B ∧
          (∀ y ∈ B, ∃ x ∈ A, ZFSet.pair x y ∈ ρ 3) ∧
          ∀ x ∈ A, ∀ y ∈ ρ 4, ZFSet.pair x y ∈ ρ 3 → y ∈ B) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 7))).and
          (PureDelta0.ball 1 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 7).imp
            (PureDelta0.mem 0 2)))))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 (M := M)
      [S, U, e, aleph2In M] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hSM hUM)
  have hSInjU : HasInjectionIn M S U := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun A hAS => ?_⟩, fun A₁ hA₁ A₂ hA₂ B _ h1 h2 => ?_⟩
    · have hAX := (TransitiveModel.mem_powersetIn hXM).mp (hSub hAS)
      let B := ran (restrict e A)
      have hBM : B ∈ M := ran_mem (restrict_mem heM hAX.1)
      have hBMem : ∀ y, y ∈ B ↔ ∃ x ∈ A, ZFSet.pair x y ∈ e := fun y => by
        simp only [B, mem_ran, mem_restrict]
        exact ⟨fun ⟨x, hxe, x', hx'A, y', hEq⟩ =>
            let ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; ⟨x, hx'A, hxe⟩,
          fun ⟨x, hxA, hxe⟩ => ⟨x, hxe, x, hxA, y, rfl⟩⟩
      have hBSub2 : B ⊆ aleph2In M := fun y hy =>
        let ⟨_, _, hxe⟩ := (hBMem y).mp hy; (ZFSet.pair_mem_prod.mp (heInj.1.1 hxe)).2
      have hBInj1 : HasInjectionIn M B (aleph1In M) := by
        refine hasInjectionIn_trans hBM hAX.1 h1M (hasInjectionIn_of_hasSurjectionIn hBM hAX.1
          ⟨restrict e A, restrict_mem heM hAX.1, ⟨fun z hz => by
              obtain ⟨hze, x, hxA, y, rfl⟩ := mem_restrict.mp hz
              exact ZFSet.pair_mem_prod.mpr ⟨hxA, (hBMem y).mpr ⟨x, hxA, hze⟩⟩,
            fun x hxA => let ⟨y, hxy, hu⟩ := heInj.1.2 x (hAX.2 hxA)
              ⟨y, pair_mem_restrict.mpr ⟨hxy, hxA⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩⟩,
            fun y hy => let ⟨x, hxA, hxe⟩ := (hBMem y).mp hy
              ⟨x, hxA, pair_mem_restrict.mpr ⟨hxe, hxA⟩⟩⟩) (hSmall A hAS)
      obtain ⟨β, hβ2, hβBnd⟩ := exists_bound_lt_of_regular h2M h2Reg hW2 hBM hBSub2
        ⟨aleph1In M, aleph1In_mem_aleph2In, hBInj1⟩
      have hBU : B ∈ U := ZFSet.mem_sUnion.mpr ⟨TransitiveModel.powersetIn M β,
        mem_ran.mpr ⟨β, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hβ2, (hSPowMem _).mpr ⟨TransitiveModel.powersetIn_mem (hTrans h2M hβ2), β, hβ2, rfl⟩⟩,
          β, hβ2, _, (hSPowMem _).mpr
            ⟨TransitiveModel.powersetIn_mem (hTrans h2M hβ2), β, hβ2, rfl⟩,
          rfl, rfl⟩⟩,
        (TransitiveModel.mem_powersetIn (hTrans h2M hβ2)).mpr ⟨hBM, hβBnd⟩⟩
      refine ⟨B, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hAS, hBU⟩, A, hAS, B, hBU, rfl,
        fun y hy => (hBMem y).mp hy, fun x hxA y _ hxy => (hBMem y).mpr ⟨x, hxA, hxy⟩⟩,
        fun B' hB' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hB'1, hB'2⟩ := ZFSet.mem_sep.mp hB'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      ext y; rw [hBMem y]
      exact ⟨hB'1 y, fun ⟨x, hxA, hxy⟩ =>
        hB'2 x hxA y (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2 hxy⟩
    · obtain ⟨_, _, _, _, _, hEq1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨_, _, _, _, _, hEq2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      have hX1 := ((TransitiveModel.mem_powersetIn hXM).mp (hSub hA₁)).2
      have hX2' := ((TransitiveModel.mem_powersetIn hXM).mp (hSub hA₂)).2
      ext x; constructor
      · intro hx1
        obtain ⟨y, hxy, _⟩ := heInj.1.2 x (hX1 hx1)
        have hy2 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
        obtain ⟨x', hx'2, hx'y⟩ := h2a y (h1b x hx1 y hy2 hxy)
        exact (heInj.2 x (hX1 hx1) x' (hX2' hx'2) y hy2 hxy hx'y) ▸ hx'2
      · intro hx2
        obtain ⟨y, hxy, _⟩ := heInj.1.2 x (hX2' hx2)
        have hy2 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
        obtain ⟨x', hx'1, hx'y⟩ := h1a y (h2b x hx2 y hy2 hxy)
        exact (heInj.2 x (hX2' hx2) x' (hX1 hx'1) y hy2 hxy hx'y) ▸ hx'1
  exact hasInjectionIn_trans hSM hUM h2M hSInjU hUInj2

/-- Under `GCH`, `|funsIn M ω₂ ω₂| ≤ ℵ₃`. -/
theorem hasInjectionIn_funsIn_aleph2_aleph2_of_gch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph2In M) (aleph2In M)) (aleph3In M) := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have h3M : aleph3In M ∈ M := aleph3In_mem
  have hProdM := TransitiveModel.prod_mem h2M h2M
  exact hasInjectionIn_trans (TransitiveModel.funsIn_mem h2M h2M)
    (TransitiveModel.powersetIn_mem hProdM) h3M
    (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem h2M h2M) fun f hf =>
      let ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn h2M h2M).mp hf
      (TransitiveModel.mem_powersetIn hProdM).mpr ⟨hfM, hfFunc.1⟩)
    (hasInjectionIn_trans (TransitiveModel.powersetIn_mem hProdM)
      (TransitiveModel.powersetIn_mem h2M) h3M
      (hasInjectionIn_powersetIn_of_hasInjectionIn hProdM h2M
        (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2)))
      (hGCH (aleph2In M) h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2)))

end TopologyByExample.Forcing
