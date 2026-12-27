/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.Condensation
public import TopologyByExample.Forcing.Constructible.DiamondStat.Guess
public import TopologyByExample.Forcing.Submodels.SkolemClub

/-!
# `♢` for stationary systems at a regular cardinal

The guessing sequence made from least counterexamples works. The least counterexample to it would be
collapsed, by condensation, to the guess at some ordinal in the club of closure points.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel (funsIn funsIn_mem mem_funsIn powersetIn powersetIn_mem mem_powersetIn)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Helper: limit levels `lStage lam` are closed under Kuratowski ordered pairs. -/
private theorem pair_mem_lStage_of_limit {lam : Ordinal.{u}} (hLim : Order.IsSuccLimit lam)
    {a b : ZFSet.{u}} (ha : a ∈ lStage lam) (hb : b ∈ lStage lam) :
    ZFSet.pair a b ∈ lStage lam := by
  have h0 : lam ≠ 0 := hLim.ne_bot
  have hns : ∀ β, lam ≠ Order.succ β := fun β h => hLim.isSuccPrelimit β (h ▸ Order.covBy_succ β)
  obtain ⟨α₁, h₁, ha₁⟩ := (mem_lStage_limit h0 hns).mp ha
  obtain ⟨α₂, h₂, hb₂⟩ := (mem_lStage_limit h0 hns).mp hb
  have hmax : max α₁ α₂ < lam := max_lt h₁ h₂
  have hlt2 : Order.succ (Order.succ (max α₁ α₂)) < lam :=
    hLim.succ_lt (hLim.succ_lt hmax)
  exact (mem_lStage_limit h0 hns).mpr ⟨Order.succ (Order.succ (max α₁ α₂)), hlt2,
    pair_mem_lStage_add_two (lStage_mono (le_max_left α₁ α₂) ha₁)
      (lStage_mono (le_max_right α₁ α₂) hb₂)⟩

/-- Helper: an elementary Skolem hull `H ≺ lStage lam` (for limit `lam`) is closed under pairs. -/
private theorem skolemHull_pair_mem {lam : Ordinal.{u}} (hLim : Order.IsSuccLimit lam)
    {X a b : ZFSet.{u}} (ha : a ∈ skolemHull (lStage lam) (lOrder lam) X)
    (hb : b ∈ skolemHull (lStage lam) (lOrder lam) X) :
    ZFSet.pair a b ∈ skolemHull (lStage lam) (lOrder lam) X := by
  have hT : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage lam } :=
    fun _ _ hx hy => isTransitive_lStage lam _ hx hy
  have hWO : IsStrictWellOrder (lStage lam) (lOrder lam) := isStrictWellOrder_lOrder lam
  obtain ⟨φP, _, hφP⟩ := PureDelta0.isPair 1 2 0
  let ρ : ℕ → ZFSet.{u} := fun | 0 => a | _ => b
  have hρH : ∀ i, ρ i ∈ skolemHull (lStage lam) (lOrder lam) X := fun i => by
    cases i <;> assumption
  have hρL : ∀ i, ρ i ∈ lStage lam := fun i => skolemHull_subset_ambient (hρH i)
  have hL : Realize { z : ZFSet.{u} | z ∈ lStage lam } (ZFFormula.ex φP) ρ := by
    refine ⟨ZFSet.pair a b, pair_mem_lStage_of_limit hLim (hρL 0) (hρL 1), ?_⟩
    exact (hφP _ hT _ (fun i => by
      cases i with
      | zero => exact pair_mem_lStage_of_limit hLim (hρL 0) (hρL 1)
      | succ i => exact hρL i)).mpr rfl
  obtain ⟨p, hpH, hpReal⟩ := (skolemHull_realize_iff hWO (ZFFormula.ex φP) ρ hρH).mpr hL
  have hpRealL : Realize { z : ZFSet.{u} | z ∈ lStage lam } φP (envCons p ρ) :=
    (skolemHull_realize_iff hWO φP (envCons p ρ) (fun i => by
      cases i with | zero => exact hpH | succ i => exact hρH i)).mp hpReal
  have hpEq : p = ZFSet.pair a b :=
    (hφP _ hT _ (fun i => by
      cases i with
      | zero => exact skolemHull_subset_ambient hpH
      | succ i => exact hρL i)).mp hpRealL
  exact hpEq ▸ hpH

