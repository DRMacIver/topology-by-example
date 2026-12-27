/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Continuum
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cardinals.TowerLength
public import TopologyByExample.Forcing.Cohen.BoundingNumber
public import TopologyByExample.Forcing.Cohen.Precaliber
public import TopologyByExample.Forcing.Cohen.Profiles
public import TopologyByExample.Forcing.Logic.CountableModels
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.LadderChain
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.NSVTower.Amalgamation
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.NSVTower.Product
public import TopologyByExample.Forcing.NSVTower.Stabilise
public import TopologyByExample.Forcing.Preservation.PowerBounds

/-!
# The product has the countable chain condition

Let `B` be an increasing `ω₁`-tower in `M₀`, and let `c` be a Cohen real over `M₀`. The product of
the posets of all clubs of `M₀` for the tower with members `B(α) ∩ c` has the countable chain
condition in `M₀[c]`.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- Formula asserting `∃ p ∈ v_gSet, ZFSet.pair (ZFSet.pair v_z0 v_n) v_one ∈ p`. -/
private def ZFFormula.nsvInCohenF (gSet z0 one n : ℕ) : ZFFormula :=
  bex gSet (bex 0 (bex 0 (bex 0
    (.and (isPair 0 (one + 4) 2) (isPair (z0 + 4) (n + 4) 0)))))

private theorem realize_nsvInCohenF {M : Set ZFSet.{u}} [TransitiveModel M]
    {gSet z0 one n : ℕ} {ρ : ℕ → ZFSet.{u}} (hgM : ρ gSet ∈ M) :
    Realize M (ZFFormula.nsvInCohenF gSet z0 one n) ρ ↔
      ∃ p ∈ ρ gSet, ZFSet.pair (ZFSet.pair (ρ z0) (ρ n)) (ρ one) ∈ p := by
  have hT := TransitiveModel.trans (M := M)
  rw [ZFFormula.nsvInCohenF, realize_bex_of_transitive hT hgM]
  refine exists_congr fun p => and_congr_right fun hp => ?_
  have hpM : p ∈ M := hT hgM hp
  rw [realize_bex_of_transitive hT hpM]
  constructor
  · rintro ⟨pr, hpr, h1⟩
    have hprM := hT hpM hpr
    rw [realize_bex_of_transitive hT hprM] at h1
    obtain ⟨x, hx, h2⟩ := h1
    have hxM := hT hprM hx
    rw [realize_bex_of_transitive hT hxM] at h2
    obtain ⟨u, hu, h3⟩ := h2
    rw [realize_and, realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hprM),
      realize_isPair hT (hT hxM hu)] at h3
    simp only [envCons_zero, envCons_succ] at h3
    exact h3.2 ▸ h3.1 ▸ hpr
  · intro hMem
    refine ⟨ZFSet.pair (ZFSet.pair (ρ z0) (ρ n)) (ρ one), hMem, ?_⟩
    have hprM := hT hpM hMem
    rw [realize_bex_of_transitive hT hprM]
    refine ⟨{ZFSet.pair (ρ z0) (ρ n)}, ZFSet.mem_pair.mpr (Or.inl rfl), ?_⟩
    have hxM := hT hprM (ZFSet.mem_pair.mpr (Or.inl rfl))
    rw [realize_bex_of_transitive hT hxM]
    refine ⟨ZFSet.pair (ρ z0) (ρ n), ZFSet.mem_singleton.mpr rfl, ?_⟩
    rw [realize_and, realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hprM),
      realize_isPair hT (hT hxM (ZFSet.mem_singleton.mpr rfl))]
    exact ⟨rfl, rfl⟩

/-- Formula asserting `ZFSet.pair (ZFSet.pair v_x v_y) v_z ∈ v_f`. -/
private def ZFFormula.nsvPairPairMemF (x y z f : ℕ) : ZFFormula :=
  bex f (bex 0 (bex 0 (.and (isPair 0 (z + 3) 2) (isPair (x + 3) (y + 3) 0))))

private theorem realize_nsvPairPairMemF {M : Set ZFSet.{u}} [TransitiveModel M]
    {x y z f : ℕ} {ρ : ℕ → ZFSet.{u}} (hfM : ρ f ∈ M) :
    Realize M (ZFFormula.nsvPairPairMemF x y z f) ρ ↔
      ZFSet.pair (ZFSet.pair (ρ x) (ρ y)) (ρ z) ∈ ρ f := by
  have hT := TransitiveModel.trans (M := M)
  rw [ZFFormula.nsvPairPairMemF, realize_bex_of_transitive hT hfM]
  constructor
  · rintro ⟨pr, hpr, h1⟩
    have hprM := hT hfM hpr
    rw [realize_bex_of_transitive hT hprM] at h1
    obtain ⟨w, hw, h2⟩ := h1
    have hwM := hT hprM hw
    rw [realize_bex_of_transitive hT hwM] at h2
    obtain ⟨u, hu, h3⟩ := h2
    rw [realize_and, realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hprM),
      realize_isPair hT (hT hwM hu)] at h3
    simp only [envCons_zero, envCons_succ] at h3
    exact h3.2 ▸ h3.1 ▸ hpr
  · intro hMem
    refine ⟨ZFSet.pair (ZFSet.pair (ρ x) (ρ y)) (ρ z), hMem, ?_⟩
    have hprM := hT hfM hMem
    rw [realize_bex_of_transitive hT hprM]
    refine ⟨{ZFSet.pair (ρ x) (ρ y)}, ZFSet.mem_pair.mpr (Or.inl rfl), ?_⟩
    have hwM := hT hprM (ZFSet.mem_pair.mpr (Or.inl rfl))
    rw [realize_bex_of_transitive hT hwM]
    refine ⟨ZFSet.pair (ρ x) (ρ y), ZFSet.mem_singleton.mpr rfl, ?_⟩
    rw [realize_and, realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hprM),
      realize_isPair hT (hT hwM (ZFSet.mem_singleton.mpr rfl))]
    exact ⟨rfl, rfl⟩

