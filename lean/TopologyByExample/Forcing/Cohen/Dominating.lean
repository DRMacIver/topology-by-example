/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Continuum
public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.TowerLength
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.BoundingNumber
public import TopologyByExample.Forcing.Cohen.Precaliber
public import TopologyByExample.Forcing.Cohen.Profiles
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.Logic.CountableModels
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.LadderChain
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.Preservation.PowerBounds
public import TopologyByExample.Forcing.Sentences.BlocksReals
import Mathlib.Tactic.TypeStar
import TopologyByExample.Forcing.Cohen.Gaps

/-!
# Cohen reals and dominating families

After adding `ℵ₂` or more Cohen reals no family of size `ℵ₁` is dominating.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section DominatingNumber

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Cohen Separation: `¬ (𝔡 = ℵ₁)` in `M[Add(ω, κ)]` for `|κ| ≥ ℵ₂` -/

/-- Support of a nice antichain map `Φ : (ω₁ × (ω × ω)) → antichainsIn M (Add(ω, κ))` has size `≤
ℵ₁^M` inside `M`. -/
private theorem rnd_cohen_family_support_aleph1 {κ Φ : ZFSet.{u}} (hκM : κ ∈ M)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M
      (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
      (antichainsIn M (cohenPoset M κ hκM))) :
    let I := ZFSet.sep (fun ξ =>
      ∃ u ∈ ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
      ∃ p ∈ apply Φ u, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
        ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ
    I ∈ M ∧ HasInjectionIn M I (aleph1In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hWW := TransitiveModel.prod_mem hW hW
  let Dom := ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem h1M hWW
  let poset := cohenPoset M κ hκM
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  have hDomInj1 : HasInjectionIn M Dom (aleph1In M) :=
    hasInjectionIn_trans hDomM (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map h1M hWW h1M h1M (hasInjectionIn_refl h1M)
        (hasInjectionIn_trans hWW hW h1M hasInjectionIn_omega_prod_omega
          (hasInjectionIn_of_subset hW omega_subset_aleph1In)))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  let U := ZFSet.sUnion (ran Φ)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hΦM)
  have hRanInj1 : HasInjectionIn M (ran Φ) (aleph1In M) :=
    hasInjectionIn_trans (ran_mem hΦM) hDomM h1M
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hΦM) hDomM
        ⟨Φ, hΦM, ⟨fun z hz => by
          obtain ⟨u, hu, A, _, rfl⟩ := ZFSet.mem_prod.mp (hΦFunc.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hu, mem_ran.mpr ⟨u, hz⟩⟩, hΦFunc.2⟩,
         fun A hA => let ⟨u, huA⟩ := mem_ran.mp hA
          ⟨u, (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).1, huA⟩⟩) hDomInj1
  have hUInj1 : HasInjectionIn M U (aleph1In M) :=
    hasInjectionIn_sUnion_of_aleph1 (ran_mem hΦM) hRanInj1 fun A hA => by
      obtain ⟨u, huA⟩ := mem_ran.mp hA
      obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).2
      exact hasInjectionIn_trans hAM hW h1M (cohenPoset_hasCCC hκM A hAM hAnti)
        (hasInjectionIn_of_subset hW omega_subset_aleph1In)
  let E := ZFSet.sUnion U
  have hEM : E ∈ M := TransitiveModel.sUnion_mem hUM
  have hEInj1 : HasInjectionIn M E (aleph1In M) :=
    hasInjectionIn_sUnion_of_aleph1 hUM hUInj1 fun p hpU => by
      obtain ⟨A, hAF, hpA⟩ := ZFSet.mem_sUnion.mp hpU
      obtain ⟨u, huA⟩ := mem_ran.mp hAF
      have hpP := ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).2).2.1 hpA
      obtain ⟨hpM, _, hpFn, hpFin⟩ := (mem_cohenPoset_P hκM).mp hpP
      have hDomCnt : IsCountableIn M (dom p) := isCountableIn_of_isFiniteIn (dom_mem hpM) hpFin
      let g := ZFSet.sep (fun pr => ∃ x ∈ dom p, ∃ z ∈ p, ∃ y ∈ ran p,
          pr = ZFSet.pair x z ∧ z = ZFSet.pair x y) (ZFSet.prod (dom p) p)
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ∃ z ∈ ρ 2, ∃ y ∈ ρ 3, ρ 0 = ZFSet.pair x z ∧ z = ZFSet.pair x y) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
            ((PureDelta0.isPair 2 1 3).and (PureDelta0.isPair 2 0 1))))
        have hD1 := hRaw.toDefinable1 (M := M) [dom p, p, ran p] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact dom_mem hpM
          · exact hpM
          · exact ran_mem hpM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem (dom_mem hpM) hpM)
      have hpCnt : IsCountableIn M p :=
        isCountableIn_of_hasSurjectionIn hpM (dom_mem hpM)
          ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hx => by
          obtain ⟨y, hxy⟩ := mem_dom.mp hx
          refine ⟨ZFSet.pair x y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hxy⟩,
            x, hx, ZFSet.pair x y, hxy, y, mem_ran.mpr ⟨x, hxy⟩, rfl, rfl⟩, fun z hz => ?_⟩
          obtain ⟨_, _, _, _, hz', y', _, hpr, rfl⟩ := ZFSet.mem_sep.mp hz
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
          rw [hpFn.2 x y' y hz' hxy]⟩, fun z hz => by
          obtain ⟨x, y, rfl⟩ := hpFn.1 z hz
          exact ⟨x, mem_dom.mpr ⟨y, hz⟩, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨mem_dom.mpr ⟨y, hz⟩, hz⟩, x, mem_dom.mpr ⟨y, hz⟩, ZFSet.pair x y, hz, y,
            mem_ran.mpr ⟨x, hz⟩, rfl, rfl⟩⟩⟩ hDomCnt
      exact hasInjectionIn_trans hpM hW h1M hpCnt
        (hasInjectionIn_of_subset hW omega_subset_aleph1In)
  let I := ZFSet.sep (fun ξ => ∃ u ∈ Dom, ∃ p ∈ apply Φ u, ∃ m ∈ ZFSet.omega.{u},
      ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ
  have hIEq : I = ZFSet.sep (fun ξ => ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair ξ m) b ∈ E) κ := by
    ext ξ; simp only [I, ZFSet.mem_sep]
    refine and_congr_right fun _ => ⟨?_, ?_⟩
    · rintro ⟨u, hu, p, hp, m, hm, b, hb, hmem⟩
      have huPair := pair_apply_mem (isFunction_of_isFunc hΦFunc)
        ((dom_eq_of_isFunc hΦFunc).symm ▸ hu)
      exact ⟨m, hm, b, hb, ZFSet.mem_sUnion.mpr ⟨p,
        ZFSet.mem_sUnion.mpr ⟨apply Φ u, mem_ran.mpr ⟨u, huPair⟩, hp⟩, hmem⟩⟩
    · rintro ⟨m, hm, b, hb, hmem⟩
      obtain ⟨p, hpU, hpm⟩ := ZFSet.mem_sUnion.mp hmem
      obtain ⟨A, hAF, hpA⟩ := ZFSet.mem_sUnion.mp hpU
      obtain ⟨u, huA⟩ := mem_ran.mp hAF
      have huDom := (ZFSet.pair_mem_prod.mp (hΦFunc.1 huA)).1
      have hAEq : apply Φ u = A := apply_eq_of_mem (isFunction_of_isFunc hΦFunc) huA
      exact ⟨u, huDom, p, hAEq.symm ▸ hpA, m, hm, b, hb, hpm⟩
  have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
    (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
        ⟨fun ⟨u, w, huw, hu, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
  have hIM : I ∈ M := by
    rw [hIEq]
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ m ∈ ρ 1, ∃ b ∈ ρ 2, ∃ z ∈ ρ 3, z = ZFSet.pair (ZFSet.pair (ρ 0) m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (hPP 3 2 1 0)))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, zfNat.{u} 2, E] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact exists_congr fun m => and_congr_right fun _ => exists_congr fun b =>
        and_congr_right fun _ => ⟨fun ⟨z, hz, hEq⟩ => hEq ▸ hz, fun hz => ⟨_, hz, rfl⟩⟩) hκM
  let E₀ := ZFSet.sep (fun z => ∃ ξ ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      z = ZFSet.pair (ZFSet.pair ξ m) b) E
  have hE₀M : E₀ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ m ∈ ρ 2, ∃ b ∈ ρ 3, ρ 0 = ZFSet.pair (ZFSet.pair ξ m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (hPP 2 1 0 3)))
    have hD1 := hRaw.toDefinable1 (M := M) [I, ZFSet.omega, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hEM
  let proj := ZFSet.sep (fun pr => ∃ z ∈ E₀, ∃ ξ ∈ I, ∃ m ∈ ZFSet.omega.{u},
      ∃ b ∈ zfNat.{u} 2, pr = ZFSet.pair z ξ ∧ z = ZFSet.pair (ZFSet.pair ξ m) b) (ZFSet.prod E₀ I)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ z ∈ ρ 1, ∃ ξ ∈ ρ 2, ∃ m ∈ ρ 3, ∃ b ∈ ρ 4,
          ρ 0 = ZFSet.pair z ξ ∧ z = ZFSet.pair (ZFSet.pair ξ m) b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 7
        ((PureDelta0.isPair 3 2 4).and (hPP 2 1 0 3)))))
    have hD1 := hRaw.toDefinable1 (M := M) [E₀, I, ZFSet.omega, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hE₀M hIM)
  have hSurj : HasSurjectionIn M E₀ I := by
    refine ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun ξ hξ => ?_⟩
    · obtain ⟨_, ξ, hξ, m, hm, b, hb, rfl⟩ := ZFSet.mem_sep.mp hz
      refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hξ⟩, _, hz, ξ, hξ, m, hm, b, hb,
        rfl, rfl⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, _, _, _, _, _, _, hpr, hEq⟩ := ZFSet.mem_sep.mp hξ'
      obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hpr
      rw [← h1] at hEq
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hEq).1).1.symm
    · have hξ' := hIEq ▸ hξ
      obtain ⟨_, m, hm, b, hb, hmem⟩ := ZFSet.mem_sep.mp hξ'
      have hzE₀ : ZFSet.pair (ZFSet.pair ξ m) b ∈ E₀ :=
        ZFSet.mem_sep.mpr ⟨hmem, ξ, hξ, m, hm, b, hb, rfl⟩
      exact ⟨_, hzE₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hzE₀, hξ⟩,
        _, hzE₀, ξ, hξ, m, hm, b, hb, rfl, rfl⟩⟩
  exact ⟨hIM, hasInjectionIn_trans hIM hE₀M h1M (hasInjectionIn_of_hasSurjectionIn hIM hE₀M hSurj)
    (hasInjectionIn_trans hE₀M hEM h1M (hasInjectionIn_of_subset hE₀M ZFSet.sep_subset) hEInj1)⟩