/-- Helper: if `ZFSet.pair a b ∈ skolemHull (lStage lam) (lOrder lam) X`, then `a, b ∈ H`. -/
private theorem skolemHull_pair_fst_snd_mem {lam : Ordinal.{u}} {X a b : ZFSet.{u}}
    (hp : ZFSet.pair a b ∈ skolemHull (lStage lam) (lOrder lam) X) :
    a ∈ skolemHull (lStage lam) (lOrder lam) X ∧
    b ∈ skolemHull (lStage lam) (lOrder lam) X := by
  have hT : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage lam } :=
    fun _ _ hx hy => isTransitive_lStage lam _ hx hy
  have hWO : IsStrictWellOrder (lStage lam) (lOrder lam) := isStrictWellOrder_lOrder lam
  have hpL : ZFSet.pair a b ∈ lStage lam := skolemHull_subset_ambient hp
  have haL : a ∈ lStage lam :=
    isTransitive_lStage lam _ (isTransitive_lStage lam _ hpL (ZFSet.mem_insert _ _))
      (ZFSet.mem_singleton.mpr rfl)
  have hbL : b ∈ lStage lam :=
    isTransitive_lStage lam _ (isTransitive_lStage lam _ hpL
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨φP, _, hφP⟩ := PureDelta0.isPair 1 0 2
  let ρ : ℕ → ZFSet.{u} := fun _ => ZFSet.pair a b
  have hρH : ∀ i, ρ i ∈ skolemHull (lStage lam) (lOrder lam) X := fun _ => hp
  have hL : Realize { z : ZFSet.{u} | z ∈ lStage lam } (ZFFormula.ex (ZFFormula.ex φP)) ρ :=
    ⟨a, haL, b, hbL, (hφP _ hT _ (fun i => by
      rcases i with _ | _ | i <;> [exact hbL; exact haL; exact hpL])).mpr rfl⟩
  obtain ⟨x, hxH, y, hyH, hxy⟩ :=
    (skolemHull_realize_iff hWO (ZFFormula.ex (ZFFormula.ex φP)) ρ hρH).mpr hL
  have hxyL := (skolemHull_realize_iff hWO φP (envCons y (envCons x ρ)) (fun i => by
    rcases i with _ | _ | i <;> [exact hyH; exact hxH; exact hp])).mp hxy
  have hEq : ZFSet.pair a b = ZFSet.pair x y :=
    (hφP _ hT _ (fun i => by
      rcases i with _ | _ | i <;>
        [exact skolemHull_subset_ambient hyH; exact skolemHull_subset_ambient hxH; exact hpL])).mp
      hxyL
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  exact ⟨hxH, hyH⟩

/-- Helper: if `f ∈ H`, `a ∈ H`, `IsFunction f`, and `a ∈ dom f`, then `apply f a ∈ H`. -/
private theorem skolemHull_apply_mem {lam : Ordinal.{u}} {X f a : ZFSet.{u}}
    (hfH : f ∈ skolemHull (lStage lam) (lOrder lam) X)
    (haH : a ∈ skolemHull (lStage lam) (lOrder lam) X)
    (hfFunc : IsFunction f) (haDom : a ∈ dom f) :
    apply f a ∈ skolemHull (lStage lam) (lOrder lam) X := by
  have hT : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage lam } :=
    fun _ _ hx hy => isTransitive_lStage lam _ hx hy
  have hWO : IsStrictWellOrder (lStage lam) (lOrder lam) := isStrictWellOrder_lOrder lam
  have hfL : f ∈ lStage lam := skolemHull_subset_ambient hfH
  have haL : a ∈ lStage lam := skolemHull_subset_ambient haH
  have hpf : ZFSet.pair a (apply f a) ∈ f := pair_apply_mem hfFunc haDom
  have hyL : apply f a ∈ lStage lam :=
    isTransitive_lStage lam _ (isTransitive_lStage lam _ (isTransitive_lStage lam _ hfL hpf)
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨φP, _, hφP⟩ := PureDelta0.pair_mem 1 0 2
  let ρ : ℕ → ZFSet.{u} := fun | 0 => a | _ => f
  have hρH : ∀ i, ρ i ∈ skolemHull (lStage lam) (lOrder lam) X := fun i => by
    cases i <;> assumption
  have hL : Realize { z : ZFSet.{u} | z ∈ lStage lam } (ZFFormula.ex φP) ρ :=
    ⟨apply f a, hyL, (hφP _ hT _ (fun i => by
      cases i with
      | zero => exact hyL
      | succ i => cases i <;> assumption)).mpr hpf⟩
  obtain ⟨y, hyH, hyReal⟩ := (skolemHull_realize_iff hWO (ZFFormula.ex φP) ρ hρH).mpr hL
  have hyRealL := (skolemHull_realize_iff hWO φP (envCons y ρ) (fun i => by
    cases i with | zero => exact hyH | succ i => exact hρH i)).mp hyReal
  have hayf : ZFSet.pair a y ∈ f := (hφP _ hT _ (fun i => by
    cases i with
    | zero => exact skolemHull_subset_ambient hyH
    | succ i => cases i <;> assumption)).mp hyRealL
  have hyEq : y = apply f a := (apply_eq_of_mem hfFunc hayf).symm
  exact hyEq ▸ hyH

/-- Helper: Mostowski collapse of an elementary hull `H ≺ lStage lam` onto `lStage β` commutes
with ordered pairs. -/
private theorem mostowskiCollapse_pair {lam β : Ordinal.{u}} (hLim : Order.IsSuccLimit lam)
    {X a b : ZFSet.{u}}
    (hImg : mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam) X } ''
      { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam) X } =
      { z : ZFSet.{u} | z ∈ lStage β })
    (ha : a ∈ skolemHull (lStage lam) (lOrder lam) X)
    (hb : b ∈ skolemHull (lStage lam) (lOrder lam) X) :
    mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam) X }
      (ZFSet.pair a b) =
    ZFSet.pair
      (mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam) X } a)
      (mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam) X } b) := by
  let H := skolemHull (lStage lam) (lOrder lam) X
  let π := mostowskiCollapse { z : ZFSet.{u} | z ∈ H }
  have hWO : IsStrictWellOrder (lStage lam) (lOrder lam) := isStrictWellOrder_lOrder lam
  have hTL : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage lam } :=
    fun _ _ hx hy => isTransitive_lStage lam _ hx hy
  have hTβ : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage β } :=
    fun _ _ hx hy => isTransitive_lStage β _ hx hy
  have hHExt : IsExtensionalIn { z : ZFSet.{u} | z ∈ H } :=
    skolemHull_isExtensionalIn (isTransitive_lStage lam) hWO
  have hpH : ZFSet.pair a b ∈ H := skolemHull_pair_mem hLim ha hb
  obtain ⟨φP, _, hφP⟩ := PureDelta0.isPair 0 1 2
  let ρ : ℕ → ZFSet.{u} := fun | 0 => a | 1 => b | _ => ZFSet.pair a b
  have hρH : ∀ i, ρ i ∈ H := fun i => by rcases i with _ | _ | i <;> assumption
  have hL : Realize { z : ZFSet.{u} | z ∈ lStage lam } φP ρ :=
    (hφP _ hTL ρ (fun i => skolemHull_subset_ambient (hρH i))).mpr rfl
  have hH : Realize { z : ZFSet.{u} | z ∈ H } φP ρ :=
    (skolemHull_realize_iff hWO φP ρ hρH).mpr hL
  have hβ : Realize { z : ZFSet.{u} | z ∈ lStage β } φP (π ∘ ρ) := by
    rw [← hImg]
    exact (realize_mostowskiCollapse_image hHExt φP ρ hρH).mpr hH
  have hπρ : ∀ i, π (ρ i) ∈ lStage β := fun i => by
    have : π (ρ i) ∈ π '' { z : ZFSet.{u} | z ∈ H } := ⟨ρ i, hρH i, rfl⟩
    rwa [hImg] at this
  exact (hφP _ hTβ (π ∘ ρ) hπρ).mp hβ