/-- First-order formula expressing that `v₀` is a function `v₁ → v₂` whose values lie in `ℚ.P`
(disjoint from `v₅`'s Cohen real via `v₃`) and are pairwise incompatible (via `v₄`).
Variables: `0=f, 1=ω₁, 2=Raw, 3=badMap, 4=crossMap, 5=GSet, 6=∅, 7=1, 8=PW`. -/
private def ZFFormula.nsvAntiF : ZFFormula :=
  .and (isFunc 1 2 0)
    (.and
      (ball 1 (ball 3 (.imp (pairMemF 1 0 2)
        (ball 10 (.imp (pairMemF 1 0 6) (ball 0 (.not (nsvInCohenF 9 10 11 0))))))))
      (ball 1 (ball 2 (.imp (.not (.eq 1 0))
        (ball 4 (ball 5 (.imp (.and (pairMemF 3 1 4) (pairMemF 2 0 4))
          (bex 12 (.and (nsvPairPairMemF 2 1 0 9) (bex 0 (nsvInCohenF 11 12 13 0)))))))))))

private theorem realize_nsvAntiF {M : Set ZFSet.{u}} [TransitiveModel M]
    {ρ : ℕ → ZFSet.{u}} (h0 : ρ 0 ∈ M) (h1 : ρ 1 ∈ M) (h2 : ρ 2 ∈ M)
    (h3 : ρ 3 ∈ M) (h4 : ρ 4 ∈ M) (h5 : ρ 5 ∈ M) (h8 : ρ 8 ∈ M) :
    Realize M ZFFormula.nsvAntiF ρ ↔
      ZFSet.IsFunc (ρ 1) (ρ 2) (ρ 0) ∧
      (∀ γ ∈ ρ 1, ∀ q ∈ ρ 2, ZFSet.pair γ q ∈ ρ 0 →
        ∀ S ∈ ρ 8, ZFSet.pair q S ∈ ρ 3 →
          ∀ n ∈ S, ¬ ∃ p ∈ ρ 5, ZFSet.pair (ZFSet.pair (ρ 6) n) (ρ 7) ∈ p) ∧
      (∀ γ₁ ∈ ρ 1, ∀ γ₂ ∈ ρ 1, γ₁ ≠ γ₂ → ∀ q₁ ∈ ρ 2, ∀ q₂ ∈ ρ 2,
        ZFSet.pair γ₁ q₁ ∈ ρ 0 ∧ ZFSet.pair γ₂ q₂ ∈ ρ 0 →
        ∃ S ∈ ρ 8, ZFSet.pair (ZFSet.pair q₁ q₂) S ∈ ρ 4 ∧
          ∃ n ∈ S, ∃ p ∈ ρ 5, ZFSet.pair (ZFSet.pair (ρ 6) n) (ρ 7) ∈ p) := by
  have hT := TransitiveModel.trans (M := M)
  rw [ZFFormula.nsvAntiF, realize_and, realize_and, realize_isFunc hT h1 h2 h0]
  refine and_congr_right fun _ => and_congr ?_ ?_
  · rw [realize_ball_of_transitive hT h1]
    refine forall_congr' fun γ => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using h2)]
    refine forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using h0)]
    refine imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using h8)]
    refine forall_congr' fun S => imp_congr_right fun hS => ?_
    rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using h3)]
    refine imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (hT h8 hS)]
    refine forall_congr' fun n => imp_congr_right fun _ => ?_
    rw [realize_not, realize_nsvInCohenF (by simpa only [envCons_succ] using h5)]
    simp only [envCons_zero, envCons_succ]
  · rw [realize_ball_of_transitive hT h1]
    refine forall_congr' fun γ₁ => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using h1)]
    refine forall_congr' fun γ₂ => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_not, realize_eq]
    refine imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using h2)]
    refine forall_congr' fun q₁ => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using h2)]
    refine forall_congr' fun q₂ => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_and, realize_pairMemF (by simpa only [envCons_succ] using h0),
      realize_pairMemF (by simpa only [envCons_succ] using h0)]
    refine imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using h8)]
    refine exists_congr fun S => and_congr_right fun hS => ?_
    rw [realize_and, realize_nsvPairPairMemF (by simpa only [envCons_succ] using h4),
      realize_bex_of_transitive hT (hT h8 hS)]
    refine and_congr_right fun _ => exists_congr fun n => and_congr_right fun _ => ?_
    rw [realize_nsvInCohenF (by simpa only [envCons_succ] using h5)]
    simp only [envCons_zero, envCons_succ]

/-- `cohenPoset M (zfNat 1)` is countable in `M`. -/
theorem cohenPoset_one_isCountableIn {M : Set ZFSet.{u}} [TransitiveModel M] :
    IsCountableIn M (cohenPoset M (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P := by
  have h1NatM : zfNat.{u} 1 ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  let poset := cohenPoset M (zfNat 1) h1NatM
  have hDomCnt : IsCountableIn M (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) :=
    isCountableIn_prod h1NatM TransitiveModel.omega_mem
      (isCountableIn_of_isFiniteIn h1NatM (isFiniteIn_zfNat 1)) isCountableIn_omega
  have hProdCnt : IsCountableIn M
      (ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2)) :=
    isCountableIn_prod (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem) h2M hDomCnt
      (isCountableIn_of_isFiniteIn h2M (isFiniteIn_zfNat 2))
  have hSub : poset.P ⊆
      finSubsetsIn M (ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2)) :=
    fun p hp => by
      obtain ⟨hpM, hpS, hpFn, k, e, heM, heBij⟩ := (mem_finPartialFunsIn
        (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem) h2M).mp hp
      refine (mem_finSubsetsIn (TransitiveModel.prod_mem
        (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem) h2M)).mpr ⟨hpM, hpS, ?_⟩
      refine isFiniteIn_of_hasInjectionIn_zfNat (k := k) hpM ?_
      let g := ZFSet.sep (fun pair => ∃ pr ∈ p, ∃ j ∈ zfNat k,
          pair = ZFSet.pair pr j ∧ ∃ x y, pr = ZFSet.pair x y ∧ ZFSet.pair j x ∈ e)
        (ZFSet.prod p (zfNat k))
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ pr ∈ ρ 1, ∃ j ∈ ρ 2, ρ 0 = ZFSet.pair pr j ∧
              ∃ x y, pr = ZFSet.pair x y ∧ ZFSet.pair j x ∈ ρ 3) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex_pair 1 (PureDelta0.pair_mem 2 1 7))))
        have hD1 := hRaw.toDefinable1 (M := M) [p, zfNat k, e] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hpM
          · exact TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)
          · exact heM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (TransitiveModel.prod_mem hpM
              (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)))
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun pr hpr => ?_⟩, fun pr₁ _ pr₂ _ j _ h1 h2 => ?_⟩
      · obtain ⟨x, y, rfl⟩ := hpFn.1 pr hpr
        obtain ⟨j, hj, hjx⟩ := heBij.2.2 x (mem_dom.mpr ⟨y, hpr⟩)
        refine ⟨j, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hj⟩, _, hpr, j, hj, rfl,
          x, y, rfl, hjx⟩, fun j' hj' => ?_⟩
        obtain ⟨_, _, _, _, hj'k, hEq, x', y', hprEq, hj'x'⟩ := ZFSet.mem_sep.mp hj'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hprEq
        exact heBij.1.2 j' hj'k j hj x (mem_dom.mpr ⟨y, hpr⟩) hj'x' hjx
      · obtain ⟨_, _, h1p, _, _, hEq1, x₁, y₁, rfl, hjx₁⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, h2p, _, _, hEq2, x₂, y₂, rfl, hjx₂⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
        have hxEq : x₁ = x₂ := (isFunction_of_isFunc heBij.1.1).2 j x₁ x₂ hjx₁ hjx₂
        subst hxEq
        rw [hpFn.2 x₁ y₁ y₂ h1p h2p]
  have hProdM : ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2) ∈ M :=
    TransitiveModel.prod_mem (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem) h2M
  exact isCountableIn_of_hasInjectionIn poset.P_mem (finSubsetsIn_mem hProdM)
    (hasInjectionIn_of_subset poset.P_mem hSub)
    (isCountableIn_finSubsetsIn hProdM hProdCnt)