/-- Dense set `D ∈ M` forcing that the fresh Cohen gap function beats `Φ(α, ·)` above `N` (or that
`Φ(α, n)` is undefined for some `n ≥ N`). -/
private theorem rnd_cohen_anti_dom_dense {κ ξ₀ π Φ α N : ZFSet.{u}}
    (hκM : κ ∈ M) (hξ₀κ : ξ₀ ∈ κ) (hπM : π ∈ M)
    (hπInj : IsInjection (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} π)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M
      (ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
      (antichainsIn M (cohenPoset M κ hκM)))
    (hξ₀NotI : ∀ u ∈ ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
      ∀ p ∈ apply Φ u, ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
        ZFSet.pair (ZFSet.pair ξ₀ m) b ∉ p)
    (hα1 : α ∈ aleph1In M) (hNW : N ∈ ZFSet.omega.{u}) :
    let poset := cohenPoset M κ hκM
    let Dom := ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    let D := ZFSet.sep (fun q =>
      (∃ n ∈ ZFSet.omega.{u}, N ⊆ n ∧ ∃ m ∈ ZFSet.omega.{u},
        ∃ A ∈ ran Φ, (∃ u ∈ Dom, u = ZFSet.pair α (ZFSet.pair n m) ∧ ZFSet.pair u A ∈ Φ) ∧
        (∃ t ∈ A, poset.Le q t) ∧
        (∀ k ∈ insert m m, ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n k) j ∈ π ∧
          ZFSet.pair (ZFSet.pair ξ₀ j) (zfNat.{u} 0) ∈ q) ∧
        ∃ m1 ∈ ZFSet.omega.{u}, m1 = insert m m ∧
        ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n m1) j ∈ π ∧
          ZFSet.pair (ZFSet.pair ξ₀ j) (zfNat.{u} 1) ∈ q) ∨
      (∃ n ∈ ZFSet.omega.{u}, N ⊆ n ∧ ∀ m ∈ ZFSet.omega.{u},
        ∀ A ∈ ran Φ, (∃ u ∈ Dom, u = ZFSet.pair α (ZFSet.pair n m) ∧ ZFSet.pair u A ∈ Φ) →
        ∀ t ∈ A, ¬ poset.Compat q t)) poset.P
    D ∈ M ∧ poset.IsDense D := by
  let poset := cohenPoset M κ hκM
  let Dom := ZFSet.prod (aleph1In M) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem h1M (TransitiveModel.prod_mem hW hW)
  have hαM := TransitiveModel.trans h1M hα1
  have hNM := TransitiveModel.trans hW hNW
  have hξ₀M := TransitiveModel.trans hκM hξ₀κ
  have h0M : zfNat.{u} 0 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 0)
  have hOneM : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  obtain ⟨hΦM, hΦFunc⟩ :=
    (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  constructor
  · have hUeq (a b c u : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ u = ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c))) :=
      (PureDelta0.bex_pair u ((PureDelta0.eq 1 (a + 2)).and
        (PureDelta0.isPair (b + 2) (c + 2) 0))).of_iff fun ρ =>
          ⟨fun ⟨x, y, hxy, hx, hy⟩ => by
            simp only [envCons_zero, envCons_succ] at hx hy; rw [hxy, hx, hy],
           fun h => ⟨ρ a, ZFSet.pair (ρ b) (ρ c), h, rfl, rfl⟩⟩
    have hBr1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ρ 2 ⊆ n ∧ ∃ m ∈ ρ 1,
          ∃ A ∈ ran (ρ 3),
            (∃ u ∈ ρ 4, u = ZFSet.pair (ρ 5) (ZFSet.pair n m) ∧ ZFSet.pair u A ∈ ρ 3) ∧
          (∃ t ∈ A, ZFSet.pair (ρ 0) t ∈ ρ 6) ∧
          ∃ m1 ∈ ρ 1, m1 = insert m m ∧
            (∀ k ∈ m1, ∃ j ∈ ρ 1, ZFSet.pair (ZFSet.pair n k) j ∈ ρ 7 ∧
              ZFSet.pair (ZFSet.pair (ρ 8) j) (ρ 9) ∈ ρ 0) ∧
            ∃ j ∈ ρ 1, ZFSet.pair (ZFSet.pair n m1) j ∈ ρ 7 ∧
              ZFSet.pair (ZFSet.pair (ρ 8) j) (ρ 10) ∈ ρ 0) :=
      PureDelta0.bex 1 ((PureDelta0.subset 3 0).and (PureDelta0.bex 2
        (PureDelta0.bex_ran 5
          ((PureDelta0.bex 7 ((hUeq 9 3 2 0).and (PureDelta0.pair_mem 0 1 7))).and
           ((PureDelta0.bex 0 (PureDelta0.pair_mem 4 0 10)).and
            (PureDelta0.bex 4 ((PureDelta0.isSucc 2 0).and
              ((PureDelta0.ball 0 (PureDelta0.bex 6
                ((rnd_pureDelta0_pairPairMem 5 1 0 13).and
                 (rnd_pureDelta0_pairPairMem 14 0 15 6)))).and
               (PureDelta0.bex 5
                ((rnd_pureDelta0_pairPairMem 4 1 0 12).and
                 (rnd_pureDelta0_pairPairMem 13 0 15 5)))))))))))
    have hBr2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ρ 2 ⊆ n ∧ ∀ m ∈ ρ 1,
          ∀ A ∈ ran (ρ 3),
            (∃ u ∈ ρ 4, u = ZFSet.pair (ρ 5) (ZFSet.pair n m) ∧ ZFSet.pair u A ∈ ρ 3) →
          ∀ t ∈ A, ¬ ∃ w ∈ ρ 11, ZFSet.pair w (ρ 0) ∈ ρ 6 ∧ ZFSet.pair w t ∈ ρ 6) :=
      PureDelta0.bex 1 ((PureDelta0.subset 3 0).and (PureDelta0.ball 2
        (PureDelta0.ball_ran 5
          ((PureDelta0.bex 7 ((hUeq 9 3 2 0).and (PureDelta0.pair_mem 0 1 7))).imp
            (PureDelta0.ball 0 (PureDelta0.bex 15
              ((PureDelta0.pair_mem 0 5 11).and (PureDelta0.pair_mem 0 1 11))).not)))))
    have hD1 := (hBr1.or hBr2).toDefinable1 (M := M)
      [ZFSet.omega, N, Φ, Dom, α, poset.le, π, ξ₀, zfNat.{u} 0, zfNat.{u} 1, poset.P]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          first | exact hW | exact hNM | exact hΦM | exact hDomM | exact hαM | exact poset.le_mem
                | exact hπM | exact hξ₀M | exact h0M | exact hOneM | exact poset.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [ForcingPoset.Le, ForcingPoset.Compat, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      refine or_congr (exists_congr fun n => and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun m => and_congr_right fun _ => exists_congr fun A =>
        and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ => ?_) Iff.rfl
      constructor
      · rintro ⟨m1, hm1W, rfl, hAll, hLast⟩
        exact ⟨hAll, insert m m, hm1W, rfl, hLast⟩
      · rintro ⟨hAll, m1, hm1W, rfl, hLast⟩
        exact ⟨insert m m, hm1W, rfl, hAll, hLast⟩) poset.P_mem
  · intro p hpP
    have hExN : ∃ n ∈ ZFSet.omega.{u}, N ⊆ n ∧
        ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair ξ₀ (apply π (ZFSet.pair n k)) ∉ dom p := by
      obtain ⟨_, _, _, sz, eD, _, heI, heS⟩ := (mem_cohenPoset_P (M := M) hκM).mp hpP
      obtain ⟨n₀, rfl⟩ := mem_omega_iff.mp hNW
      by_contra hAll; push Not at hAll
      have hMap : ∀ i : Fin (sz + 1), ∃ j : Fin sz, ∃ k ∈ ZFSet.omega.{u},
          ZFSet.pair (zfNat.{u} j.val)
            (ZFSet.pair ξ₀ (apply π (ZFSet.pair (zfNat.{u} (n₀ + i.val)) k))) ∈ eD := by
        intro i
        have hSub : zfNat.{u} n₀ ⊆ zfNat.{u} (n₀ + i.val) := fun z hz => by
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n₀) hz)
          exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
        obtain ⟨k, hkW, hkDom⟩ := hAll (zfNat (n₀ + i.val)) (zfNat_mem_omega _) hSub
        obtain ⟨jW, hjW, hje⟩ := heS.2 _ hkDom
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega sz) hjW)
        exact ⟨⟨j, zfNat_mem_iff.mp hjW⟩, k, hkW, hje⟩
      let φ : Fin (sz + 1) → Fin sz := fun i => Classical.choose (hMap i)
      have hφInj : Function.Injective φ := fun i₁ i₂ heq => by
        obtain ⟨k₁, hk₁W, h1⟩ := Classical.choose_spec (hMap i₁)
        obtain ⟨k₂, hk₂W, h2⟩ := Classical.choose_spec (hMap i₂)
        change ZFSet.pair (zfNat (φ i₁).val) _ ∈ eD at h1
        change ZFSet.pair (zfNat (φ i₂).val) _ ∈ eD at h2
        rw [heq] at h1
        have hπEq := (ZFSet.pair_inj.mp ((isFunction_of_isFunc heI.1).2 _ _ _ h1 h2)).2
        have hPEq := hπInj.apply_inj
          (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, hk₁W⟩)
          (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, hk₂W⟩) hπEq
        have := zfNat_injective (ZFSet.pair_inj.mp hPEq).1
        exact Fin.ext (by omega)
      have := Fintype.card_le_of_injective φ hφInj
      simp only [Fintype.card_fin] at this; omega
    obtain ⟨n, hnW, hNn, hFreshP⟩ := hExN
    by_cases hComp : ∃ m ∈ ZFSet.omega.{u},
        ∃ t ∈ apply Φ (ZFSet.pair α (ZFSet.pair n m)), poset.Compat p t
    · obtain ⟨m, hmW, t, htΦ, w, hwP, hwp, hwt⟩ := hComp
      obtain ⟨mv, rfl⟩ := mem_omega_iff.mp hmW
      have huDom : ZFSet.pair α (ZFSet.pair n (zfNat mv)) ∈ Dom :=
        ZFSet.pair_mem_prod.mpr ⟨hα1, ZFSet.pair_mem_prod.mpr ⟨hnW, hmW⟩⟩
      obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P hκM).mp hpP
      have hAP := (ZFSet.pair_mem_prod.mp (hΦFunc.1 (pair_apply_mem (isFunction_of_isFunc hΦFunc)
        ((dom_eq_of_isFunc hΦFunc).symm ▸ huDom)))).2
      have htP := ((mem_antichainsIn poset).mp hAP).2.1 htΦ
      obtain ⟨htM, htSub, htFn, htFin⟩ := (mem_cohenPoset_P hκM).mp htP
      have hwpSub := ((cohenPoset_le_iff hκM).mp hwp).2.2
      have hwtSub := ((cohenPoset_le_iff hκM).mp hwt).2.2
      have hwFn := ((mem_cohenPoset_P hκM).mp hwP).2.2.1
      let r := p ∪ t
      have hrM : r ∈ M := TransitiveModel.union_mem hpM htM
      have hDomR : dom r = dom p ∪ dom t := by
        ext x; simp only [r, mem_dom, ZFSet.mem_union]
        exact ⟨fun ⟨y, h⟩ => h.elim (fun h => Or.inl ⟨y, h⟩) (fun h => Or.inr ⟨y, h⟩),
          fun h => h.elim (fun ⟨y, h⟩ => ⟨y, Or.inl h⟩) (fun ⟨y, h⟩ => ⟨y, Or.inr h⟩)⟩
      have hrP : r ∈ poset.P := (mem_cohenPoset_P hκM).mpr ⟨hrM,
        fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hpSub h) (fun h => htSub h),
        ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (hpFn.1 z) (htFn.1 z),
         fun x y₁ y₂ h1 h2 => hwFn.2 x y₁ y₂
          ((ZFSet.mem_union.mp h1).elim (fun h => hwpSub h) (fun h => hwtSub h))
          ((ZFSet.mem_union.mp h2).elim (fun h => hwpSub h) (fun h => hwtSub h))⟩,
        hDomR ▸ isFiniteIn_union (dom_mem hpM) (dom_mem htM) hpFin htFin⟩
      have hFreshR : ∀ k ∈ ZFSet.omega.{u},
          ZFSet.pair ξ₀ (apply π (ZFSet.pair n k)) ∉ dom r := fun k hkW hDom => by
        rcases ZFSet.mem_union.mp (hDomR ▸ hDom) with hInP | hInT
        · exact hFreshP k hkW hInP
        · obtain ⟨b, hkb⟩ := mem_dom.mp hInT
          have hb2 := (ZFSet.pair_mem_prod.mp (htSub hkb)).2
          have hjW := apply_mem_codomain hπInj.1 (ZFSet.pair_mem_prod.mpr ⟨hnW, hkW⟩)
          exact hξ₀NotI _ huDom t htΦ _ hjW b hb2 hkb
      obtain ⟨q, hqP, hqr, hq0, hq1⟩ := rnd_cohen_extend_gap hκM hξ₀κ hπInj hrP hnW hFreshR mv
      have hrp : poset.Le r p :=
        (cohenPoset_le_iff hκM).mpr ⟨hrP, hpP, fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩
      have hrt : poset.Le r t :=
        (cohenPoset_le_iff hκM).mpr ⟨hrP, htP, fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩
      have huPairΦ := pair_apply_mem (isFunction_of_isFunc hΦFunc)
        ((dom_eq_of_isFunc hΦFunc).symm ▸ huDom)
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inl ⟨n, hnW, hNn, zfNat mv, hmW,
        apply Φ (ZFSet.pair α (ZFSet.pair n (zfNat mv))), mem_ran.mpr ⟨_, huPairΦ⟩,
        ⟨_, huDom, rfl, huPairΦ⟩, ⟨t, htΦ, poset.le_trans hqr hrt⟩, fun k hk => ?_,
        zfNat (mv + 1), zfNat_mem_omega (mv + 1), rfl,
        apply π (ZFSet.pair n (zfNat (mv + 1))),
        apply_mem_codomain hπInj.1 (ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega (mv + 1)⟩),
        pair_apply_mem (isFunction_of_isFunc hπInj.1)
          ((dom_eq_of_isFunc hπInj.1).symm ▸
            ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega (mv + 1)⟩), hq1⟩⟩,
        poset.le_trans hqr hrp⟩
      obtain ⟨kv, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (mv + 1)) hk)
      exact ⟨apply π (ZFSet.pair n (zfNat kv)),
        apply_mem_codomain hπInj.1 (ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega kv⟩),
        pair_apply_mem (isFunction_of_isFunc hπInj.1)
          ((dom_eq_of_isFunc hπInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega kv⟩),
        hq0 kv (Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hk))⟩
    · push Not at hComp
      refine ⟨p, ZFSet.mem_sep.mpr
        ⟨hpP, Or.inr ⟨n, hnW, hNn, fun m hmW A _ ⟨u, _, huEq, huA⟩ t ht => ?_⟩⟩,
        poset.le_refl p hpP⟩
      have hAEq : A = apply Φ (ZFSet.pair α (ZFSet.pair n m)) :=
        (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (huEq ▸ huA)).symm
      exact hComp m hmW t (hAEq ▸ ht)