/-- `PureFormula` expressing that no `q' <_L q` in `T` is a counterexample `(h, D)` for `(κ, S, g)`
(`0=κ, 1=S, 2=g, 3=q`). -/
private theorem pureFormula_noSmallerCounterex :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ q' ∈ T, IsLOrderLt T q' (ρ 3) →
        ¬ (∃ h D, q' = ZFSet.pair h D ∧ ZFSet.IsFunc (ρ 0) (ρ 0) h ∧ IsClubInAt (ρ 0) D ∧
            ∀ ξ ∈ D, (∃ y ∈ T, ZFSet.pair h y ∈ ρ 1 ∧ ξ ∈ y) →
              ∃ h' ∈ T, ZFSet.pair ξ h' ∈ ρ 2 ∧
                ¬ ((∀ p ∈ h, (∃ a ∈ ξ, ∃ u ∈ ρ 0, p = ZFSet.pair a u) → p ∈ h') ∧
                   (∀ p ∈ h', p ∈ h ∧ ∃ a ∈ ξ, ∃ u ∈ ρ 0, p = ZFSet.pair a u)))) := by
  have hHitS : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∃ y ∈ T, ZFSet.pair (ρ 2) y ∈ ρ 5 ∧ ρ 0 ∈ y) :=
    PureFormula.ex ((PureDelta0.pair_mem 3 0 6).and (PureDelta0.mem 1 0)).toPureFormula
  have hMissG : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∃ h' ∈ T, ZFSet.pair (ρ 0) h' ∈ ρ 6 ∧
        ¬ ((∀ p ∈ ρ 2, (∃ a ∈ ρ 0, ∃ u ∈ ρ 4, p = ZFSet.pair a u) → p ∈ h') ∧
           (∀ p ∈ h', p ∈ ρ 2 ∧ ∃ a ∈ ρ 0, ∃ u ∈ ρ 4, p = ZFSet.pair a u))) := by
    have hEqR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ p ∈ ρ 3, (∃ a ∈ ρ 1, ∃ u ∈ ρ 5, p = ZFSet.pair a u) → p ∈ ρ 0) ∧
        (∀ p ∈ ρ 0, p ∈ ρ 3 ∧ ∃ a ∈ ρ 1, ∃ u ∈ ρ 5, p = ZFSet.pair a u)) :=
      (PureDelta0.ball 3 ((PureDelta0.bex 2 (PureDelta0.bex 7 (PureDelta0.isPair 1 0 2))).imp
        (PureDelta0.mem 0 1))).and
        (PureDelta0.ball 0 ((PureDelta0.mem 0 4).and
          (PureDelta0.bex 2 (PureDelta0.bex 7 (PureDelta0.isPair 1 0 2)))))
    exact PureFormula.ex ((PureDelta0.pair_mem 1 0 7).and hEqR.not).toPureFormula
  have hBad : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∃ h ∈ T, ∃ D ∈ T, ρ 0 = ZFSet.pair h D ∧ ZFSet.IsFunc (ρ 1) (ρ 1) h ∧ IsClubInAt (ρ 1) D ∧
        ∀ ξ ∈ D, (∃ y ∈ T, ZFSet.pair h y ∈ ρ 2 ∧ ξ ∈ y) →
          ∃ h' ∈ T, ZFSet.pair ξ h' ∈ ρ 3 ∧
            ¬ ((∀ p ∈ h, (∃ a ∈ ξ, ∃ u ∈ ρ 1, p = ZFSet.pair a u) → p ∈ h') ∧
               (∀ p ∈ h', p ∈ h ∧ ∃ a ∈ ξ, ∃ u ∈ ρ 1, p = ZFSet.pair a u))) :=
    PureFormula.ex (PureFormula.ex
      ((PureDelta0.isPair 1 0 2).toPureFormula.and
        ((PureDelta0.isFunc 3 3 1).toPureFormula.and
          ((pureDelta0_isClubInAt 3 0).toPureFormula.and
            (PureFormula.ball 0 (hHitS.imp hMissG))))))
  have hAll := PureFormula.all ((pureFormula_isLOrderLt 0 4).imp hBad.not)
  refine hAll.of_iff fun T hT ρ _ => forall_congr' fun q' => forall_congr' fun hq' =>
    imp_congr_right fun _ => not_congr ?_
  constructor
  · rintro ⟨h, _, D, _, hq'Eq, hRest⟩; exact ⟨h, D, hq'Eq, hRest⟩
  · rintro ⟨h, D, rfl, hRest⟩
    have hhT : h ∈ T := hT (hT hq' (ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl)
    have hDT : D ∈ T := hT (hT hq' (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    exact ⟨h, hhT, D, hDT, rfl, hRest⟩

/-- Helper: evaluate the Mostowski collapse `π : H ≃ lStage β` on `(κ, S, g, f₀, C₀)` at a point
`α ∈ C₀ ∩ E` of the Skolem-hull club. -/
private theorem diamondStat_collapse_eval {lam β : Ordinal.{u}}
    (hLamLim : Order.IsSuccLimit lam)
    {κ S g f₀ C₀ α : ZFSet.{u}}
    (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) (h0κ : (∅ : ZFSet.{u}) ∈ κ)
    (hSys : IsStationarySystemIn M κ S)
    (hgFunc : ZFSet.IsFunc κ (powersetIn M (ZFSet.prod κ κ)) g)
    (hgSub : ∀ ξ ∈ κ, ZFSet.IsFunc ξ ξ (apply g ξ))
    (hf₀Func : ZFSet.IsFunc κ κ f₀) (hC₀Club : IsClubInAt κ C₀)
    (hακ : α ∈ κ)
    (hHullInt : ∀ ξ ∈ κ, ξ ∈ skolemHull (lStage lam) (lOrder lam)
      (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) ↔ ξ ∈ α)
    (hBaseH : insert κ (insert S (insert g (insert f₀ (insert C₀ α)))) ⊆
      skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))))
    (hβM : lStage β ∈ M)
    (hπMem : ∀ x ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))),
      ∀ y ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))),
      x ∈ y ↔
        mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
          (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } x ∈
        mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
          (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } y)
    (hπSurj : ∀ z ∈ lStage β, ∃ x ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))),
      mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } x = z)
    (hImg : mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } ''
      { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } =
      { z : ZFSet.{u} | z ∈ lStage β }) :
    let H := skolemHull (lStage lam) (lOrder lam)
      (insert κ (insert S (insert g (insert f₀ (insert C₀ α)))))
    let π := mostowskiCollapse { z : ZFSet.{u} | z ∈ H }
    (∀ z ∈ α, π z = z) ∧
    π κ = α ∧ π f₀ = restrict f₀ α ∧ π C₀ = C₀ ∩ α ∧ π g = restrict g α ∧
    π (ZFSet.pair f₀ C₀) = ZFSet.pair (restrict f₀ α) (C₀ ∩ α) ∧
    ZFSet.IsFunc α α (restrict f₀ α) ∧ IsClubInAt α (C₀ ∩ α) ∧
    (∀ ξ ∈ α, apply g ξ ∈ lStage β) ∧
    (∀ h' ∈ lStage β, ZFSet.IsFunc α α h' → ∀ y ∈ lStage β, ZFSet.pair h' y ∈ π S →
      ∀ ξ ∈ α, ξ ∈ y → ξ ∈ apply S (zeroExt κ α h')) := by
  let H := skolemHull (lStage lam) (lOrder lam)
    (insert κ (insert S (insert g (insert f₀ (insert C₀ α)))))
  let π := mostowskiCollapse { z : ZFSet.{u} | z ∈ H }
  have hWO : IsStrictWellOrder (lStage lam) (lOrder lam) := isStrictWellOrder_lOrder lam
  have hTL : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage lam } :=
    fun _ _ hx hy => isTransitive_lStage lam _ hx hy
  have hTβ : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage β } :=
    fun _ _ hx hy => isTransitive_lStage β _ hx hy
  have hHExt : IsExtensionalIn { z : ZFSet.{u} | z ∈ H } :=
    skolemHull_isExtensionalIn (isTransitive_lStage lam) hWO
  have hπPairEq : ∀ {a b : ZFSet.{u}}, a ∈ H → b ∈ H →
      π (ZFSet.pair a b) = ZFSet.pair (π a) (π b) := fun ha hb =>
    mostowskiCollapse_pair hLamLim hImg ha hb
  have hκH : κ ∈ H := hBaseH (by simp only [ZFSet.mem_insert_iff, true_or])
  have hSH : S ∈ H := hBaseH (by simp only [ZFSet.mem_insert_iff, true_or, or_true])
  have hgH : g ∈ H := hBaseH (by simp only [ZFSet.mem_insert_iff, true_or, or_true])
  have hf₀H : f₀ ∈ H := hBaseH (by simp only [ZFSet.mem_insert_iff, true_or, or_true])
  have hC₀H : C₀ ∈ H := hBaseH (by simp only [ZFSet.mem_insert_iff, true_or, or_true])
  have hαH : α ⊆ H := fun z hz => hBaseH (by simp only [ZFSet.mem_insert_iff, hz, or_true])
  have hαOrd : ZFSet.IsOrdinal α := hκOrd.mem hακ
  have hFixα : ∀ z ∈ α, π z = z := mostowskiCollapse_eq_self_of_transitive hαH hαOrd.isTransitive
  have hπκ : π κ = α := by
    ext z; rw [mem_mostowskiCollapse]; simp only [Set.mem_ofPred_eq]
    exact ⟨fun ⟨w, hwH, hwκ, hwz⟩ => hwz ▸ by
        have hwα := (hHullInt w hwκ).mp hwH; change π w ∈ α; rwa [hFixα w hwα],
      fun hzα => ⟨z, hαH hzα, hκOrd.isTransitive _ hακ hzα, hFixα z hzα⟩⟩
  have hπC₀ : π C₀ = C₀ ∩ α := by
    ext z; rw [mem_mostowskiCollapse, ZFSet.mem_inter]; simp only [Set.mem_ofPred_eq]
    exact ⟨fun ⟨w, hwH, hwC, hwz⟩ => hwz ▸ by
        have hwα := (hHullInt w (hC₀Club.1 hwC)).mp hwH
        change π w ∈ C₀ ∧ π w ∈ α; rw [hFixα w hwα]; exact ⟨hwC, hwα⟩,
      fun ⟨hzC, hzα⟩ => ⟨z, hαH hzα, hzC, hFixα z hzα⟩⟩
  have hπf₀ : π f₀ = restrict f₀ α := by
    ext z; rw [mem_mostowskiCollapse, mem_restrict]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨p, hpH, hpf, rfl⟩
      obtain ⟨ξ, hξκ, u, huκ, rfl⟩ := ZFSet.mem_prod.mp (hf₀Func.1 hpf)
      obtain ⟨hξH, huH⟩ := skolemHull_pair_fst_snd_mem hpH
      have hξα : ξ ∈ α := (hHullInt ξ hξκ).mp hξH
      have huα : u ∈ α := (hHullInt u huκ).mp huH
      have hπp : π (ZFSet.pair ξ u) = ZFSet.pair ξ u := by
        rw [hπPairEq hξH huH, hFixα ξ hξα, hFixα u huα]
      change π (ZFSet.pair ξ u) ∈ f₀ ∧ ∃ a ∈ α, ∃ b, π (ZFSet.pair ξ u) = ZFSet.pair a b
      rw [hπp]; exact ⟨hpf, ξ, hξα, u, rfl⟩
    · rintro ⟨hzf, ξ, hξα, u, rfl⟩
      have hξκ : ξ ∈ κ := hκOrd.isTransitive _ hακ hξα
      have huEq : u = apply f₀ ξ := (apply_eq_of_mem (isFunction_of_isFunc hf₀Func) hzf).symm
      have huH : u ∈ H := huEq ▸ skolemHull_apply_mem hf₀H (hαH hξα)
        (isFunction_of_isFunc hf₀Func) ((dom_eq_of_isFunc hf₀Func).symm ▸ hξκ)
      have huα : u ∈ α := (hHullInt u (ZFSet.pair_mem_prod.mp (hf₀Func.1 hzf)).2).mp huH
      refine ⟨ZFSet.pair ξ u, skolemHull_pair_mem hLamLim (hαH hξα) huH, hzf, ?_⟩
      change π (ZFSet.pair ξ u) = ZFSet.pair ξ u
      rw [hπPairEq (hαH hξα) huH, hFixα ξ hξα, hFixα u huα]
  have hFixgVal : ∀ ξ ∈ α, apply g ξ ∈ H ∧ π (apply g ξ) = apply g ξ := by
    intro ξ hξα
    have hξκ : ξ ∈ κ := hκOrd.isTransitive _ hακ hξα
    have hgξH : apply g ξ ∈ H := skolemHull_apply_mem hgH (hαH hξα)
      (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξκ)
    refine ⟨hgξH, ?_⟩
    have hgξF := hgSub ξ hξκ
    ext w; rw [mem_mostowskiCollapse]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨p, _, hpg, rfl⟩
      obtain ⟨a, haξ, b, hbξ, rfl⟩ := ZFSet.mem_prod.mp (hgξF.1 hpg)
      have haα : a ∈ α := hαOrd.isTransitive _ hξα haξ
      have hbα : b ∈ α := hαOrd.isTransitive _ hξα hbξ
      change π (ZFSet.pair a b) ∈ apply g ξ
      rw [hπPairEq (hαH haα) (hαH hbα), hFixα a haα, hFixα b hbα]
      exact hpg
    · intro hwg
      obtain ⟨a, haξ, b, hbξ, rfl⟩ := ZFSet.mem_prod.mp (hgξF.1 hwg)
      have haα : a ∈ α := hαOrd.isTransitive _ hξα haξ
      have hbα : b ∈ α := hαOrd.isTransitive _ hξα hbξ
      refine ⟨ZFSet.pair a b, skolemHull_pair_mem hLamLim (hαH haα) (hαH hbα), hwg, ?_⟩
      change π (ZFSet.pair a b) = ZFSet.pair a b
      rw [hπPairEq (hαH haα) (hαH hbα), hFixα a haα, hFixα b hbα]
  have hπg : π g = restrict g α := by
    ext z; rw [mem_mostowskiCollapse, mem_restrict]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨p, hpH, hpg, rfl⟩
      obtain ⟨ξ, hξκ, h, _, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hpg)
      obtain ⟨hξH, hhH⟩ := skolemHull_pair_fst_snd_mem hpH
      have hξα : ξ ∈ α := (hHullInt ξ hξκ).mp hξH
      have hhEq : h = apply g ξ := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hpg).symm
      change π (ZFSet.pair ξ h) ∈ g ∧ ∃ a ∈ α, ∃ b, π (ZFSet.pair ξ h) = ZFSet.pair a b
      rw [hπPairEq hξH hhH, hFixα ξ hξα, hhEq, (hFixgVal ξ hξα).2]
      exact ⟨hhEq ▸ hpg, ξ, hξα, apply g ξ, rfl⟩
    · rintro ⟨hzg, ξ, hξα, h, rfl⟩
      have hhEq : h = apply g ξ := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hzg).symm
      have hhH : h ∈ H := hhEq ▸ (hFixgVal ξ hξα).1
      refine ⟨ZFSet.pair ξ h, skolemHull_pair_mem hLamLim (hαH hξα) hhH, hzg, ?_⟩
      change π (ZFSet.pair ξ h) = ZFSet.pair ξ h
      rw [hπPairEq (hαH hξα) hhH, hFixα ξ hξα, hhEq, (hFixgVal ξ hξα).2]
  have hπPair : π (ZFSet.pair f₀ C₀) = ZFSet.pair (restrict f₀ α) (C₀ ∩ α) := by
    rw [hπPairEq hf₀H hC₀H, hπf₀, hπC₀]
  have hf₀rFunc : ZFSet.IsFunc α α (restrict f₀ α) := by
    refine ⟨fun p hp => ?_, fun ξ hξα => ?_⟩
    · obtain ⟨hpf, ξ, hξα, u, rfl⟩ := mem_restrict.mp hp
      have hξκ : ξ ∈ κ := hκOrd.isTransitive _ hακ hξα
      have huEq : u = apply f₀ ξ := (apply_eq_of_mem (isFunction_of_isFunc hf₀Func) hpf).symm
      have huH : u ∈ H := huEq ▸ skolemHull_apply_mem hf₀H (hαH hξα)
        (isFunction_of_isFunc hf₀Func) ((dom_eq_of_isFunc hf₀Func).symm ▸ hξκ)
      exact ZFSet.pair_mem_prod.mpr
        ⟨hξα, (hHullInt u (ZFSet.pair_mem_prod.mp (hf₀Func.1 hpf)).2).mp huH⟩
    · obtain ⟨u, hξu, hUniq⟩ := hf₀Func.2 ξ (hκOrd.isTransitive _ hακ hξα)
      exact ⟨u, mem_restrict.mpr ⟨hξu, ξ, hξα, u, rfl⟩,
        fun u' hu' => hUniq u' (mem_restrict.mp hu').1⟩
  have hC₀rClub : IsClubInAt α (C₀ ∩ α) := by
    obtain ⟨φC, _, hφC⟩ := pureDelta0_isClubInAt 0 1
    let ρ : ℕ → ZFSet.{u} := fun | 0 => κ | _ => C₀
    have hρH : ∀ i, ρ i ∈ H := fun i => by cases i <;> assumption
    have hL : Realize { z : ZFSet.{u} | z ∈ lStage lam } φC ρ :=
      (hφC _ hTL ρ (fun i => skolemHull_subset_ambient (hρH i))).mpr hC₀Club
    have hH : Realize { z : ZFSet.{u} | z ∈ H } φC ρ :=
      (skolemHull_realize_iff hWO φC ρ hρH).mpr hL
    have hβ : Realize { z : ZFSet.{u} | z ∈ lStage β } φC (π ∘ ρ) := by
      rw [← hImg]; exact (realize_mostowskiCollapse_image hHExt φC ρ hρH).mpr hH
    have hπρ : ∀ i, π (ρ i) ∈ lStage β := fun i => by
      have : π (ρ i) ∈ π '' { z : ZFSet.{u} | z ∈ H } := ⟨ρ i, hρH i, rfl⟩
      rwa [hImg] at this
    simpa only [Function.comp_apply, ρ, hπκ, hπC₀] using (hφC _ hTβ (π ∘ ρ) hπρ).mp hβ
  have hgValβ : ∀ ξ ∈ α, apply g ξ ∈ lStage β := fun ξ hξα => by
    have : π (apply g ξ) ∈ π '' { z : ZFSet.{u} | z ∈ H } := ⟨apply g ξ, (hFixgVal ξ hξα).1, rfl⟩
    rw [hImg, (hFixgVal ξ hξα).2] at this; exact this
  have hπSBack : ∀ h' ∈ lStage β, ZFSet.IsFunc α α h' → ∀ y ∈ lStage β,
      ZFSet.pair h' y ∈ π S → ∀ ξ ∈ α, ξ ∈ y → ξ ∈ apply S (zeroExt κ α h') := by
    intro h' hh'β hh'F y hyβ hpπS ξ hξα hξy
    obtain ⟨h, hhH, rfl⟩ := hπSurj h' hh'β
    obtain ⟨yH, hyH, rfl⟩ := hπSurj y hyβ
    have hpH : ZFSet.pair h yH ∈ H := skolemHull_pair_mem hLamLim hhH hyH
    have hpyS : ZFSet.pair h yH ∈ S := by
      have h1 : π (ZFSet.pair h yH) ∈ π S := by
        rw [hπPairEq hhH hyH]; exact hpπS
      exact (hπMem _ hpH _ hSH).mpr h1
    have hhFuns : h ∈ funsIn M κ κ := (ZFSet.pair_mem_prod.mp (hSys.1.1 hpyS)).1
    have hhF : ZFSet.IsFunc κ κ h := ((mem_funsIn hκM hκM).mp hhFuns).2
    have hyHEq : yH = apply S h := (apply_eq_of_mem (isFunction_of_isFunc hSys.1) hpyS).symm
    have hξyH : ξ ∈ yH := (hπMem _ (hαH hξα) _ hyH).mpr
      (by change π ξ ∈ π yH; rw [hFixα ξ hξα]; exact hξy)
    have hh'M : π h ∈ M := TransitiveModel.trans hβM hh'β
    obtain ⟨hExtFuns, hExtAg, _⟩ := zeroExt_props hκM hκOrd h0κ hακ hh'M hh'F
    have hAgree : ∀ δ ∈ ξ, apply h δ = apply (zeroExt κ α (π h)) δ := fun δ hδξ => by
      have hδα : δ ∈ α := hαOrd.isTransitive _ hξα hδξ
      have huα : apply (π h) δ ∈ α := apply_mem_codomain hh'F hδα
      have hpπh : ZFSet.pair δ (apply (π h) δ) ∈ π h :=
        pair_apply_mem (isFunction_of_isFunc hh'F) ((dom_eq_of_isFunc hh'F).symm ▸ hδα)
      have hph : ZFSet.pair δ (apply (π h) δ) ∈ h := by
        have h1 : π (ZFSet.pair δ (apply (π h) δ)) ∈ π h := by
          rw [hπPairEq (hαH hδα) (hαH huα), hFixα δ hδα, hFixα _ huα]; exact hpπh
        exact (hπMem _ (skolemHull_pair_mem hLamLim (hαH hδα) (hαH huα)) _ hhH).mpr h1
      rw [apply_eq_of_mem (isFunction_of_isFunc hhF) hph, hExtAg δ hδα]
    exact (hSys.2.2 h hhFuns (zeroExt κ α (π h)) hExtFuns ξ (hκOrd.isTransitive _ hακ hξα)
      hAgree).mp (hyHEq ▸ hξyH)
  exact ⟨hFixα, hπκ, hπf₀, hπC₀, hπg, hπPair, hf₀rFunc, hC₀rClub, hgValβ, hπSBack⟩