/-- Given `pStar ∈ Add(ω, 1)` and `n ∈ ω` with `((0, n), 0) ∉ pStar`, there exists an extension
`pExt ≤ pStar` in `Add(ω, 1)` containing `((0, n), 1)`. -/
private theorem cohenCond_exists_one_ext {M : Set ZFSet.{u}} [TransitiveModel M]
    {pStar n : ZFSet.{u}}
    (hpStarP : pStar ∈ (cohenPoset M (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P)
    (hnW : n ∈ ZFSet.omega) (hNot0 : ZFSet.pair (ZFSet.pair ∅ n) ∅ ∉ pStar) :
    ∃ pExt ∈ (cohenPoset M (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P,
      (cohenPoset M (zfNat 1)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).Le pExt pStar ∧
      ZFSet.pair (ZFSet.pair ∅ n) (zfNat 1) ∈ pExt := by
  have h1NatM : zfNat.{u} 1 ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset := cohenPoset M (zfNat 1) h1NatM
  obtain ⟨hpM, hpS, hpFn, hpFin⟩ := (mem_cohenPoset_P h1NatM).mp hpStarP
  by_cases hDom : ZFSet.pair ∅ n ∈ dom pStar
  · obtain ⟨b, hnb⟩ := mem_dom.mp hDom
    have hb2 : b ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hpS hnb)).2
    rcases ZFSet.mem_insert_iff.mp hb2 with rfl | hb1
    · exact ⟨pStar, hpStarP, poset.le_refl pStar hpStarP, hnb⟩
    · rcases ZFSet.mem_insert_iff.mp hb1 with rfl | hEmp
      · exact (hNot0 hnb).elim
      · exact (ZFSet.notMem_empty _ hEmp).elim
  · let i := ZFSet.pair (∅ : ZFSet.{u}) n
    change i ∉ dom pStar at hDom
    let pExt := insert (ZFSet.pair i (zfNat 1)) pStar
    have hiM : i ∈ M := TransitiveModel.pair_mem (TransitiveModel.empty_mem M)
      (TransitiveModel.trans TransitiveModel.omega_mem hnW)
    have hpExtM : pExt ∈ M :=
      TransitiveModel.insert_mem (TransitiveModel.pair_mem hiM h1NatM) hpM
    have hDomExt : dom pExt = insert i (dom pStar) := ZFSet.ext fun x => by
      simp only [pExt, mem_dom, ZFSet.mem_insert_iff]
      constructor
      · rintro ⟨v, hEq | h'⟩
        · exact Or.inl (ZFSet.pair_inj.mp hEq).1
        · exact Or.inr ⟨v, h'⟩
      · rintro (rfl | ⟨v, h'⟩)
        · exact ⟨zfNat 1, Or.inl rfl⟩
        · exact ⟨v, Or.inr h'⟩
    have hpExtFn : IsFunction pExt := ⟨fun pr hpr => (ZFSet.mem_insert_iff.mp hpr).elim
        (fun e => ⟨i, zfNat 1, e⟩) (hpFn.1 pr), fun x v₁ v₂ h1 h2 => by
      rcases ZFSet.mem_insert_iff.mp h1 with e1 | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with e2 | h2'
      · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
      · exact (hDom ((ZFSet.pair_inj.mp e1).1 ▸ mem_dom.mpr ⟨v₂, h2'⟩)).elim
      · exact (hDom ((ZFSet.pair_inj.mp e2).1 ▸ mem_dom.mpr ⟨v₁, h1'⟩)).elim
      · exact hpFn.2 x v₁ v₂ h1' h2'⟩
    have hpExtP : pExt ∈ poset.P := (mem_cohenPoset_P h1NatM).mpr ⟨hpExtM,
      fun pr hpr => (ZFSet.mem_insert_iff.mp hpr).elim
        (fun e => e ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_insert _ _, hnW⟩, ZFSet.mem_insert _ _⟩) (fun h => hpS h),
      hpExtFn, hDomExt ▸ isFiniteIn_insert hiM (dom_mem hpM) hpFin⟩
    exact ⟨pExt, hpExtP, (cohenPoset_le_iff h1NatM).mpr
      ⟨hpExtP, hpStarP, fun _ h => ZFSet.mem_insert_of_mem _ h⟩, ZFSet.mem_insert _ _⟩

/-- Build `choiceF : ω₁^{M₀} → poset.P × nsvProdRaw M₀` in `M₀` choosing for each `γ` a pair `(p,
q)` with `p ≤ p₀` and `p ⊩* (check γ, check q) ∈ τf`. -/
private theorem nsv_extract_choiceF (M₀ : CTM.{u}) {p₀ τf : ZFSet.{u}}
    (hp₀ : p₀ ∈ (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))).P)
    (hτM : τf ∈ M₀.carrier) (hτN : IsName (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))).P τf)
    (hFuncAll : ∀ H : Set ZFSet.{u},
      IsGeneric (cohenPoset M₀.carrier (zfNat 1)
        (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))) H →
      p₀ ∈ H → ZFSet.IsFunc (aleph1In M₀.carrier) (nsvProdRaw M₀.carrier) (val H τf)) :
    let poset := cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))
    ∃ choiceF ∈ M₀.carrier,
      ZFSet.IsFunc (aleph1In M₀.carrier) (ZFSet.prod poset.P (nsvProdRaw M₀.carrier)) choiceF ∧
      ∀ γ ∈ aleph1In M₀.carrier, ∀ p q, ZFSet.pair γ (ZFSet.pair p q) ∈ choiceF →
        poset.Le p p₀ ∧
        ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf := by
  have : TransitiveModel M₀.carrier := M₀.model
  have hT := TransitiveModel.trans (M := M₀.carrier)
  have hNe := TransitiveModel.nonempty (M := M₀.carrier)
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset := cohenPoset M₀.carrier (zfNat 1) h1NatM
  have h1M : aleph1In M₀.carrier ∈ M₀.carrier := aleph1In_mem
  have hRawM : nsvProdRaw M₀.carrier ∈ M₀.carrier := nsvProdRaw_mem
  have hp₀M : p₀ ∈ M₀.carrier := TransitiveModel.trans poset.P_mem hp₀
  let Cands := ZFSet.prod poset.P (nsvProdRaw M₀.carrier)
  have hCandsM : Cands ∈ M₀.carrier := TransitiveModel.prod_mem poset.P_mem hRawM
  obtain ⟨θ, hθM, hθOrd, enum, henumM, henumFunc, henumSurj⟩ := TransitiveModel.choice hCandsM
  have hFM3 := definable3_forcesPairMem poset hτM
  have hPairMem3 : DefinablePred M₀.carrier (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) :=
    (Delta0Pred.bex hT 2 (Delta0Pred.isPair hT hNe 1 2 0)).toDefinable.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨z, hz, hEq⟩ => hEq ▸ hz, fun h => ⟨ZFSet.pair (ρ 0) (ρ 1), h, rfl⟩⟩
  have hGoodDef : Definable2 M₀.carrier (fun γ pr =>
      ∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, pr = ZFSet.pair p q ∧
        ZFSet.pair p p₀ ∈ poset.le ∧
        ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf) := by
    have hLeP : DefinablePred M₀.carrier (fun ρ => ZFSet.pair (ρ 0) p₀ ∈ poset.le) :=
      (((hPairMem3.reindex (fun | 0 => 2 | 1 => 0 | 2 => 1 | n => n)).spec hp₀M).spec
        poset.le_mem).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP0 : DefinablePred M₀.carrier (fun ρ =>
        ∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, ρ 1 = ZFSet.pair p q ∧
          ZFSet.pair p p₀ ∈ poset.le ∧
          ForcesMem poset p
            (opairName poset.one (check poset.one (ρ 0)) (check poset.one q)) τf) :=
      DefinablePred.bex_const hT poset.P_mem
        (DefinablePred.bex_const hT hRawM
          ((Delta0Pred.isPair hT hNe 1 0 3).toDefinable.and
            ((hLeP.reindex (fun | 0 => 1 | n => n)).and
              (hFM3.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)))))
    exact hP0.of_iff fun _ _ => Iff.rfl
  let choiceF := ZFSet.sep (fun pair => ∃ γ ∈ aleph1In M₀.carrier, ∃ pr ∈ Cands,
      pair = ZFSet.pair γ pr ∧
      (∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, pr = ZFSet.pair p q ∧
        ZFSet.pair p p₀ ∈ poset.le ∧
        ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf) ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ pr ∈ enum ∧ ∀ ξ' ∈ ξ, ∀ pr' ∈ Cands, ZFSet.pair ξ' pr' ∈ enum →
        ¬ (∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, pr' = ZFSet.pair p q ∧
          ZFSet.pair p p₀ ∈ poset.le ∧
          ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf))
    (ZFSet.prod (aleph1In M₀.carrier) Cands)
  have hChoiceM : choiceF ∈ M₀.carrier := by
    have hEn : DefinablePred M₀.carrier (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ enum) :=
      ((hPairMem3.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec henumM).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hD1 : Definable1 M₀.carrier (fun pair => ∃ γ ∈ aleph1In M₀.carrier, ∃ pr ∈ Cands,
        pair = ZFSet.pair γ pr ∧
        (∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, pr = ZFSet.pair p q ∧
          ZFSet.pair p p₀ ∈ poset.le ∧
          ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf) ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ pr ∈ enum ∧ ∀ ξ' ∈ ξ, ∀ pr' ∈ Cands, ZFSet.pair ξ' pr' ∈ enum →
          ¬ (∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, pr' = ZFSet.pair p q ∧
            ZFSet.pair p p₀ ∈ poset.le ∧
            ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf)) :=
      (DefinablePred.bex_const hT h1M (DefinablePred.bex_const hT hCandsM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          ((hGoodDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (DefinablePred.bex_const hT hθM
              ((hEn.reindex (fun | 0 => 0 | 1 => 1 | n => n)).and
                (DefinablePred.ball hT 0
                  (DefinablePred.ball_const hT hCandsM
                    ((hEn.reindex (fun | 0 => 1 | 1 => 0 | n => n)).imp
                      ((hGoodDef.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not)))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem h1M hCandsM)
  have hChoiceFunc : ZFSet.IsFunc (aleph1In M₀.carrier) Cands choiceF := by
    refine ⟨ZFSet.sep_subset, fun γ hγ1 => ?_⟩
    have hEx : ∃ pr ∈ Cands, ∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, pr = ZFSet.pair p q ∧
        ZFSet.pair p p₀ ∈ poset.le ∧
        ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf := by
      obtain ⟨H, hH, hp₀H⟩ := exists_generic M₀ poset hp₀
      obtain ⟨q, hγq, _⟩ := (hFuncAll H hH hp₀H).2 γ hγ1
      have hqR : q ∈ nsvProdRaw M₀.carrier :=
        (ZFSet.pair_mem_prod.mp ((hFuncAll H hH hp₀H).1 hγq)).2
      have hVal : val H (opairName poset.one (check poset.one γ) (check poset.one q)) ∈
          val H τf := by
        rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem]
      obtain ⟨r, hrH, hrF⟩ := (truth_mem hH
        (opairName_mem poset.one_mem (check_mem poset.one_mem (hT h1M hγ1))
          (check_mem poset.one_mem (hT hRawM hqR)))
        hτM (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P γ)
          (isName_check poset.one_mem_P q)) hτN).mp hVal
      obtain ⟨p, hpH, hpp₀, hpr⟩ := hH.directed hp₀H hrH
      exact ⟨ZFSet.pair p q, ZFSet.pair_mem_prod.mpr ⟨hH.subset hpH, hqR⟩,
        p, hH.subset hpH, q, hqR, rfl, hpp₀, hrF.mono hpr⟩
    let S : Set Ordinal.{u} := { o | ∃ ξ ∈ θ, o = ξ.rank ∧ ∃ pr ∈ Cands, ZFSet.pair ξ pr ∈ enum ∧
      ∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, pr = ZFSet.pair p q ∧
        ZFSet.pair p p₀ ∈ poset.le ∧
        ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf }
    have hSne : S.Nonempty := by
      obtain ⟨pr, hprC, hG⟩ := hEx; obtain ⟨ξ, hξθ, hξpr⟩ := henumSurj pr hprC
      exact ⟨ξ.rank, ξ, hξθ, rfl, pr, hprC, hξpr, hG⟩
    obtain ⟨ξ₀, hξ₀θ, hξ₀r, pr₀, hpr₀C, hξ₀pr₀, hG₀⟩ := WellFounded.min_mem
      (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMin : ∀ ξ' ∈ ξ₀, ∀ pr' ∈ Cands, ZFSet.pair ξ' pr' ∈ enum →
        ¬ (∃ p ∈ poset.P, ∃ q ∈ nsvProdRaw M₀.carrier, pr' = ZFSet.pair p q ∧
          ZFSet.pair p p₀ ∈ poset.le ∧
          ForcesMem poset p (opairName poset.one (check poset.one γ) (check poset.one q)) τf) :=
      fun ξ' hξ' pr' hpr'C hξ'pr' hG' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ', hθOrd.isTransitive _ hξ₀θ hξ', rfl, pr', hpr'C, hξ'pr', hG'⟩
          (hξ₀r ▸ ZFSet.rank_lt_of_mem hξ')
    refine ⟨pr₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ1, hpr₀C⟩, γ, hγ1, pr₀, hpr₀C, rfl,
      hG₀, ξ₀, hξ₀θ, hξ₀pr₀, hMin⟩, fun pr₁ hpr₁ => ?_⟩
    obtain ⟨hpr₁P, _, _, _, _, hpEq, hG₁, ξ₁, hξ₁θ, hξ₁pr₁, hMin₁⟩ := ZFSet.mem_sep.mp hpr₁
    have hpr₁C : pr₁ ∈ Cands := (ZFSet.pair_mem_prod.mp hpr₁P).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
    have hξEq : ξ₁ = ξ₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ₁θ) (hθOrd.mem hξ₀θ) with hlt | heq | hgt
      · exact (hMin ξ₁ hlt pr₁ hpr₁C hξ₁pr₁ hG₁).elim
      · exact heq
      · exact (hMin₁ ξ₀ hgt pr₀ hpr₀C hξ₀pr₀ hG₀).elim
    exact (isFunction_of_isFunc henumFunc).2 ξ₀ pr₁ pr₀ (hξEq ▸ hξ₁pr₁) hξ₀pr₀
  refine ⟨choiceF, hChoiceM, hChoiceFunc, fun γ _ p q hγc => ?_⟩
  obtain ⟨_, _, _, _, _, hcEq, ⟨p', _, q', _, hprEq, hLe, hForc⟩, _⟩ := ZFSet.mem_sep.mp hγc
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hcEq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hprEq
  exact ⟨hLe, hForc⟩

/-- Given `p₀ ∈ Add(ω, 1)` forcing `τ_f : ω₁ → nsvProdRaw M₀`, extract a single condition `pStar ≤
p₀`, an uncountable `W ⊆ ω₁^{M₀}`, and `qMap : W → nsvProdRaw M₀` in `M₀` such that `pStar ⊩
(check γ, check (qMap γ)) ∈ τ_f` for all `γ ∈ W`. -/
private theorem nsv_extract_forced_pairs (M₀ : CTM.{u})
    {p₀ τf : ZFSet.{u}}
    (hp₀ : p₀ ∈ (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))).P)
    (hτM : τf ∈ M₀.carrier) (hτN : IsName (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))).P τf)
    (hFuncAll : ∀ H : Set ZFSet.{u},
      IsGeneric (cohenPoset M₀.carrier (zfNat 1)
        (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))) H →
      p₀ ∈ H → ZFSet.IsFunc (aleph1In M₀.carrier) (nsvProdRaw M₀.carrier) (val H τf)) :
    let poset := cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))
    ∃ pStar ∈ poset.P, poset.Le pStar p₀ ∧
      ∃ W ∈ M₀.carrier, W ⊆ aleph1In M₀.carrier ∧ ¬ IsCountableIn M₀.carrier W ∧
      ∃ qMap ∈ M₀.carrier, ZFSet.IsFunc W (nsvProdRaw M₀.carrier) qMap ∧
        ∀ γ ∈ W, ForcesMem poset pStar
          (opairName poset.one (check poset.one γ) (check poset.one (apply qMap γ))) τf := by
  have : TransitiveModel M₀.carrier := M₀.model
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset := cohenPoset M₀.carrier (zfNat 1) h1NatM
  have h1M : aleph1In M₀.carrier ∈ M₀.carrier := aleph1In_mem
  have hRawM : nsvProdRaw M₀.carrier ∈ M₀.carrier := nsvProdRaw_mem
  obtain ⟨choiceF, hChoiceM, hChoiceFunc, hChoiceSpec⟩ :=
    nsv_extract_choiceF M₀ hp₀ hτM hτN hFuncAll
  -- Project `choiceF` to `pMap : ω₁ → poset.P` (countable codomain!).
  let pMap := ZFSet.sep (fun pair => ∃ γ ∈ aleph1In M₀.carrier, ∃ p ∈ poset.P,
      pair = ZFSet.pair γ p ∧
        ∃ q ∈ nsvProdRaw M₀.carrier, ZFSet.pair γ (ZFSet.pair p q) ∈ choiceF)
    (ZFSet.prod (aleph1In M₀.carrier) poset.P)
  have hpMapM : pMap ∈ M₀.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair γ p ∧
          ∃ q ∈ ρ 3, ∃ pr ∈ ρ 4, ∃ γ' v, pr = ZFSet.pair γ' v ∧ γ' = γ ∧ v = ZFSet.pair p q) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex_pair 0
          ((PureDelta0.eq 1 5).and (PureDelta0.isPair 4 3 0)))))))
    have hD1 := hRaw.toDefinable1 (M := M₀.carrier)
      [aleph1In M₀.carrier, poset.P, nsvProdRaw M₀.carrier, choiceF] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact h1M
        · exact poset.P_mem
        · exact hRawM
        · exact hChoiceM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun γ => and_congr_right fun _ => exists_congr fun p =>
        and_congr_right fun _ => and_congr_right fun _ => exists_congr fun q =>
        and_congr_right fun _ => ⟨fun ⟨pr, hpr, γ', v, hpEq, hγEq, hvEq⟩ =>
            (hγEq ▸ hvEq ▸ hpEq) ▸ hpr,
          fun h => ⟨_, h, γ, ZFSet.pair p q, rfl, rfl, rfl⟩⟩)
      (TransitiveModel.prod_mem h1M poset.P_mem)
  have hpMapFunc : ZFSet.IsFunc (aleph1In M₀.carrier) poset.P pMap := by
    refine ⟨ZFSet.sep_subset, fun γ hγ1 => ?_⟩
    obtain ⟨pr, hγpr, _⟩ := hChoiceFunc.2 γ hγ1
    obtain ⟨p, hpP, q, hqR, rfl⟩ :=
      ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hChoiceFunc.1 hγpr)).2
    refine ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ1, hpP⟩, γ, hγ1, p, hpP, rfl, q, hqR,
      hγpr⟩, fun p' hp' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, q', _, hγpr'⟩ := ZFSet.mem_sep.mp hp'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hChoiceFunc).2 γ _ _ hγpr' hγpr)).1
  obtain ⟨pStar, hpStarP, hWUnc⟩ := pigeonhole_uncountable_to_countable h1M poset.P_mem hpMapM
    not_isCountableIn_aleph1In (cohenPoset_one_isCountableIn (M := M₀.carrier)) hpMapFunc
  have hpStarM : pStar ∈ M₀.carrier := TransitiveModel.trans poset.P_mem hpStarP
  let W := ZFSet.sep (fun γ => ZFSet.pair γ pStar ∈ pMap) (aleph1In M₀.carrier)
  have hWM : W ∈ M₀.carrier := by
    have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M₀.carrier) [pStar, pMap]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      h1M
  let qMap := ZFSet.sep (fun pair => ∃ γ ∈ W, ∃ q ∈ nsvProdRaw M₀.carrier,
      pair = ZFSet.pair γ q ∧ ZFSet.pair γ (ZFSet.pair pStar q) ∈ choiceF)
    (ZFSet.prod W (nsvProdRaw M₀.carrier))
  have hqMapM : qMap ∈ M₀.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair γ q ∧
          ∃ pr ∈ ρ 4, ∃ γ' v, pr = ZFSet.pair γ' v ∧ γ' = γ ∧ v = ZFSet.pair (ρ 3) q) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 6 (PureDelta0.bex_pair 0
          ((PureDelta0.eq 1 4).and (PureDelta0.isPair 8 3 0))))))
    have hD1 := hRaw.toDefinable1 (M := M₀.carrier) [W, nsvProdRaw M₀.carrier, pStar, choiceF]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun γ => and_congr_right fun _ => exists_congr fun q =>
        and_congr_right fun _ => and_congr_right fun _ =>
        ⟨fun ⟨pr, hpr, γ', v, hpEq, hγEq, hvEq⟩ => (hγEq ▸ hvEq ▸ hpEq) ▸ hpr,
          fun h => ⟨_, h, γ, ZFSet.pair pStar q, rfl, rfl, rfl⟩⟩)
      (TransitiveModel.prod_mem hWM hRawM)
  have hqMapFunc : ZFSet.IsFunc W (nsvProdRaw M₀.carrier) qMap := by
    refine ⟨ZFSet.sep_subset, fun γ hγW => ?_⟩
    obtain ⟨_, hγpStar⟩ := ZFSet.mem_sep.mp hγW
    obtain ⟨_, _, _, _, _, hEq, q, hqR, hγpr⟩ := ZFSet.mem_sep.mp hγpStar
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγW, hqR⟩, γ, hγW, q, hqR, rfl, hγpr⟩,
      fun q' hq' => ?_⟩
    obtain ⟨_, _, _, _, _, hpEq, hγpr'⟩ := ZFSet.mem_sep.mp hq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
    exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hChoiceFunc).2 γ _ _ hγpr' hγpr)).2
  obtain ⟨γ₀, hγ₀W, _⟩ := exists_mem_ne_of_uncountable hWM hWUnc (γ₁ := ∅)
  have hpStarLe : poset.Le pStar p₀ := by
    obtain ⟨hγ₀1, hγ₀p⟩ := ZFSet.mem_sep.mp hγ₀W
    obtain ⟨_, _, _, _, _, hEq, q₀, _, hγ₀c⟩ := ZFSet.mem_sep.mp hγ₀p
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact (hChoiceSpec γ₀ hγ₀1 pStar q₀ hγ₀c).1
  refine ⟨pStar, hpStarP, hpStarLe, W, hWM, ZFSet.sep_subset, hWUnc, qMap, hqMapM, hqMapFunc,
    fun γ hγW => ?_⟩
  have hPair := pair_apply_mem (isFunction_of_isFunc hqMapFunc)
    ((dom_eq_of_isFunc hqMapFunc).symm ▸ hγW)
  obtain ⟨_, _, _, _, _, hEq, hγc⟩ := ZFSet.mem_sep.mp hPair
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  exact (hChoiceSpec γ (ZFSet.mem_sep.mp hγW).1 pStar (apply qMap γ) hγc).2