/-- Forcing with `Add(ω, κ)` over any CTM `M` with `|κ| ≥ ℵ₂` (i.e. `¬ HasInjectionIn M κ
(aleph1In M)`) refutes `DominatingNumberEqAleph1In`. -/
theorem cohenPoset_not_dominatingNumberEqAleph1In (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκBig : ¬ HasInjectionIn M.carrier κ (aleph1In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G) :
    ¬ DominatingNumberEqAleph1In (M.extend (cohenPoset M.carrier κ hκM) hG).carrier := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hccc := cohenPoset_hasCCC (M := M.carrier) hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  rintro ⟨𝒟, h𝒟MG, h𝒟Inj, h𝒟Sub, h𝒟Dom⟩
  have h𝒟Ne : ∃ f₀, f₀ ∈ 𝒟 := by
    have : TransitiveModel MG := (M.extend poset hG).model
    have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
    let z0 := ZFSet.prod ZFSet.omega.{u} {(∅ : ZFSet.{u})}
    have hz0In : z0 ∈ omegaFunsIn MG := mem_omegaFunsIn.mpr
      ⟨TransitiveModel.prod_mem hW (TransitiveModel.singleton_mem (TransitiveModel.empty_mem MG)),
       fun pr hpr => let ⟨n, hn, y, hy, hE⟩ := ZFSet.mem_prod.mp hpr
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, (ZFSet.mem_singleton.mp hy) ▸ ZFSet.omega_zero⟩,
       fun n hn => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
         fun y hy => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨f₀, hf₀, _⟩ := h𝒟Dom z0 hz0In
    exact ⟨f₀, hf₀⟩
  obtain ⟨f₀, hf₀𝒟⟩ := h𝒟Ne
  obtain ⟨e, heMG, heFunc, heSurj, X, hXMG, hXSub, hXMem⟩ :
      ∃ e ∈ MG, ZFSet.IsFunc (aleph1In M.carrier) 𝒟 e ∧
        (∀ f ∈ 𝒟, ∃ α ∈ aleph1In M.carrier, ZFSet.pair α f ∈ e) ∧
      ∃ X ∈ MG, X ⊆ ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ∧
        ∀ α ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
          ZFSet.pair α (ZFSet.pair n m) ∈ X ↔ ZFSet.pair n m ∈ apply e α := by
    have : TransitiveModel MG := (M.extend poset hG).model
    have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
    have h1MG : aleph1In M.carrier ∈ MG := h1Eq ▸ aleph1In_mem
    obtain ⟨e, heMG, heFunc, heSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn h𝒟MG h1MG hf₀𝒟 (h1Eq ▸ h𝒟Inj)
    let X := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M.carrier,
        ∃ u ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, pr = ZFSet.pair α u ∧
        ∃ f ∈ 𝒟, ZFSet.pair α f ∈ e ∧ u ∈ f)
      (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
    have hXMG : X ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ∃ u ∈ ρ 2, ρ 0 = ZFSet.pair α u ∧
            ∃ f ∈ ρ 3, ZFSet.pair α f ∈ ρ 4 ∧ u ∈ f) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.mem 1 0)))))
      have hD1 := hRaw.toDefinable1 (M := MG)
        [aleph1In M.carrier, ZFSet.prod ZFSet.omega ZFSet.omega, 𝒟, e] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact h1MG
          · exact TransitiveModel.prod_mem hW hW
          · exact h𝒟MG
          · exact heMG)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem h1MG (TransitiveModel.prod_mem hW hW))
    refine ⟨e, heMG, heFunc, heSurj, X, hXMG, ZFSet.sep_subset, fun α hα n hn m hm => ?_⟩
    simp only [X, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, _, _, _, _, hp, f, _, hαf, hnm⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact (apply_eq_of_mem (isFunction_of_isFunc heFunc) hαf) ▸ hnm
    · intro hnm
      have hαf := pair_apply_mem (isFunction_of_isFunc heFunc) ((dom_eq_of_isFunc heFunc).symm ▸ hα)
      have hf𝒟 := (ZFSet.pair_mem_prod.mp (heFunc.1 hαf)).2
      exact ⟨⟨hα, hn, hm⟩, α, hα, ZFSet.pair n m, ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩, rfl,
        apply e α, hf𝒟, hαf, hnm⟩
  let Dom := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hDomM : Dom ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    exact TransitiveModel.prod_mem aleph1In_mem
      (TransitiveModel.prod_mem TransitiveModel.omega_mem TransitiveModel.omega_mem)
  obtain ⟨τ, hτM, hτName, hXeq⟩ := hXMG
  obtain ⟨Φ, hΦFuns, _, hΦIff⟩ := ccc_nice_antichain_map M poset hDomM hτM hτName
  obtain ⟨ξ₀, hξ₀κ, hξ₀NotI, π, hπM, hπInj⟩ :
      ∃ ξ₀ ∈ κ, (∀ u ∈ Dom, ∀ p ∈ apply Φ u, ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
          ZFSet.pair (ZFSet.pair ξ₀ m) b ∉ p) ∧
      ∃ π ∈ M.carrier,
        IsInjection (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ZFSet.omega.{u} π := by
    have : TransitiveModel M.carrier := M.model
    obtain ⟨hIM, hIInj1⟩ := rnd_cohen_family_support_aleph1 hκM hΦFuns
    have hEx : ∃ ξ₀ ∈ κ, ξ₀ ∉ ZFSet.sep (fun ξ => ∃ u ∈ Dom, ∃ p ∈ apply Φ u,
        ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair ξ m) b ∈ p) κ := by
      by_contra hAll; push Not at hAll
      exact hκBig (hasInjectionIn_trans hκM hIM aleph1In_mem (hasInjectionIn_of_subset hκM hAll)
        hIInj1)
    obtain ⟨ξ₀, hξ₀κ, hξ₀Not⟩ := hEx
    obtain ⟨π, hπM, hπInj⟩ := hasInjectionIn_omega_prod_omega (M := M.carrier)
    exact ⟨ξ₀, hξ₀κ, fun u hu p hp m hm b hb hmem =>
      hξ₀Not (ZFSet.mem_sep.mpr ⟨hξ₀κ, u, hu, p, hp, m, hm, b, hb, hmem⟩), π, hπM, hπInj⟩
  obtain ⟨hFFn, g, hgIn, hgApp⟩ := rnd_cohen_generic_gap_fun M hκM hξ₀κ hπM hπInj hG
  let F := ZFSet.sUnion (genericSet poset G)
  obtain ⟨f, hf𝒟, N, hNW, hDomG⟩ := h𝒟Dom g hgIn
  obtain ⟨α, hα1, hαf⟩ := heSurj f hf𝒟
  have hfEq : apply e α = f := apply_eq_of_mem (isFunction_of_isFunc heFunc) hαf
  have hfF : ZFSet.IsFunc ZFSet.omega ZFSet.omega f := by
    have : TransitiveModel MG := (M.extend poset hG).model
    exact (mem_omegaFunsIn.mp (h𝒟Sub hf𝒟)).2
  have : TransitiveModel M.carrier := M.model
  obtain ⟨hΦM, hΦFunc⟩ :=
    (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  obtain ⟨hDM, hDDense⟩ := rnd_cohen_anti_dom_dense hκM hξ₀κ hπM hπInj hΦFuns hξ₀NotI hα1 hNW
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense _ hDM hDDense
  rcases (ZFSet.mem_sep.mp hqD).2 with
      ⟨n, hnW, hNn, m, hmW, A, _, ⟨u, _, huEq, huA⟩, ⟨t, htA, hqt⟩, hq0,
        m1, hm1W, rfl, j₁, _, hπ₁, hq1⟩ |
      ⟨n, hnW, _, hNo⟩
  · have hAEq : A = apply Φ (ZFSet.pair α (ZFSet.pair n m)) :=
      (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (huEq ▸ huA)).symm
    have htΦ : t ∈ apply Φ (ZFSet.pair α (ZFSet.pair n m)) := hAEq ▸ htA
    have huDom : ZFSet.pair α (ZFSet.pair n m) ∈ Dom :=
      ZFSet.pair_mem_prod.mpr ⟨hα1, ZFSet.pair_mem_prod.mpr ⟨hnW, hmW⟩⟩
    have hAP := (ZFSet.pair_mem_prod.mp (hΦFunc.1 (pair_apply_mem (isFunction_of_isFunc hΦFunc)
      ((dom_eq_of_isFunc hΦFunc).symm ▸ huDom)))).2
    have htP := ((mem_antichainsIn poset).mp hAP).2.1 htΦ
    have htG : t ∈ G := hG.upward hqG htP hqt
    have hInX : ZFSet.pair α (ZFSet.pair n m) ∈ X :=
      hXeq ▸ (hΦIff _ huDom G hG).mpr ⟨t, htΦ, htG⟩
    have hnmF : ZFSet.pair n m ∈ f := hfEq ▸ (hXMem α hα1 n hnW m hmW).mp hInX
    have hfApp : apply f n = m := apply_eq_of_mem (isFunction_of_isFunc hfF) hnmF
    have hj₁Eq : apply π (ZFSet.pair n (insert m m)) = j₁ :=
      apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hπ₁
    have h1F : ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n (insert m m)))) (zfNat.{u} 1) ∈ F :=
      hj₁Eq ▸ ZFSet.mem_sUnion.mpr ⟨q, (mem_genericSet hG.subset).mpr hqG, hq1⟩
    have hNoEarlier : ∀ k' ∈ insert m m,
        ZFSet.pair (ZFSet.pair ξ₀ (apply π (ZFSet.pair n k'))) (zfNat.{u} 1) ∉ F := by
      intro k' hk' h1F'
      obtain ⟨j', _, hπj', h0q⟩ := hq0 k' hk'
      have hj'Eq : apply π (ZFSet.pair n k') = j' :=
        apply_eq_of_mem (isFunction_of_isFunc hπInj.1) hπj'
      have h0F : ZFSet.pair (ZFSet.pair ξ₀ j') (zfNat.{u} 0) ∈ F :=
        ZFSet.mem_sUnion.mpr ⟨q, (mem_genericSet hG.subset).mpr hqG, h0q⟩
      have h01 := hFFn.2 (ZFSet.pair ξ₀ j') (zfNat 0) (zfNat 1) h0F (hj'Eq ▸ h1F')
      have := zfNat_injective h01; omega
    have hgN : apply g n = insert m m := hgApp n hnW (insert m m) hm1W h1F hNoEarlier
    have hLe := hDomG n hnW hNn
    rw [hgN, hfApp] at hLe
    exact ZFSet.mem_irrefl m (hLe (ZFSet.mem_insert m m))
  · obtain ⟨m, hnm, _⟩ := hfF.2 n hnW
    have hmW := (ZFSet.pair_mem_prod.mp (hfF.1 hnm)).2
    have hInX : ZFSet.pair α (ZFSet.pair n m) ∈ X := (hXMem α hα1 n hnW m hmW).mpr (hfEq.symm ▸ hnm)
    have huDom : ZFSet.pair α (ZFSet.pair n m) ∈ Dom :=
      ZFSet.pair_mem_prod.mpr ⟨hα1, ZFSet.pair_mem_prod.mpr ⟨hnW, hmW⟩⟩
    obtain ⟨t, htΦ, htG⟩ := (hΦIff _ huDom G hG).mp (hXeq ▸ hInX)
    obtain ⟨r, hrG, hrq, hrt⟩ := hG.directed hqG htG
    have huPairΦ := pair_apply_mem (isFunction_of_isFunc hΦFunc)
      ((dom_eq_of_isFunc hΦFunc).symm ▸ huDom)
    exact hNo m hmW (apply Φ (ZFSet.pair α (ZFSet.pair n m))) (mem_ran.mpr ⟨_, huPairΦ⟩)
      ⟨_, huDom, rfl, huPairΦ⟩ t htΦ ⟨r, hG.subset hrG, hrq, hrt⟩

/-- After forcing with `Add(ω, ω₂)`, `𝔡 = ℵ₁` fails. -/
theorem cohenPoset_aleph2_not_dominatingNumberEqAleph1In (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    ¬ DominatingNumberEqAleph1In
      (M.extend (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) hG).carrier :=
  cohenPoset_not_dominatingNumberEqAleph1In M aleph2In_mem
    (not_hasInjectionIn_aleph2In_aleph1In (M := M.carrier)) hG

/-- After forcing with `Add(ω, ℵ_ω)`, `𝔡 = ℵ₁` fails. -/
theorem cohenPoset_alephOmega_not_dominatingNumberEqAleph1In (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem) G) :
    ¬ DominatingNumberEqAleph1In
      (M.extend (cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem) hG).carrier := by
  refine cohenPoset_not_dominatingNumberEqAleph1In M alephOmegaIn_mem ?_ hG
  intro hInj
  have : TransitiveModel M.carrier := M.model
  exact not_hasInjectionIn_aleph2In_aleph1In (M := M.carrier)
    (hasInjectionIn_trans aleph2In_mem alephOmegaIn_mem aleph1In_mem
      (hasInjectionIn_of_subset aleph2In_mem (alephNatIn_subset_alephOmegaIn 2)) hInj)

/-- There is a model of `𝔠 = ℵ₂`, `𝔟 = ℵ₁` and `𝔰 = ℵ₁` in which `𝔡 = ℵ₁` fails. It is an extension
of a model of `V = L` by `Add(ω, ω₂)`. -/
theorem exists_ctm_cohen_aleph2_separates_b_s_from_d :
    ∃ M : CTM.{u},
      ContinuumEqAleph2In M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      ¬ DominatingNumberEqAleph1In M.carrier := by
  obtain ⟨M₀, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  let poset := cohenPoset M₀.carrier (aleph2In M₀.carrier) aleph2In_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  obtain ⟨hC2, _, _, _⟩ := cohenPoset_aleph2_cardinal_axioms M₀ hGCH hG
  exact ⟨M₀.extend poset hG, hC2,
    cohenPoset_preserves_boundingNumberEqAleph1 M₀ hCH₀ aleph2In_mem hG,
    cohenPoset_preserves_splitting_aleph1 M₀ hCH₀ aleph2In_mem hG,
    cohenPoset_aleph2_not_dominatingNumberEqAleph1In M₀ hG⟩

end DominatingNumber

end TopologyByExample.Forcing