/-- Helper: transfer `NoSmallerCounterex` from `lStage lam` via `H ≺ lStage lam` and
`π : H ≃ lStage β`. -/
private theorem diamondStat_transfer_noSmall {θ₀ lam β : Ordinal.{u}}
    (hLamLim : Order.IsSuccLimit lam) (hLamOm : Ordinal.omega0.{u} < lam) (hθ₀LtLam : θ₀ < lam)
    {κ S g f₀ C₀ α : ZFSet.{u}}
    (hκM : κ ∈ M) (hStageM : lStage lam ∈ M)
    (hPowκLθ₀ : powersetIn M κ ∈ lStage θ₀)
    (hSys : IsStationarySystemIn M κ S)
    (hgFunc : ZFSet.IsFunc κ (powersetIn M (ZFSet.prod κ κ)) g)
    (hp₀Lθ₀ : ZFSet.pair f₀ C₀ ∈ lStage θ₀)
    (hp₀Min : ∀ q' ∈ lStage θ₀,
      (∃ f' C', q' = ZFSet.pair f' C' ∧ f' ∈ funsIn M κ κ ∧ C' ∈ M ∧ IsClubInAt κ C' ∧
        ∀ ξ ∈ C', ξ ∈ apply S f' → restrict f' ξ ≠ apply g ξ) →
      ZFSet.pair q' (ZFSet.pair f₀ C₀) ∉ lOrder θ₀)
    (hBaseH : insert κ (insert S (insert g (insert f₀ (insert C₀ α)))) ⊆
      skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))))
    (hImg : mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } ''
      { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } =
      { z : ZFSet.{u} | z ∈ lStage β })
    (hπκ : mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } κ = α)
    (hπg : mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } g = restrict g α)
    (hπPair0 : mostowskiCollapse { z : ZFSet.{u} | z ∈ skolemHull (lStage lam) (lOrder lam)
        (insert κ (insert S (insert g (insert f₀ (insert C₀ α))))) } (ZFSet.pair f₀ C₀) =
      ZFSet.pair (restrict f₀ α) (C₀ ∩ α)) :
    let H := skolemHull (lStage lam) (lOrder lam)
      (insert κ (insert S (insert g (insert f₀ (insert C₀ α)))))
    let π := mostowskiCollapse { z : ZFSet.{u} | z ∈ H }
    ∀ q' ∈ lStage β,
      IsLOrderLt { z : ZFSet.{u} | z ∈ lStage β } q' (ZFSet.pair (restrict f₀ α) (C₀ ∩ α)) →
      ¬ (∃ h D, q' = ZFSet.pair h D ∧ ZFSet.IsFunc α α h ∧ IsClubInAt α D ∧
          ∀ ξ ∈ D, (∃ y ∈ lStage β, ZFSet.pair h y ∈ π S ∧ ξ ∈ y) →
            ∃ h' ∈ lStage β, ZFSet.pair ξ h' ∈ restrict g α ∧
              ¬ ((∀ p ∈ h, (∃ a ∈ ξ, ∃ u ∈ α, p = ZFSet.pair a u) → p ∈ h') ∧
                 (∀ p ∈ h', p ∈ h ∧ ∃ a ∈ ξ, ∃ u ∈ α, p = ZFSet.pair a u))) := by
  let H := skolemHull (lStage lam) (lOrder lam)
    (insert κ (insert S (insert g (insert f₀ (insert C₀ α)))))
  let π := mostowskiCollapse { z : ZFSet.{u} | z ∈ H }
  have hT := TransitiveModel.trans (M := M)
  have hWOlam : IsStrictWellOrder (lStage lam) (lOrder lam) := isStrictWellOrder_lOrder lam
  have hTL : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage lam } :=
    fun _ _ hx hy => isTransitive_lStage lam _ hx hy
  have hTβ : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage β } :=
    fun _ _ hx hy => isTransitive_lStage β _ hx hy
  have hHExt : IsExtensionalIn { z : ZFSet.{u} | z ∈ H } :=
    skolemHull_isExtensionalIn (isTransitive_lStage lam) hWOlam
  obtain ⟨φNS, hφNS⟩ := pureFormula_noSmallerCounterex.{u}.exists_formula
  have hκH : κ ∈ H := hBaseH (ZFSet.mem_insert _ _)
  have hSH : S ∈ H := hBaseH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hgH : g ∈ H := hBaseH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert _ _)))
  have hf₀H : f₀ ∈ H := hBaseH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
  have hC₀H : C₀ ∈ H := hBaseH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))))
  let ρ : ℕ → ZFSet.{u} := fun | 0 => κ | 1 => S | 2 => g | _ => ZFSet.pair f₀ C₀
  have hρH : ∀ i, ρ i ∈ H := fun i => by
    rcases i with _ | _ | _ | i <;>
      first | exact skolemHull_pair_mem hLamLim hf₀H hC₀H | assumption
  have hHoldLam : Realize { z : ZFSet.{u} | z ∈ lStage lam } φNS ρ := by
    refine (hφNS _ hTL ρ (fun i => skolemHull_subset_ambient (hρH i))).mpr ?_
    rintro q' hq'L hLt ⟨h, D, rfl, hhF, hDC, hMiss⟩
    have hLtOrd : ZFSet.pair (ZFSet.pair h D) (ZFSet.pair f₀ C₀) ∈ lOrder lam :=
      (isLOrderLt_lStage_iff hLamLim hLamOm).mp hLt
    obtain ⟨hq'θ₀, hLtθ₀⟩ :=
      (lOrder_end_extension hθ₀LtLam).2 _ hq'L _ hp₀Lθ₀ hLtOrd
    have hhL : h ∈ lStage lam :=
      isTransitive_lStage lam _ (isTransitive_lStage lam _ hq'L (ZFSet.mem_insert _ _))
        (ZFSet.mem_singleton.mpr rfl)
    have hDL : D ∈ lStage lam :=
      isTransitive_lStage lam _ (isTransitive_lStage lam _ hq'L
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    have hhFuns : h ∈ funsIn M κ κ := (mem_funsIn hκM hκM).mpr ⟨hT hStageM hhL, hhF⟩
    refine hp₀Min (ZFSet.pair h D) hq'θ₀ ⟨h, D, rfl, hhFuns, hT hStageM hDL, hDC,
      fun ξ hξD hξS hEq => ?_⟩ hLtθ₀
    have hpS : ZFSet.pair h (apply S h) ∈ S :=
      pair_apply_mem (isFunction_of_isFunc hSys.1) ((dom_eq_of_isFunc hSys.1).symm ▸ hhFuns)
    have hyL : apply S h ∈ lStage lam :=
      lStage_mono (le_of_lt hθ₀LtLam)
        (isTransitive_lStage θ₀ _ hPowκLθ₀ (ZFSet.pair_mem_prod.mp (hSys.1.1 hpS)).2)
    obtain ⟨h', _, hξh', hNeq⟩ := hMiss ξ hξD ⟨apply S h, hyL, hpS, hξS⟩
    have hh'Eq : h' = apply g ξ := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hξh').symm
    apply hNeq; rw [hh'Eq, ← hEq]
    refine ⟨fun p hp ⟨a, haξ, u, _, hpEq⟩ => mem_restrict.mpr ⟨hp, a, haξ, u, hpEq⟩,
      fun p hp => ?_⟩
    obtain ⟨hph, a, haξ, u, rfl⟩ := mem_restrict.mp hp
    exact ⟨hph, a, haξ, u, (ZFSet.pair_mem_prod.mp (hhF.1 hph)).2, rfl⟩
  have hHoldH : Realize { z : ZFSet.{u} | z ∈ H } φNS ρ :=
    (skolemHull_realize_iff hWOlam φNS ρ hρH).mpr hHoldLam
  have hHoldβ : Realize { z : ZFSet.{u} | z ∈ lStage β } φNS (π ∘ ρ) := by
    rw [← hImg]; exact (realize_mostowskiCollapse_image hHExt φNS ρ hρH).mpr hHoldH
  have hπρ : ∀ i, π (ρ i) ∈ lStage β := fun i => by
    have : π (ρ i) ∈ π '' { z : ZFSet.{u} | z ∈ H } := ⟨ρ i, hρH i, rfl⟩
    rwa [hImg] at this
  have hRes := (hφNS _ hTβ (π ∘ ρ) hπρ).mp hHoldβ
  have hπκ' : π κ = α := hπκ
  have hπg' : π g = restrict g α := hπg
  have hπP' : π (ZFSet.pair f₀ C₀) = ZFSet.pair (restrict f₀ α) (C₀ ∩ α) := hπPair0
  simpa only [Function.comp_apply, Set.mem_ofPred_eq, ρ, hπκ', hπg', hπP'] using hRes

/-- **Condensation step for `◇_stat(κ)` in `L`**: for every regular uncountable cardinal `κ ∈ M`
and every stationary system `S ∈ M` on `κ`, the `<_L`-minimal guessing sequence `g` guesses every
`f : κ → κ` on a stationary subset of `S(f)`. -/
theorem diamondStatInAt_of_satisfies_axL (hProp : SatisfiesAxLProp M)
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hReg : IsRegularUncountableIn M κ) :
    DiamondStatInAt M κ := by
  have hT := TransitiveModel.trans (M := M)
  have hκOrd : ZFSet.IsOrdinal κ := hReg.1.1.1
  have h0κ : (∅ : ZFSet.{u}) ∈ κ := hReg.1.2.1 ZFSet.omega_zero
  intro S hSM hSys
  obtain ⟨θ₀, g, hθ₀Lim, _, _, hLθ₀M, _, _, _, hFunsLθ₀, hPowκLθ₀, hPowProdLθ₀,
    hgM, hgFunc, hgSub, hgMin⟩ := diamondStat_guess_exists hProp hκM hReg hSM hSys
  have hWOθ₀ : IsStrictWellOrder (lStage θ₀) (lOrder θ₀) := isStrictWellOrder_lOrder θ₀
  refine ⟨g, hgM, hgFunc, fun α hα => ⟨fun p hp => ?_, (hgSub α hα).2⟩, fun f hfFuns => ?_⟩
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((hgSub α hα).1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hκOrd.isTransitive _ hα hb⟩
  by_contra hNotStat
  have hGuessSub : ZFSet.sep (fun α => α ∈ apply S f ∧ restrict f α = apply g α) κ ⊆ κ :=
    fun _ h => (ZFSet.mem_sep.mp h).1
  simp only [IsStationaryInAt, hGuessSub, true_and, not_forall, not_exists, not_and] at hNotStat
  obtain ⟨C, hCM, hCClub, hCDisj⟩ := hNotStat
  have hPairInθ₀ : ∀ {f' C' : ZFSet.{u}}, f' ∈ funsIn M κ κ → C' ∈ M → IsClubInAt κ C' →
      ZFSet.pair f' C' ∈ lStage θ₀ := fun {f' C'} hf' hC'M hC'C =>
    pair_mem_lStage_of_limit hθ₀Lim
      (isTransitive_lStage θ₀ _ hFunsLθ₀ hf')
      (isTransitive_lStage θ₀ _ hPowκLθ₀ ((mem_powersetIn hκM).mpr ⟨hC'M, hC'C.1⟩))
  let IsBad (q : ZFSet.{u}) : Prop :=
    ∃ f' C', q = ZFSet.pair f' C' ∧ f' ∈ funsIn M κ κ ∧ C' ∈ M ∧ IsClubInAt κ C' ∧
      ∀ α ∈ C', α ∈ apply S f' → restrict f' α ≠ apply g α
  have hBad0 : IsBad (ZFSet.pair f C) :=
    ⟨f, C, rfl, hfFuns, hCM, hCClub, fun α hαC hαS hEq =>
      hCDisj α (ZFSet.mem_sep.mpr ⟨hCClub.1 hαC, hαS, hEq⟩) hαC⟩
  let BadSub : Set { x // x ∈ lStage θ₀ } := { x | IsBad x.val }
  have hBadNe : BadSub.Nonempty := ⟨⟨ZFSet.pair f C, hPairInθ₀ hfFuns hCM hCClub⟩, hBad0⟩
  let q₀Sub := hWOθ₀.2.2.2.2.min BadSub hBadNe
  have hq₀Lθ₀ : q₀Sub.val ∈ lStage θ₀ := q₀Sub.property
  obtain ⟨f₀, C₀, hq₀Eq, hf₀Funs, hC₀M, hC₀Club, hBadProp⟩ := hWOθ₀.2.2.2.2.min_mem BadSub hBadNe
  have hp₀Lθ₀ : ZFSet.pair f₀ C₀ ∈ lStage θ₀ := hq₀Eq ▸ hq₀Lθ₀
  have hp₀Min : ∀ q' ∈ lStage θ₀, IsBad q' → ZFSet.pair q' (ZFSet.pair f₀ C₀) ∉ lOrder θ₀ :=
    fun q' hq'L hq'B => hq₀Eq ▸ hWOθ₀.2.2.2.2.not_lt_min BadSub (x := ⟨q', hq'L⟩) hq'B
  have hf₀F : ZFSet.IsFunc κ κ f₀ := ((mem_funsIn hκM hκM).mp hf₀Funs).2
  have hf₀M : f₀ ∈ M := ((mem_funsIn hκM hκM).mp hf₀Funs).1
  let pack := ZFSet.pair (ZFSet.pair (ZFSet.pair κ S) (ZFSet.pair g f₀))
    (ZFSet.pair C₀ (lStage θ₀))
  have hPackM : pack ∈ M := TransitiveModel.pair_mem
    (TransitiveModel.pair_mem (TransitiveModel.pair_mem hκM hSM)
      (TransitiveModel.pair_mem hgM hf₀M))
    (TransitiveModel.pair_mem hC₀M hLθ₀M)
  obtain ⟨lam, hLamLim, hLamOm, hLamM, hStageM, _, hPackL⟩ :=
    exists_limit_lStage_mem hProp hPackM
  have hPairMem : ∀ {a b : ZFSet.{u}}, ZFSet.pair a b ∈ lStage lam →
      a ∈ lStage lam ∧ b ∈ lStage lam := fun hp =>
    ⟨isTransitive_lStage lam _ (isTransitive_lStage lam _ hp (ZFSet.mem_insert _ _))
      (ZFSet.mem_singleton.mpr rfl),
     isTransitive_lStage lam _ (isTransitive_lStage lam _ hp
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩
  have hκL : κ ∈ lStage lam := (hPairMem (hPairMem (hPairMem hPackL).1).1).1
  have hSL : S ∈ lStage lam := (hPairMem (hPairMem (hPairMem hPackL).1).1).2
  have hgL : g ∈ lStage lam := (hPairMem (hPairMem (hPairMem hPackL).1).2).1
  have hf₀L : f₀ ∈ lStage lam := (hPairMem (hPairMem (hPairMem hPackL).1).2).2
  have hC₀L : C₀ ∈ lStage lam := (hPairMem (hPairMem hPackL).2).1
  have hLθ₀L : lStage θ₀ ∈ lStage lam := (hPairMem (hPairMem hPackL).2).2
  have hθ₀LtLam : θ₀ < lam := by
    have hRankLt : (lStage θ₀).rank < (lStage lam).rank := ZFSet.rank_lt_of_mem hLθ₀L
    rwa [rank_lStage, rank_lStage] at hRankLt
  let p : ZFSet.{u} := {κ, S, g, f₀, C₀}
  have hpM : p ∈ M := TransitiveModel.insert_mem hκM (TransitiveModel.insert_mem hSM
    (TransitiveModel.insert_mem hgM (TransitiveModel.insert_mem hf₀M
      (TransitiveModel.singleton_mem hC₀M))))
  have hpFin : IsFiniteIn M p := isFiniteIn_of_finite hpM
    ((Set.toFinite {κ, S, g, f₀, C₀}).subset fun z hz ↦ by simpa [p] using hz)
  have hpL : p ⊆ lStage lam := fun z hz ↦ by
    simp only [p, ZFSet.mem_insert_iff, ZFSet.mem_singleton] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨hEM, hEClub⟩ := isClubInAt_skolemHull hStageM
    ((condensation_class hT hProp).2.2.2.2.1 lam hLamM).2.2 (isStrictWellOrder_lOrder lam) hκM hReg
    (isTransitive_lStage lam _ hκL) hpM hpL ⟨_, hReg.2, isCountableIn_of_isFiniteIn hpM hpFin⟩
  obtain ⟨hCEM, hCEClub⟩ := isClubInAt_inter hκM hReg hC₀M hEM hC₀Club hEClub
  obtain ⟨α, hαS, hαCE⟩ := (hSys.2.1 f₀ hf₀Funs).2 _ hCEM hCEClub
  obtain ⟨hαC₀, hαE⟩ := ZFSet.mem_inter.mp hαCE
  obtain ⟨hακ, _, hWα, hHullInt⟩ := ZFSet.mem_sep.mp hαE
  let base := insert κ (insert S (insert g (insert f₀ (insert C₀ α))))
  have hpα : p ∪ α = base := by ext z; simp [p, base, or_assoc]
  rw [hpα] at hHullInt
  let H := skolemHull (lStage lam) (lOrder lam) base
  let π := mostowskiCollapse { z : ZFSet.{u} | z ∈ H }
  have hαM : α ∈ M := hT hκM hακ
  have hαOrd : ZFSet.IsOrdinal α := hκOrd.mem hακ
  have hWSub : ZFSet.omega.{u} ⊆ α := hαOrd.isTransitive _ hWα
  obtain ⟨μ, _, hμM, hμCard, hWμ, hαμ⟩ := exists_infinite_cardinal_mem hκM hκOrd hακ hWSub
  have hBaseM : base ∈ M := TransitiveModel.insert_mem hκM (TransitiveModel.insert_mem hSM
    (TransitiveModel.insert_mem hgM (TransitiveModel.insert_mem hf₀M
      (TransitiveModel.insert_mem hC₀M hαM))))
  have hBaseSub : base ⊆ lStage lam := fun z hz => by
    simp only [base, ZFSet.mem_insert_iff] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | hzα
    · exact hκL
    · exact hSL
    · exact hgL
    · exact hf₀L
    · exact hC₀L
    · exact isTransitive_lStage lam κ hκL (hκOrd.isTransitive _ hακ hzα)
  have hBaseμ : HasInjectionIn M base μ := hpα ▸ hasInjectionIn_union_of_card hμM hμCard hWμ hpM hαM
    (hasInjectionIn_trans hpM TransitiveModel.omega_mem hμM (isCountableIn_of_isFiniteIn hpM hpFin)
      (hasInjectionIn_of_subset TransitiveModel.omega_mem hWμ)) hαμ
  obtain ⟨_, hBaseH, _, β, hβLim, hβOm, hLβM, _, _, _, hπFunc, hπPair, hπMem, _, hπSurj⟩ :=
    condensation_skolemHull hProp hLamLim hLamOm hLamM hμM hμCard hWμ hBaseM hBaseSub
      ⟨κ, ZFSet.mem_insert _ _⟩ hBaseμ
  have hImg : π '' { z : ZFSet.{u} | z ∈ H } = { z : ZFSet.{u} | z ∈ lStage β } := by
    ext z; simp only [Set.mem_image, Set.mem_ofPred_eq]
    exact ⟨fun ⟨x, hxH, h⟩ => h ▸ (ZFSet.pair_mem_prod.mp (hπFunc.1 (hπPair x hxH))).2, hπSurj z⟩
  obtain ⟨_, hπκ, _, _, hπg, hπPair0, hf₀rFunc, hC₀rClub, hgValβ, hπSBack⟩ :=
    diamondStat_collapse_eval hLamLim hκM hκOrd h0κ hSys hgFunc hgSub hf₀F hC₀Club hακ hHullInt
      hBaseH hLβM hπMem hπSurj hImg
  have hNoSmallβ := diamondStat_transfer_noSmall hLamLim hLamOm hθ₀LtLam hκM hStageM hPowκLθ₀
    hSys hgFunc hp₀Lθ₀ hp₀Min hBaseH hImg hπκ hπg hπPair0
  have hqαLθ₀ : ZFSet.pair (restrict f₀ α) (C₀ ∩ α) ∈ lStage θ₀ := by
    have hf₀rM : restrict f₀ α ∈ M := restrict_mem hf₀M hαM
    have hC₀rM : C₀ ∩ α ∈ M := TransitiveModel.inter_mem hC₀M hαM
    have hf₀rSub : restrict f₀ α ⊆ ZFSet.prod κ κ := fun p hp => hf₀F.1 (mem_restrict.mp hp).1
    have hC₀rSub : C₀ ∩ α ⊆ κ := fun x hx => hC₀Club.1 (ZFSet.mem_inter.mp hx).1
    exact pair_mem_lStage_of_limit hθ₀Lim
      (isTransitive_lStage θ₀ _ hPowProdLθ₀
        ((mem_powersetIn (TransitiveModel.prod_mem hκM hκM)).mpr ⟨hf₀rM, hf₀rSub⟩))
      (isTransitive_lStage θ₀ _ hPowκLθ₀
        ((mem_powersetIn hκM).mpr ⟨hC₀rM, hC₀rSub⟩))
  have hqαLβ : ZFSet.pair (restrict f₀ α) (C₀ ∩ α) ∈ lStage β := by
    have hf₀H : f₀ ∈ H := hBaseH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
    have hC₀H : C₀ ∈ H := hBaseH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))))
    have hpH : ZFSet.pair f₀ C₀ ∈ H := skolemHull_pair_mem hLamLim hf₀H hC₀H
    have hmem : π (ZFSet.pair f₀ C₀) ∈ lStage β := by
      have : π (ZFSet.pair f₀ C₀) ∈ π '' { z : ZFSet.{u} | z ∈ H } := ⟨_, hpH, rfl⟩
      rwa [hImg] at this
    exact hπPair0 ▸ hmem
  have hqαCand : IsCandAt κ S α (restrict g α) (ZFSet.pair (restrict f₀ α) (C₀ ∩ α)) := by
    refine ⟨restrict f₀ α, C₀ ∩ α, rfl, hf₀rFunc, hC₀rClub, fun ξ hξC₀α hξSExt hEq => ?_⟩
    obtain ⟨hξC₀, hξα⟩ := ZFSet.mem_inter.mp hξC₀α
    obtain ⟨hExtFuns, hExtAg, _⟩ := zeroExt_props hκM hκOrd h0κ hακ (restrict_mem hf₀M hαM) hf₀rFunc
    have hAgree : ∀ δ ∈ ξ, apply f₀ δ = apply (zeroExt κ α (restrict f₀ α)) δ := fun δ hδξ => by
      have hδα : δ ∈ α := hαOrd.isTransitive _ hξα hδξ
      rw [hExtAg δ hδα]
      have hpf : ZFSet.pair δ (apply f₀ δ) ∈ restrict f₀ α := mem_restrict.mpr
        ⟨pair_apply_mem (isFunction_of_isFunc hf₀F)
          ((dom_eq_of_isFunc hf₀F).symm ▸ hκOrd.isTransitive _ hακ hδα),
          δ, hδα, apply f₀ δ, rfl⟩
      exact (apply_eq_of_mem (isFunction_of_isFunc hf₀rFunc) hpf).symm
    have hξSf₀ : ξ ∈ apply S f₀ :=
      (hSys.2.2 f₀ hf₀Funs _ hExtFuns ξ (hκOrd.isTransitive _ hακ hξα) hAgree).mpr hξSExt
    have hRestrEq : restrict (restrict f₀ α) ξ = restrict f₀ ξ := by
      ext p; simp only [mem_restrict]
      exact ⟨fun ⟨⟨hpf, _⟩, a, haξ, b, hp⟩ => ⟨hpf, a, haξ, b, hp⟩,
        fun ⟨hpf, a, haξ, b, hp⟩ => ⟨⟨hpf, a, hαOrd.isTransitive _ hξα haξ, b, hp⟩, a, haξ, b, hp⟩⟩
    have hgAppEq : apply (restrict g α) ξ = apply g ξ := by
      have hpg : ZFSet.pair ξ (apply g ξ) ∈ restrict g α := mem_restrict.mpr
        ⟨pair_apply_mem (isFunction_of_isFunc hgFunc)
          ((dom_eq_of_isFunc hgFunc).symm ▸ hκOrd.isTransitive _ hακ hξα),
          ξ, hξα, apply g ξ, rfl⟩
      exact apply_eq_of_mem (isFunction_restrict (isFunction_of_isFunc hgFunc)) hpg
    rw [hRestrEq, hgAppEq] at hEq
    exact hBadProp ξ hξC₀ hξSf₀ hEq
  have hqαMin : ∀ q' ∈ lStage θ₀,
      ZFSet.pair q' (ZFSet.pair (restrict f₀ α) (C₀ ∩ α)) ∈ lOrder θ₀ →
      ¬ IsCandAt κ S α (restrict g α) q' := by
    rintro q' hq'Lθ₀ hLtθ₀ ⟨h', D', rfl, hh'F, hD'C, hCand'⟩
    have ⟨hq'Lβ, hLtβ⟩ : ZFSet.pair h' D' ∈ lStage β ∧
        ZFSet.pair (ZFSet.pair h' D') (ZFSet.pair (restrict f₀ α) (C₀ ∩ α)) ∈ lOrder β := by
      rcases lt_trichotomy β θ₀ with hlt | rfl | hgt
      · exact (lOrder_end_extension hlt).2 _ hq'Lθ₀ _ hqαLβ hLtθ₀
      · exact ⟨hq'Lθ₀, hLtθ₀⟩
      · exact ⟨lStage_mono (le_of_lt hgt) hq'Lθ₀, (lOrder_end_extension hgt).1 _ hLtθ₀⟩
    have hLtPred : IsLOrderLt { z : ZFSet.{u} | z ∈ lStage β }
        (ZFSet.pair h' D') (ZFSet.pair (restrict f₀ α) (C₀ ∩ α)) :=
      (isLOrderLt_lStage_iff hβLim hβOm).mpr hLtβ
    refine hNoSmallβ _ hq'Lβ hLtPred ⟨h', D', rfl, hh'F, hD'C, fun ξ hξD' ⟨y, hyβ, hpπS, hξy⟩ => ?_⟩
    have hh'Lβ : h' ∈ lStage β :=
      isTransitive_lStage β _ (isTransitive_lStage β _ hq'Lβ (ZFSet.mem_insert _ _))
        (ZFSet.mem_singleton.mpr rfl)
    have hξα : ξ ∈ α := hD'C.1 hξD'
    have hNeq : restrict h' ξ ≠ apply (restrict g α) ξ :=
      hCand' ξ hξD' (hπSBack h' hh'Lβ hh'F y hyβ hpπS ξ hξα hξy)
    have hgAppEq : apply (restrict g α) ξ = apply g ξ := by
      have hpg : ZFSet.pair ξ (apply g ξ) ∈ restrict g α := mem_restrict.mpr
        ⟨pair_apply_mem (isFunction_of_isFunc hgFunc)
          ((dom_eq_of_isFunc hgFunc).symm ▸ hκOrd.isTransitive _ hακ hξα),
          ξ, hξα, apply g ξ, rfl⟩
      exact apply_eq_of_mem (isFunction_restrict (isFunction_of_isFunc hgFunc)) hpg
    refine ⟨apply g ξ, hgValβ ξ hξα, mem_restrict.mpr
      ⟨pair_apply_mem (isFunction_of_isFunc hgFunc)
        ((dom_eq_of_isFunc hgFunc).symm ▸ hκOrd.isTransitive _ hακ hξα),
        ξ, hξα, apply g ξ, rfl⟩, fun ⟨h1, h2⟩ => hNeq (hgAppEq.symm ▸ ?_)⟩
    ext p; rw [mem_restrict]
    constructor
    · rintro ⟨hph', a, haξ, u, rfl⟩
      exact h1 _ hph' ⟨a, haξ, u, (ZFSet.pair_mem_prod.mp (hh'F.1 hph')).2, rfl⟩
    · intro hpg
      obtain ⟨hph', a, haξ, u, _, rfl⟩ := h2 p hpg
      exact ⟨hph', a, haξ, u, rfl⟩
  have hGuessHit : apply g α = restrict f₀ α :=
    hgMin α hακ (restrict f₀ α) (C₀ ∩ α) hqαLθ₀ hqαCand hqαMin
  exact hBadProp α hαC₀ hαS hGuessHit.symm

end TopologyByExample.Forcing