/-- Let `B` be an increasing `ω₁`-tower in `M₀`, and let `c` be the Cohen real added to `M₀` by a
generic filter for `Add(ω, 1)`. Then `nsvProdPoset M₀ M₁` has the countable chain condition in
`M₁ = M₀[c]` (Nyikos–Soukup–Veličković 1995, Lemma 2.2). -/
theorem nsvProdPoset_hasCCC (M₀ : CTM.{u})
    {B : ZFSet.{u}} (hBM : B ∈ M₀.carrier) (hB : IsIncOmega1TowerIn M₀.carrier B)
    {Gc : Set ZFSet.{u}}
    (hGc : IsGeneric (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))) Gc) :
    HasCCC
      (M₀.extend (cohenPoset M₀.carrier (zfNat 1)
        (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1)))
        hGc).carrier
      (nsvProdPoset M₀.carrier
        (M₀.extend (cohenPoset M₀.carrier (zfNat 1)
          (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1)))
          hGc).carrier
        (subset_genericExtension _ hGc.one_mem) hBM (cohenReal1_mem M₀ hGc)) := by
  have : TransitiveModel M₀.carrier := M₀.model
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset := cohenPoset M₀.carrier (zfNat 1) h1NatM
  let M₁ := M₀.extend poset hGc
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub : M₀.carrier ⊆ M₁.carrier := subset_genericExtension poset hGc.one_mem
  let c := cohenReal1 M₀ hGc
  have hcM : c ∈ M₁.carrier := cohenReal1_mem M₀ hGc
  let Q := nsvProdPoset M₀.carrier M₁.carrier hSub hBM hcM
  have h1Eq : aleph1In M₁.carrier = aleph1In M₀.carrier :=
    ccc_aleph1In_eq M₀ poset (cohenPoset_hasCCC h1NatM) hGc
  have h1M₀ : aleph1In M₀.carrier ∈ M₀.carrier := aleph1In_mem
  have hRawM₀ : nsvProdRaw M₀.carrier ∈ M₀.carrier := nsvProdRaw_mem
  have hW₀ : ZFSet.omega.{u} ∈ M₀.carrier := TransitiveModel.omega_mem
  have hPW₀ := TransitiveModel.powersetIn_mem (M := M₀.carrier) hW₀
  obtain ⟨hBadM₀, hBadFunc, hBadEq⟩ := nsvBadMap_mem_and_isFunc (M := M₀.carrier) hBM
  obtain ⟨hCrossM₀, hCrossFunc, hCrossEq⟩ := nsvCrossMap_mem_and_isFunc (M := M₀.carrier) hBM
  intro A hAM hAnti
  by_contra hAUnc
  obtain ⟨f, hfM₁, hfFuncA, hfInj⟩ :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hAM TransitiveModel.omega_mem hAUnc
  have hfM₁' : f ∈ M₁.carrier := hfM₁
  change ZFSet.IsFunc (aleph1In M₁.carrier) A f at hfFuncA
  change ∀ x₁ ∈ aleph1In M₁.carrier, ∀ x₂ ∈ aleph1In M₁.carrier,
    ∀ y ∈ A, ZFSet.pair x₁ y ∈ f → ZFSet.pair x₂ y ∈ f → x₁ = x₂ at hfInj
  have hfFuncRaw : ZFSet.IsFunc (aleph1In M₀.carrier) (nsvProdRaw M₀.carrier) f :=
    ⟨fun p hp => by
      obtain ⟨γ, hγ, q, hqA, rfl⟩ := ZFSet.mem_prod.mp (hfFuncA.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨h1Eq ▸ hγ, (mem_nsvProdP.mp (hAnti.1 hqA)).1⟩,
     fun γ hγ => hfFuncA.2 γ (h1Eq.symm ▸ hγ)⟩
  obtain ⟨τf, hτM, hτN, hτVal⟩ := hfM₁
  let ρN : ℕ → ZFSet.{u} := fun
    | 0 => τf
    | 1 => check poset.one (aleph1In M₀.carrier)
    | 2 => check poset.one (nsvProdRaw M₀.carrier)
    | 3 => check poset.one (nsvBadMap M₀.carrier B)
    | 4 => check poset.one (nsvCrossMap M₀.carrier B)
    | 5 => gDot poset.P poset.one
    | 6 => check poset.one ∅
    | 7 => check poset.one (zfNat 1)
    | _ => check poset.one (TransitiveModel.powersetIn M₀.carrier ZFSet.omega)
  have hρM : ∀ i, ρN i ∈ M₀.carrier := fun i => by
    match i with
    | 0 => exact hτM
    | 1 => exact check_mem poset.one_mem h1M₀
    | 2 => exact check_mem poset.one_mem hRawM₀
    | 3 => exact check_mem poset.one_mem hBadM₀
    | 4 => exact check_mem poset.one_mem hCrossM₀
    | 5 => exact gDot_mem poset
    | 6 => exact check_mem poset.one_mem (TransitiveModel.empty_mem M₀.carrier)
    | 7 => exact check_mem poset.one_mem h1NatM
    | _ + 8 => exact check_mem poset.one_mem hPW₀
  have hρN : ∀ i, IsName poset.P (ρN i) := fun i => by
    match i with
    | 0 => exact hτN
    | 1 | 2 | 3 | 4 | 6 | 7 | _ + 8 => exact isName_check poset.one_mem_P _
    | 5 => exact isName_gDot poset.one_mem_P
  have hOneGc : poset.one ∈ Gc := hGc.one_mem
  have hGcFilt : IsFilter poset Gc := hGc.toIsFilter
  have hRealM₁ : Realize M₁.carrier ZFFormula.nsvAntiF (val Gc ∘ ρN) := by
    have hGSetM₁ : genericSet poset Gc ∈ M₁.carrier :=
      genericSet_mem_genericExtension poset hGcFilt
    rw [realize_nsvAntiF (by simpa only [Function.comp_apply, hτVal, ρN] using hfM₁')
      (by simpa only [Function.comp_apply, val_check hOneGc, ρN] using hSub h1M₀)
      (by simpa only [Function.comp_apply, val_check hOneGc, ρN] using hSub hRawM₀)
      (by simpa only [Function.comp_apply, val_check hOneGc, ρN] using hSub hBadM₀)
      (by simpa only [Function.comp_apply, val_check hOneGc, ρN] using hSub hCrossM₀)
      (by simpa only [Function.comp_apply, val_gDot hGcFilt, ρN] using hGSetM₁)
      (by simpa only [Function.comp_apply, val_check hOneGc, ρN] using hSub hPW₀)]
    simp only [Function.comp_apply, ρN, hτVal, val_check hOneGc, val_gDot hGcFilt]
    refine ⟨hfFuncRaw, fun γ _ q hqR hγq S _ hqS n hnS ⟨p, hpG, h1p⟩ => ?_,
      fun γ₁ hγ₁ γ₂ hγ₂ hne q₁ hq₁R q₂ hq₂R ⟨h1, h2⟩ => ?_⟩
    · have hqA : q ∈ A := (ZFSet.pair_mem_prod.mp (hfFuncA.1 hγq)).2
      have hSEq : S = nsvBadSet B q :=
        (apply_eq_of_mem (isFunction_of_isFunc hBadFunc) hqS).symm.trans (hBadEq q hqR)
      have hnBad : n ∈ nsvBadSet B q := hSEq ▸ hnS
      exact (mem_nsvProdP.mp (hAnti.1 hqA)).2 n hnBad
        ((mem_cohenReal1_iff M₀ hGc).mpr
          ⟨(ZFSet.mem_sep.mp hnBad).1, p, (mem_genericSet hGc.subset).mp hpG, h1p⟩)
    · have hq₁A : q₁ ∈ A := (ZFSet.pair_mem_prod.mp (hfFuncA.1 h1)).2
      have hq₂A : q₂ ∈ A := (ZFSet.pair_mem_prod.mp (hfFuncA.1 h2)).2
      have hqne : q₁ ≠ q₂ := fun hEq => hne (hfInj γ₁ (h1Eq.symm ▸ hγ₁) γ₂ (h1Eq.symm ▸ hγ₂)
        q₁ hq₁A h1 (hEq ▸ h2))
      have hEx : ∃ n ∈ nsvCrossBad B q₁ q₂, n ∈ c := by
        by_contra hNo; push Not at hNo
        exact hAnti.2 q₁ hq₁A q₂ hq₂A hqne
          ((nsvProdPoset_compat_iff hSub hBM hcM (hAnti.1 hq₁A) (hAnti.1 hq₂A)).mpr hNo)
      obtain ⟨n, hnCross, hnc⟩ := hEx
      obtain ⟨_, p, hpG, h1p⟩ := (mem_cohenReal1_iff M₀ hGc).mp hnc
      have hPairC : ZFSet.pair (ZFSet.pair q₁ q₂) (nsvCrossBad B q₁ q₂) ∈
          nsvCrossMap M₀.carrier B := by
        rw [← hCrossEq q₁ hq₁R q₂ hq₂R]
        exact pair_apply_mem (isFunction_of_isFunc hCrossFunc)
          ((dom_eq_of_isFunc hCrossFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hq₁R, hq₂R⟩)
      exact ⟨nsvCrossBad B q₁ q₂, (ZFSet.pair_mem_prod.mp (hCrossFunc.1 hPairC)).2, hPairC,
        n, hnCross, p, (mem_genericSet hGc.subset).mpr hpG, h1p⟩
  obtain ⟨p₀, hp₀Gc, hp₀Forc⟩ := (truth_lemma hGc ZFFormula.nsvAntiF hρM hρN).mp hRealM₁
  have hp₀P : p₀ ∈ poset.P := hGc.subset hp₀Gc
  have hAllGen : ∀ (H : Set ZFSet.{u}) (hH : IsGeneric poset H), p₀ ∈ H →
      ZFSet.IsFunc (aleph1In M₀.carrier) (nsvProdRaw M₀.carrier) (val H τf) ∧
      (∀ γ ∈ aleph1In M₀.carrier, ∀ q ∈ nsvProdRaw M₀.carrier, ZFSet.pair γ q ∈ val H τf →
        ∀ n ∈ nsvBadSet B q, n ∉ cohenReal1 M₀ hH) ∧
      (∀ γ₁ ∈ aleph1In M₀.carrier, ∀ γ₂ ∈ aleph1In M₀.carrier, γ₁ ≠ γ₂ →
        ∀ q₁ ∈ nsvProdRaw M₀.carrier, ∀ q₂ ∈ nsvProdRaw M₀.carrier,
        ZFSet.pair γ₁ q₁ ∈ val H τf → ZFSet.pair γ₂ q₂ ∈ val H τf →
        ∃ n ∈ nsvCrossBad B q₁ q₂, n ∈ cohenReal1 M₀ hH) := fun H hH hp₀H => by
    let MH := M₀.extend poset hH
    have : TransitiveModel MH.carrier := MH.model
    have hSubH : M₀.carrier ⊆ MH.carrier := subset_genericExtension poset hH.one_mem
    have hOneH : poset.one ∈ H := hH.one_mem
    have hHFilt : IsFilter poset H := hH.toIsFilter
    have hGSetMH : genericSet poset H ∈ MH.carrier :=
      genericSet_mem_genericExtension poset hHFilt
    have hR : Realize MH.carrier ZFFormula.nsvAntiF (val H ∘ ρN) :=
      (truth_lemma hH ZFFormula.nsvAntiF hρM hρN).mpr ⟨p₀, hp₀H, hp₀Forc⟩
    have hValM : val H τf ∈ MH.carrier := ⟨τf, hτM, hτN, rfl⟩
    rw [realize_nsvAntiF (by simpa only [Function.comp_apply, ρN] using hValM)
      (by simpa only [Function.comp_apply, val_check hOneH, ρN] using hSubH h1M₀)
      (by simpa only [Function.comp_apply, val_check hOneH, ρN] using hSubH hRawM₀)
      (by simpa only [Function.comp_apply, val_check hOneH, ρN] using hSubH hBadM₀)
      (by simpa only [Function.comp_apply, val_check hOneH, ρN] using hSubH hCrossM₀)
      (by simpa only [Function.comp_apply, val_gDot hHFilt, ρN] using hGSetMH)
      (by simpa only [Function.comp_apply, val_check hOneH, ρN] using hSubH hPW₀)] at hR
    simp only [Function.comp_apply, ρN, val_check hOneH, val_gDot hHFilt] at hR
    refine ⟨hR.1, fun γ hγ q hqR hγq n hnBad hnc => ?_,
      fun γ₁ hγ₁ γ₂ hγ₂ hne q₁ hq₁R q₂ hq₂R h1 h2 => ?_⟩
    · obtain ⟨_, p, hpH, h1p⟩ := (mem_cohenReal1_iff M₀ hH).mp hnc
      have hPairB : ZFSet.pair q (nsvBadSet B q) ∈ nsvBadMap M₀.carrier B := by
        rw [← hBadEq q hqR]
        exact pair_apply_mem (isFunction_of_isFunc hBadFunc)
          ((dom_eq_of_isFunc hBadFunc).symm ▸ hqR)
      exact hR.2.1 γ hγ q hqR hγq _ (ZFSet.pair_mem_prod.mp (hBadFunc.1 hPairB)).2 hPairB n hnBad
        ⟨p, (mem_genericSet hH.subset).mpr hpH, h1p⟩
    · obtain ⟨S, _, hSC, n, hnS, p, hpG, h1p⟩ :=
        hR.2.2 γ₁ hγ₁ γ₂ hγ₂ hne q₁ hq₁R q₂ hq₂R ⟨h1, h2⟩
      have hSEq : S = nsvCrossBad B q₁ q₂ :=
        (apply_eq_of_mem (isFunction_of_isFunc hCrossFunc) hSC).symm.trans
          (hCrossEq q₁ hq₁R q₂ hq₂R)
      have hnC : n ∈ nsvCrossBad B q₁ q₂ := hSEq ▸ hnS
      exact ⟨n, hnC, (mem_cohenReal1_iff M₀ hH).mpr
        ⟨(ZFSet.mem_sep.mp hnC).1, p, (mem_genericSet hH.subset).mp hpG, h1p⟩⟩
  obtain ⟨pStar, hpStarP, hpStarLe, W, hWM, hWSub, hWUnc, qMap, hqMapM, hqMapFunc, hForc⟩ :=
    nsv_extract_forced_pairs M₀ hp₀P hτM hτN (fun H hH hp₀H => (hAllGen H hH hp₀H).1)
  have hPairInH : ∀ {H : Set ZFSet.{u}} (hH : IsGeneric poset H), pStar ∈ H →
      ∀ γ ∈ W, ZFSet.pair γ (apply qMap γ) ∈ val H τf := fun hH hpStarH γ hγW => by
    have hqR := apply_mem_codomain hqMapFunc hγW
    have h := (truth_mem hH
      (opairName_mem poset.one_mem
        (check_mem poset.one_mem (TransitiveModel.trans h1M₀ (hWSub hγW)))
        (check_mem poset.one_mem (TransitiveModel.trans hRawM₀ hqR)))
      hτM (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P γ)
        (isName_check poset.one_mem_P (apply qMap γ))) hτN).mpr ⟨pStar, hpStarH, hForc γ hγW⟩
    rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at h
  have hBadZero : ∀ γ ∈ W, ∀ n ∈ nsvBadSet B (apply qMap γ),
      ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ pStar := fun γ hγW n hnBad => by
    by_contra hNot0
    have hnW : n ∈ ZFSet.omega := (ZFSet.mem_sep.mp hnBad).1
    obtain ⟨pExt, hpExtP, hpExtLe, h1Ext⟩ := cohenCond_exists_one_ext hpStarP hnW hNot0
    obtain ⟨H, hH, hpExtH⟩ := exists_generic M₀ poset hpExtP
    have hpStarH : pStar ∈ H := hH.upward hpExtH hpStarP hpExtLe
    exact (hAllGen H hH (hH.upward hpStarH hp₀P hpStarLe)).2.1 γ (hWSub hγW) _
      (apply_mem_codomain hqMapFunc hγW) (hPairInH hH hpStarH γ hγW) n hnBad
      ((mem_cohenReal1_iff M₀ hH).mpr ⟨hnW, pExt, hpExtH, h1Ext⟩)
  obtain ⟨γ₁, hγ₁W, γ₂, hγ₂W, hne, p', hp'P, hp'Sub, hp'Zero⟩ :=
    nsv_lemma22_ground_combinatorics hBM hB hWM hWUnc hpStarP hqMapM hqMapFunc hBadZero
  obtain ⟨H, hH, hp'H⟩ := exists_generic M₀ poset hp'P
  have hpStarH : pStar ∈ H :=
    hH.upward hp'H hpStarP ((cohenPoset_le_iff h1NatM).mpr ⟨hp'P, hpStarP, hp'Sub⟩)
  obtain ⟨n, hnCross, hnc⟩ := (hAllGen H hH (hH.upward hpStarH hp₀P hpStarLe)).2.2
    γ₁ (hWSub hγ₁W) γ₂ (hWSub hγ₂W) hne _ (apply_mem_codomain hqMapFunc hγ₁W)
    _ (apply_mem_codomain hqMapFunc hγ₂W) (hPairInH hH hpStarH γ₁ hγ₁W)
    (hPairInH hH hpStarH γ₂ hγ₂W)
  exact not_mem_cohenReal1_of_zero M₀ hH hp'H (hp'Zero n hnCross) hnc

end

end TopologyByExample.Forcing
