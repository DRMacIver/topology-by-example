/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AxiomConsistency
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Forcing.Internal.HTheta
import Mathlib.Tactic.Lemma

/-!
# Regular-Cardinal Function and Countable-Subset Bounds under `GCHIn`

Extracted from `HigherSouslinGCH` and `BucketDGCH` so `Forcing.Layer025` does not wait on
the higher Souslin tree or Bucket D forcing constructions.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- If `A` injects into `B` in `M`, then `funsIn M θ A` injects into `funsIn M θ B`. -/
theorem hasInjectionIn_funsIn_right {θ A B : ZFSet.{u}}
    (hθM : θ ∈ M) (hAM : A ∈ M) (hBM : B ∈ M) (hAB : HasInjectionIn M A B) :
    HasInjectionIn M (TransitiveModel.funsIn M θ A) (TransitiveModel.funsIn M θ B) := by
  have hFA_M : TransitiveModel.funsIn M θ A ∈ M := TransitiveModel.funsIn_mem hθM hAM
  have hFB_M : TransitiveModel.funsIn M θ B ∈ M := TransitiveModel.funsIn_mem hθM hBM
  obtain ⟨e, heM, heInj⟩ := hAB
  let Φ := ZFSet.sep (fun p => ∃ f ∈ TransitiveModel.funsIn M θ A,
      ∃ g ∈ TransitiveModel.funsIn M θ B, p = ZFSet.pair f g ∧
      ∀ x ∈ θ, ∀ y ∈ A, ZFSet.pair x y ∈ f → ∃ z ∈ B, ZFSet.pair y z ∈ e ∧ ZFSet.pair x z ∈ g)
    (ZFSet.prod (TransitiveModel.funsIn M θ A) (TransitiveModel.funsIn M θ B))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair f g ∧
        ∀ x ∈ ρ 3, ∀ y ∈ ρ 4, ZFSet.pair x y ∈ f →
          ∃ z ∈ ρ 5, ZFSet.pair y z ∈ ρ 6 ∧ ZFSet.pair x z ∈ g) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 3).imp
          (PureDelta0.bex 9 ((PureDelta0.pair_mem 1 0 11).and
            (PureDelta0.pair_mem 2 0 3))))))))
    have hD := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M θ A, TransitiveModel.funsIn M θ B, θ, A, B, e]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFA_M hFB_M)
  refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun f hf => ?_⟩, fun f₁ hf₁ f₂ hf₂ g hg h1 h2 => ?_⟩
  · obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hθM hAM).mp hf
    let g := ZFSet.sep (fun pr => ∃ x ∈ θ, ∃ y ∈ A, ∃ z ∈ B,
        pr = ZFSet.pair x z ∧ ZFSet.pair x y ∈ f ∧ ZFSet.pair y z ∈ e) (ZFSet.prod θ B)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ∃ z ∈ ρ 3,
            ρ 0 = ZFSet.pair x z ∧ ZFSet.pair x y ∈ ρ 4 ∧ ZFSet.pair y z ∈ ρ 5) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
          ((PureDelta0.isPair 2 0 3).and
            ((PureDelta0.pair_mem 2 1 7).and (PureDelta0.pair_mem 1 0 8)))))
      have hD := hRaw.toDefinable1 (M := M) [θ, A, B, f, e] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hθM hBM)
    have hgF : ZFSet.IsFunc θ B g := by
      refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
      obtain ⟨y, hxy, hyu⟩ := hfF.2 x hx
      have hyA : y ∈ A := (ZFSet.pair_mem_prod.mp (hfF.1 hxy)).2
      obtain ⟨z, hyz, hzu⟩ := heInj.1.2 y hyA
      have hzB : z ∈ B := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyz)).2
      refine ⟨z, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hzB⟩,
        x, hx, y, hyA, z, hzB, rfl, hxy, hyz⟩, fun z' hz' => ?_⟩
      obtain ⟨_, x', _, y', _, z'', _, hp, hx'y', hy'z''⟩ := ZFSet.mem_sep.mp hz'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hyEq : y' = y := hyu y' hx'y'
      exact hzu z' (hyEq ▸ hy'z'')
    have hgIn : g ∈ TransitiveModel.funsIn M θ B :=
      (TransitiveModel.mem_funsIn hθM hBM).mpr ⟨hgM, hgF⟩
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hgIn⟩,
      f, hf, g, hgIn, rfl, fun x hx y hy hxy => ?_⟩, fun g' hg' => ?_⟩
    · obtain ⟨z, hyz, _⟩ := heInj.1.2 y hy
      have hzB : z ∈ B := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyz)).2
      exact ⟨z, hzB, hyz, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hzB⟩, x, hx, y, hy, z, hzB, rfl, hxy, hyz⟩⟩
    · obtain ⟨_, _, _, _, _, hp, hcomp⟩ := ZFSet.mem_sep.mp hg'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨_, hg'F⟩ := (TransitiveModel.mem_funsIn hθM hBM).mp
        (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hg')).2
      ext p; constructor
      · intro hpg'
        obtain ⟨x, hx, z', hz', rfl⟩ := ZFSet.mem_prod.mp (hg'F.1 hpg')
        obtain ⟨y, hxy, _⟩ := hfF.2 x hx
        have hyA : y ∈ A := (ZFSet.pair_mem_prod.mp (hfF.1 hxy)).2
        obtain ⟨z, hzB, hyz, hxzg'⟩ := hcomp x hx y hyA hxy
        have hzEq : z' = z := (isFunction_of_isFunc hg'F).2 x z' z hpg' hxzg'
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hzEq ▸ hzB⟩,
          x, hx, y, hyA, z, hzB, hzEq ▸ rfl, hxy, hyz⟩
      · intro hpg
        obtain ⟨_, x, hx, y, hyA, z, _, rfl, hxy, hyz⟩ := ZFSet.mem_sep.mp hpg
        obtain ⟨z', _, hyz', hxz'⟩ := hcomp x hx y hyA hxy
        have hzEq : z = z' := (isFunction_of_isFunc heInj.1).2 y z z' hyz hyz'
        exact hzEq ▸ hxz'
  · obtain ⟨_, _, _, _, _, hp1, hc1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, _, _, hp2, hc2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨_, hf₁F⟩ := (TransitiveModel.mem_funsIn hθM hAM).mp hf₁
    obtain ⟨_, hf₂F⟩ := (TransitiveModel.mem_funsIn hθM hAM).mp hf₂
    obtain ⟨_, hgF⟩ := (TransitiveModel.mem_funsIn hθM hBM).mp hg
    ext p; constructor
    · intro hp1
      obtain ⟨x, hx, y₁, hy₁, rfl⟩ := ZFSet.mem_prod.mp (hf₁F.1 hp1)
      obtain ⟨y₂, hxy₂, _⟩ := hf₂F.2 x hx
      have hy₂ : y₂ ∈ A := (ZFSet.pair_mem_prod.mp (hf₂F.1 hxy₂)).2
      obtain ⟨z₁, hz₁, hy₁z₁, hxz₁⟩ := hc1 x hx y₁ hy₁ hp1
      obtain ⟨z₂, _, hy₂z₂, hxz₂⟩ := hc2 x hx y₂ hy₂ hxy₂
      have hzEq : z₁ = z₂ := (isFunction_of_isFunc hgF).2 x z₁ z₂ hxz₁ hxz₂
      have hyEq : y₁ = y₂ := heInj.2 y₁ hy₁ y₂ hy₂ z₁ hz₁ hy₁z₁ (hzEq ▸ hy₂z₂)
      exact hyEq ▸ hxy₂
    · intro hp2
      obtain ⟨x, hx, y₂, hy₂, rfl⟩ := ZFSet.mem_prod.mp (hf₂F.1 hp2)
      obtain ⟨y₁, hxy₁, _⟩ := hf₁F.2 x hx
      have hy₁ : y₁ ∈ A := (ZFSet.pair_mem_prod.mp (hf₁F.1 hxy₁)).2
      obtain ⟨z₁, hz₁, hy₁z₁, hxz₁⟩ := hc1 x hx y₁ hy₁ hxy₁
      obtain ⟨z₂, _, hy₂z₂, hxz₂⟩ := hc2 x hx y₂ hy₂ hp2
      have hzEq : z₁ = z₂ := (isFunction_of_isFunc hgF).2 x z₁ z₂ hxz₁ hxz₂
      have hyEq : y₁ = y₂ := heInj.2 y₁ hy₁ y₂ hy₂ z₁ hz₁ hy₁z₁ (hzEq ▸ hy₂z₂)
      exact hyEq ▸ hxy₁

/-- If `κ` is a regular uncountable cardinal in `M` and `GCHIn M` holds, then for every
`θ ∈ κ` and every `A ∈ M` injecting into `κ`, `funsIn M θ A` injects into `κ`. -/
theorem hasInjectionIn_funsIn_of_gch_regular (hGCH : GCHIn M)
    {κ θ A : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hθκ : θ ∈ κ) (hAM : A ∈ M) (hAκ : HasInjectionIn M A κ) :
    HasInjectionIn M (TransitiveModel.funsIn M θ A) κ := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hκOrd : ZFSet.IsOrdinal κ := hκReg.1.1
  have hWSubκ : ZFSet.omega.{u} ⊆ κ := hκOrd.isTransitive _ hWκ
  have hθM : θ ∈ M := hT hκM hθκ
  have hFA_M : TransitiveModel.funsIn M θ A ∈ M := TransitiveModel.funsIn_mem hθM hAM
  have hFκ_M : TransitiveModel.funsIn M θ κ ∈ M := TransitiveModel.funsIn_mem hθM hκM
  have hAtoκ := hasInjectionIn_funsIn_right hθM hAM hκM hAκ
  -- Step 2: `funsIn M θ κ = ⋃_{β ∈ κ} funsIn M θ β`, each of size `≤ κ` under GCH!
  let F := ZFSet.sep (fun p => ∃ β ∈ κ, p = ZFSet.pair β (TransitiveModel.funsIn M θ β))
    (ZFSet.prod κ (TransitiveModel.powersetIn M (TransitiveModel.funsIn M θ κ)))
  have hFM : F ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ β ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair β S ∧
          (∀ f ∈ S, ZFSet.IsFunc (ρ 3) β f) ∧
          (∀ f ∈ ρ 4, ZFSet.IsFunc (ρ 3) β f → f ∈ S)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.isFunc 6 2 0)).and
          (PureDelta0.ball 6 ((PureDelta0.isFunc 6 2 0).imp (PureDelta0.mem 0 1))))))
    have hD := hRaw.toDefinable1 (M := M)
      [κ, TransitiveModel.powersetIn M (TransitiveModel.funsIn M θ κ), θ,
        TransitiveModel.funsIn M θ κ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;>
        first | assumption | exact TransitiveModel.powersetIn_mem hFκ_M)
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun p _ => ?_)
      (TransitiveModel.prod_mem hκM (TransitiveModel.powersetIn_mem hFκ_M))
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    constructor
    · rintro ⟨β, hβκ, S, hSP, hpeq, h1, h2⟩
      refine ⟨β, hβκ, ?_⟩
      rw [hpeq]; congr 1; ext f
      rw [TransitiveModel.mem_funsIn hθM (hT hκM hβκ)]
      constructor
      · intro hfS
        exact ⟨hT (hT (TransitiveModel.powersetIn_mem hFκ_M) hSP) hfS, h1 f hfS⟩
      · rintro ⟨hfM, hfF⟩
        have hfIn : f ∈ TransitiveModel.funsIn M θ κ :=
          (TransitiveModel.mem_funsIn hθM hκM).mpr ⟨hfM,
            ⟨fun pr hpr => by
              obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hpr)
              exact ZFSet.pair_mem_prod.mpr ⟨hx, hκOrd.isTransitive _ hβκ hy⟩, hfF.2⟩⟩
        exact h2 f hfIn hfF
    · rintro ⟨β, hβκ, hpeq⟩
      have hSub : TransitiveModel.funsIn M θ β ⊆ TransitiveModel.funsIn M θ κ := fun f hf => by
        obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hθM (hT hκM hβκ)).mp hf
        exact (TransitiveModel.mem_funsIn hθM hκM).mpr ⟨hfM,
          ⟨fun pr hpr => by
            obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hpr)
            exact ZFSet.pair_mem_prod.mpr ⟨hx, hκOrd.isTransitive _ hβκ hy⟩, hfF.2⟩⟩
      have hInP : TransitiveModel.funsIn M θ β ∈
          TransitiveModel.powersetIn M (TransitiveModel.funsIn M θ κ) :=
        (TransitiveModel.mem_powersetIn hFκ_M).mpr
          ⟨TransitiveModel.funsIn_mem hθM (hT hκM hβκ), hSub⟩
      refine ⟨β, hβκ, TransitiveModel.funsIn M θ β, hInP, hpeq,
        fun f hf => ((TransitiveModel.mem_funsIn hθM (hT hκM hβκ)).mp hf).2,
        fun f hf hfF => (TransitiveModel.mem_funsIn hθM (hT hκM hβκ)).mpr
          ⟨((TransitiveModel.mem_funsIn hθM hκM).mp hf).1, hfF⟩⟩
  have hFFunc : ZFSet.IsFunc κ (TransitiveModel.powersetIn M (TransitiveModel.funsIn M θ κ)) F := by
    refine ⟨ZFSet.sep_subset, fun β hβ => ?_⟩
    have hSub : TransitiveModel.funsIn M θ β ⊆ TransitiveModel.funsIn M θ κ := fun f hf => by
      obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hθM (hT hκM hβ)).mp hf
      exact (TransitiveModel.mem_funsIn hθM hκM).mpr ⟨hfM,
        ⟨fun pr hpr => by
          obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hx, hκOrd.isTransitive _ hβ hy⟩, hfF.2⟩⟩
    have hInP : TransitiveModel.funsIn M θ β ∈
        TransitiveModel.powersetIn M (TransitiveModel.funsIn M θ κ) :=
      (TransitiveModel.mem_powersetIn hFκ_M).mpr ⟨TransitiveModel.funsIn_mem hθM (hT hκM hβ), hSub⟩
    refine ⟨TransitiveModel.funsIn M θ β,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hInP⟩, β, hβ, rfl⟩, fun S hS => ?_⟩
    obtain ⟨_, _, _, hp⟩ := ZFSet.mem_sep.mp hS
    obtain ⟨rfl, hSEq⟩ := ZFSet.pair_inj.mp hp
    exact hSEq
  have hFSub : TransitiveModel.funsIn M θ κ ⊆ ZFSet.sUnion (ran F) := fun f hf => by
    obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hθM hκM).mp hf
    obtain ⟨β, hβκ, hbd⟩ := hκReg.2.2 θ hθκ f hfM hfF
    have hfβ : f ∈ TransitiveModel.funsIn M θ β :=
      (TransitiveModel.mem_funsIn hθM (hT hκM hβκ)).mpr ⟨hfM,
        ⟨fun pr hpr => by
          obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hpr)
          have hyEq : y = apply f x := (apply_eq_of_mem (isFunction_of_isFunc hfF) hpr).symm
          exact ZFSet.pair_mem_prod.mpr ⟨hx, hyEq ▸ hbd x hx⟩, hfF.2⟩⟩
    have hpair : ZFSet.pair β (TransitiveModel.funsIn M θ β) ∈ F := by
      have hSub : TransitiveModel.funsIn M θ β ⊆ TransitiveModel.funsIn M θ κ := fun g hg => by
        obtain ⟨hgM, hgF⟩ := (TransitiveModel.mem_funsIn hθM (hT hκM hβκ)).mp hg
        exact (TransitiveModel.mem_funsIn hθM hκM).mpr ⟨hgM,
          ⟨fun pr hpr => by
            obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hgF.1 hpr)
            exact ZFSet.pair_mem_prod.mpr ⟨hx, hκOrd.isTransitive _ hβκ hy⟩, hgF.2⟩⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hβκ, (TransitiveModel.mem_powersetIn hFκ_M).mpr
          ⟨TransitiveModel.funsIn_mem hθM (hT hκM hβκ), hSub⟩⟩, β, hβκ, rfl⟩
    exact ZFSet.mem_sUnion.mpr ⟨TransitiveModel.funsIn M θ β, mem_ran.mpr ⟨β, hpair⟩, hfβ⟩
  have hEach : ∀ β ∈ κ, HasInjectionIn M (apply F β) κ := by
    intro β hβκ
    have hβM : β ∈ M := hT hκM hβκ
    have hApp : apply F β = TransitiveModel.funsIn M θ β := by
      have hSub : TransitiveModel.funsIn M θ β ⊆ TransitiveModel.funsIn M θ κ := fun g hg => by
        obtain ⟨hgM, hgF⟩ := (TransitiveModel.mem_funsIn hθM hβM).mp hg
        exact (TransitiveModel.mem_funsIn hθM hκM).mpr ⟨hgM,
          ⟨fun pr hpr => by
            obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hgF.1 hpr)
            exact ZFSet.pair_mem_prod.mpr ⟨hx, hκOrd.isTransitive _ hβκ hy⟩, hgF.2⟩⟩
      have hpair : ZFSet.pair β (TransitiveModel.funsIn M θ β) ∈ F :=
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hβκ, (TransitiveModel.mem_powersetIn hFκ_M).mpr
            ⟨TransitiveModel.funsIn_mem hθM hβM, hSub⟩⟩, β, hβκ, rfl⟩
      exact apply_eq_of_mem (isFunction_of_isFunc hFFunc) hpair
    rw [hApp]
    -- Let `γ = ω ∪ θ ∪ β ∈ κ` and `μ = cardIn M γ ∈ κ`.
    let γ := ZFSet.omega.{u} ∪ θ ∪ β
    have hγM : γ ∈ M := TransitiveModel.union_mem (TransitiveModel.union_mem hW hθM) hβM
    have hγκ : γ ∈ κ := union_mem_of_isOrdinal hκOrd (union_mem_of_isOrdinal hκOrd hWκ hθκ) hβκ
    let μ := cardIn M γ
    have hμM : μ ∈ M := cardIn_mem hγM
    have hμCard : IsCardinalIn M μ := isCardinalIn_cardIn hγM
    have hWSubγ : ZFSet.omega.{u} ⊆ γ := fun z hz =>
      ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz)))
    have hWμ : ZFSet.omega.{u} ⊆ μ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hμCard.1 with hlt | heq | hgt
      · exact hμCard.1.isTransitive _ hlt
      · exact heq ▸ fun _ h => h
      · exfalso
        have hWtoμ : HasInjectionIn M ZFSet.omega.{u} μ :=
          hasInjectionIn_trans hW hγM hμM (hasInjectionIn_of_subset hW hWSubγ)
            (hasInjectionIn_cardIn hγM)
        exact (isCardinalIn_alephNatIn (M := M) 0).2 μ hgt hWtoμ
    have hμκ : μ ∈ κ := (cardIn_mem_iff hγM hκM hκOrd).mpr ⟨γ, hγκ, hasInjectionIn_refl hγM⟩
    have hSuccSubκ : cardSuccIn M μ ⊆ κ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isCardinalIn_cardSuccIn hμM).1 hκOrd with
        hlt | heq | hgt
      · exact hκOrd.isTransitive _ hlt
      · exact heq ▸ fun _ h => h
      · exact (hκReg.1.2 μ hμκ (hasInjectionIn_of_mem_cardSuccIn hμM hgt)).elim
    have hθγ : θ ⊆ γ := fun z hz =>
      ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz)))
    have hβγ : β ⊆ γ := fun z hz => ZFSet.mem_union.mpr (Or.inr hz)
    have hProdInj : HasInjectionIn M (ZFSet.prod θ β) μ :=
      hasInjectionIn_trans (TransitiveModel.prod_mem hθM hβM)
        (TransitiveModel.prod_mem hμM hμM) hμM
        (hasInjectionIn_prod_map hθM hβM hμM hμM
          (hasInjectionIn_trans hθM hγM hμM
            (hasInjectionIn_of_subset hθM hθγ) (hasInjectionIn_cardIn hγM))
          (hasInjectionIn_trans hβM hγM hμM
            (hasInjectionIn_of_subset hβM hβγ) (hasInjectionIn_cardIn hγM)))
        (hasInjectionIn_card_prod_self hμM hμCard hWμ)
    have hFSubPow : TransitiveModel.funsIn M θ β ⊆
        TransitiveModel.powersetIn M (ZFSet.prod θ β) := fun f hf => by
      obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hθM hβM).mp hf
      exact (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hθM hβM)).mpr ⟨hfM, hfF.1⟩
    exact hasInjectionIn_trans (TransitiveModel.funsIn_mem hθM hβM)
      (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hθM hβM)) hκM
      (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem hθM hβM) hFSubPow)
      (hasInjectionIn_trans (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hθM hβM))
        (TransitiveModel.powersetIn_mem hμM) hκM
        (hasInjectionIn_powersetIn_of_hasInjectionIn
          (TransitiveModel.prod_mem hθM hβM) hμM hProdInj)
        (hasInjectionIn_trans (TransitiveModel.powersetIn_mem hμM) (cardSuccIn_mem hμM) hκM
          (hGCH μ hμM hμCard hWμ)
          (hasInjectionIn_of_subset (cardSuccIn_mem hμM) hSuccSubκ)))
  have hUnionInj : HasInjectionIn M (ZFSet.sUnion (ran F)) κ :=
    hasInjectionIn_sUnion_of_indexed_card hκM hκReg.1 hWSubκ hκM (hasInjectionIn_refl hκM)
      hFM (isFunction_of_isFunc hFFunc) (dom_eq_of_isFunc hFFunc) hEach
  exact hasInjectionIn_trans hFA_M hFκ_M hκM hAtoκ
    (hasInjectionIn_trans hFκ_M (TransitiveModel.sUnion_mem (ran_mem hFM)) hκM
      (hasInjectionIn_of_subset hFκ_M hFSub) hUnionInj)


/-- Under `GCHIn M`, for any regular uncountable cardinal `κ ∈ M` and `A ∈ M` with
`HasInjectionIn M A κ`, the set `cntSubsetsIn M A` of countable subsets of `A` injects into `κ`. -/
lemma hasInjectionIn_cntSubsetsIn_of_gch_regular (hGCH : GCHIn M) {κ A : ZFSet.{u}}
    (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    (hAM : A ∈ M) (hAInj : HasInjectionIn M A κ) :
    HasInjectionIn M (cntSubsetsIn M A) κ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  have hCM : cntSubsetsIn M A ∈ M := cntSubsetsIn_mem hAM
  have hFWAM : TransitiveModel.funsIn M ZFSet.omega A ∈ M := TransitiveModel.funsIn_mem hW hAM
  -- Split `cntSubsetsIn M A` into `{∅}` and nonempty countable subsets (`= ran f` for `f : ω → A`).
  let NE := ZFSet.sep (fun S => ∃ x ∈ S, x = x) (cntSubsetsIn M A)
  have hNEM : NE ∈ M := TransitiveModel.sep_mem_of_definable
    ((Delta0Pred.bex (TransitiveModel.trans (M := M)) 0
      (Delta0Pred.eq (TransitiveModel.nonempty (M := M)) 0 0)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero]) hCM
  have hSurjNE : HasSurjectionIn M (TransitiveModel.funsIn M ZFSet.omega A) NE := by
    let Φ := ZFSet.sep (fun pr => ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega A,
        ∃ S ∈ NE, pr = ZFSet.pair f S ∧ (∀ x ∈ S, x ∈ ran f) ∧ (∀ x ∈ ran f, x ∈ S))
      (ZFSet.prod (TransitiveModel.funsIn M ZFSet.omega A) NE)
    have hΦM : Φ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ f ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair f S ∧
            (∀ x ∈ S, x ∈ ran f) ∧ (∀ x ∈ ran f, x ∈ S)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 2)).and
            (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1)))))
      have hD1 := hRaw.toDefinable1 (M := M) [TransitiveModel.funsIn M ZFSet.omega A, NE]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hFWAM hNEM)
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun f hf => ?_⟩, fun S hS => ?_⟩
    · obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW hAM).mp hf
      have hRanM : ran f ∈ M := ran_mem hfM
      have hRanSub : ran f ⊆ A := fun x hx =>
        let ⟨_, hnx⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hfFunc.1 hnx)).2
      have hRanCnt : IsCountableIn M (ran f) :=
        isCountableIn_of_hasSurjectionIn hRanM hW
          ⟨f, hfM, ⟨fun z hz => by
            obtain ⟨n, hn, x, _, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩, hfFunc.2⟩,
           fun x hx => let ⟨n, hnx⟩ := mem_ran.mp hx
             ⟨n, (ZFSet.pair_mem_prod.mp (hfFunc.1 hnx)).1, hnx⟩⟩ isCountableIn_omega
      obtain ⟨x₀, hx₀, _⟩ := hfFunc.2 ∅ ZFSet.omega_zero
      have hRanNE : ran f ∈ NE := ZFSet.mem_sep.mpr
        ⟨(mem_cntSubsetsIn hAM).mpr ⟨hRanM, hRanSub, hRanCnt⟩, x₀, mem_ran.mpr ⟨∅, hx₀⟩, rfl⟩
      refine ⟨ran f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hRanNE⟩,
        f, hf, ran f, hRanNE, rfl, fun _ h => h, fun _ h => h⟩, fun S' hS' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact ZFSet.ext fun x => ⟨h1 x, h2 x⟩
    · obtain ⟨hSCnt, x₀, hx₀S, _⟩ := ZFSet.mem_sep.mp hS
      obtain ⟨hSM, hSSub, hSC⟩ := (mem_cntSubsetsIn hAM).mp hSCnt
      rcases (isCountableIn_iff_empty_or_surj hSM).mp hSC with rfl | ⟨f, hfM, hfFunc, hfSurj⟩
      · exact (ZFSet.notMem_empty x₀ hx₀S).elim
      · have hfSubA : f ⊆ ZFSet.prod ZFSet.omega A := fun z hz => by
          obtain ⟨n, hn, x, hxS, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hn, hSSub hxS⟩
        have hfIn : f ∈ TransitiveModel.funsIn M ZFSet.omega A :=
          (TransitiveModel.mem_funsIn hW hAM).mpr ⟨hfM, hfSubA, hfFunc.2⟩
        exact ⟨f, hfIn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfIn, hS⟩, f, hfIn, S, hS, rfl,
          fun x hx => let ⟨n, _, hnx⟩ := hfSurj x hx; mem_ran.mpr ⟨n, hnx⟩,
          fun x hx => let ⟨_, hnx⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hfFunc.1 hnx)).2⟩⟩
  have hFWAκ : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega A) κ :=
    hasInjectionIn_funsIn_of_gch_regular hGCH hκM hκReg hWκLt hWκLt hAM hAInj
  have hNEInj : HasInjectionIn M NE κ :=
    hasInjectionIn_trans hNEM hFWAM hκM (hasInjectionIn_of_hasSurjectionIn hNEM hFWAM hSurjNE) hFWAκ
  have hSingM : ({(∅ : ZFSet.{u})} : ZFSet.{u}) ∈ M :=
    TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
  have hSingInj : HasInjectionIn M ({(∅ : ZFSet.{u})} : ZFSet.{u}) κ := by
    have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ ZFSet.omega_zero
    let f : ZFSet.{u} := {ZFSet.pair ∅ ∅}
    have hfM : f ∈ M := TransitiveModel.singleton_mem
      (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M))
    refine ⟨f, hfM, ⟨fun z hz => by
      rw [ZFSet.mem_singleton.mp hz]
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, h0κ⟩,
      fun x hx => by
        rw [ZFSet.mem_singleton.mp hx]
        exact ⟨∅, ZFSet.mem_singleton.mpr rfl,
          fun y hy => (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩⟩,
      fun x₁ hx₁ x₂ hx₂ _ _ _ _ =>
        (ZFSet.mem_singleton.mp hx₁).trans (ZFSet.mem_singleton.mp hx₂).symm⟩
  have hSubUnion : cntSubsetsIn M A ⊆ NE ∪ {(∅ : ZFSet.{u})} := fun S hS => by
    by_cases h0 : S = ∅
    · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_singleton.mpr h0))
    · have hne : ∃ x, x ∈ S := by
        by_contra hAll; push Not at hAll
        exact h0 (ZFSet.ext fun x => ⟨fun hx => (hAll x hx).elim,
          fun hx => (ZFSet.notMem_empty x hx).elim⟩)
      obtain ⟨x, hx⟩ := hne
      exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr ⟨hS, x, hx, rfl⟩))
  exact hasInjectionIn_trans hCM (TransitiveModel.union_mem hNEM hSingM) hκM
    (hasInjectionIn_of_subset hCM hSubUnion)
    (hasInjectionIn_union_of_card hκM hκReg.1 hWκ hNEM hSingM hNEInj hSingInj)


/-- **General Forcing Powerset Bound:** for any CTM `M`, forcing poset `poset`, generic `G`,
and ground set `A ∈ M`, `𝒫^{M[G]}(A)` injects inside `M[G]` into `𝒫^M(poset.P × A)`. -/
theorem forcing_powersetIn_bound (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {A : ZFSet.{u}} (hAM : A ∈ M.carrier) :
    let MG := (M.extend poset hG).carrier
    HasInjectionIn MG (TransitiveModel.powersetIn MG A)
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A)) := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hPA : ZFSet.prod poset.P A ∈ M.carrier := TransitiveModel.prod_mem poset.P_mem hAM
  have hPowPA : TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A) ∈ M.carrier :=
    TransitiveModel.powersetIn_mem hPA
  have hPowPAM : TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A) ∈ MG := hSub hPowPA
  have hPowAM : TransitiveModel.powersetIn MG A ∈ MG := TransitiveModel.powersetIn_mem (hSub hAM)
  have hGSetM : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  -- Define surjection `Φ : 𝒫^M(P × A) ↠ 𝒫^{MG}(A)` by `Φ(S) = { a ∈ A | ∃ p ∈ G, (p, a) ∈ S }`.
  let Φ := ZFSet.sep (fun pr =>
      ∃ S ∈ TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A),
      ∃ X ∈ TransitiveModel.powersetIn MG A, pr = ZFSet.pair S X ∧
        (∀ a ∈ X, ∃ p ∈ genericSet poset G, ZFSet.pair p a ∈ S) ∧
        (∀ a ∈ A, (∃ p ∈ genericSet poset G, ZFSet.pair p a ∈ S) → a ∈ X))
    (ZFSet.prod (TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A))
      (TransitiveModel.powersetIn MG A))
  have hΦM : Φ ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ S ∈ ρ 1, ∃ X ∈ ρ 2, ρ 0 = ZFSet.pair S X ∧
          (∀ a ∈ X, ∃ p ∈ ρ 3, ZFSet.pair p a ∈ S) ∧
          (∀ a ∈ ρ 4, (∃ p ∈ ρ 3, ZFSet.pair p a ∈ S) → a ∈ X)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.pair_mem 0 1 3))).and
         (PureDelta0.ball 6 ((PureDelta0.bex 6 (PureDelta0.pair_mem 0 1 3)).imp
           (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A),
       TransitiveModel.powersetIn MG A, genericSet poset G, A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hPowPAM
        · exact hPowAM
        · exact hGSetM
        · exact hSub hAM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hPowPAM hPowAM)
  have hSurj : HasSurjectionIn MG
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A))
      (TransitiveModel.powersetIn MG A) := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun S hS => ?_⟩, fun X hX => ?_⟩
    · have hSM : S ∈ MG := TransitiveModel.trans hPowPAM hS
      let Y := ZFSet.sep (fun a => ∃ p ∈ genericSet poset G, ZFSet.pair p a ∈ S) A
      have hYM : Y ∈ MG := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair p (ρ 0) ∈ ρ 2) :=
          PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
        have hD1 := hRaw.toDefinable1 (M := MG) [genericSet poset G, S] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (hSub hAM)
      have hYIn : Y ∈ TransitiveModel.powersetIn MG A :=
        (TransitiveModel.mem_powersetIn (hSub hAM)).mpr ⟨hYM, ZFSet.sep_subset⟩
      refine ⟨Y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hS, hYIn⟩, S, hS, Y, hYIn, rfl,
        fun a ha => (ZFSet.mem_sep.mp ha).2, fun a ha h => ZFSet.mem_sep.mpr ⟨ha, h⟩⟩,
        fun Y' hY' => ?_⟩
      obtain ⟨_, _, _, _, hY'In, hp, h1, h2⟩ := ZFSet.mem_sep.mp hY'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hY'Sub := ((TransitiveModel.mem_powersetIn (hSub hAM)).mp hY'In).2
      ext a; rw [ZFSet.mem_sep]
      exact ⟨fun ha => ⟨hY'Sub ha, h1 a ha⟩, fun ⟨haA, hex⟩ => h2 a haA hex⟩
    · obtain ⟨hXMG, hXSub⟩ := (TransitiveModel.mem_powersetIn (hSub hAM)).mp hX
      obtain ⟨τ, hτM, hτName, hXeq⟩ := hXMG
      -- Form `S = { (p, a) ∈ P × A | ForcesMem poset p (check poset.one a) τ } ∈ M`.
      let S := ZFSet.sep (fun pr =>
          ∃ p ∈ poset.P, ∃ a ∈ A, pr = ZFSet.pair p a ∧ ForcesMem poset p (check poset.one a) τ)
        (ZFSet.prod poset.P A)
      have hSM : S ∈ M.carrier := by
        have hTrans := TransitiveModel.trans (M := M.carrier)
        have hNe := TransitiveModel.nonempty (M := M.carrier)
        have hChkDef : Definable2 M.carrier (fun a c => c = check poset.one a) :=
          definable2_check poset.one_mem
        have hFMDef : Definable3 M.carrier (fun p σ τ => ForcesMem poset p σ τ) :=
          definable3_forcesMem poset
        have hInner : DefinablePred M.carrier (fun ρ =>
            ρ 2 = ZFSet.pair (ρ 1) (ρ 0) ∧
            ∃ c ∈ M.carrier, c = check poset.one (ρ 0) ∧ ForcesMem poset (ρ 1) c τ) :=
          (Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (DefinablePred.ex
              ((hChkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                ((hFMDef.reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | n => n)).spec hτM)))
        have hD1 : Definable1 M.carrier (fun pr =>
            ∃ p ∈ poset.P, ∃ a ∈ A, pr = ZFSet.pair p a ∧
              ∃ c ∈ M.carrier, c = check poset.one a ∧ ForcesMem poset p c τ) :=
          DefinablePred.bex_const hTrans poset.P_mem
            (DefinablePred.bex_const hTrans hAM hInner)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          refine exists_congr fun p => and_congr_right fun _ =>
            exists_congr fun a => and_congr_right fun ha => and_congr_right fun _ => ?_
          exact ⟨fun ⟨c, _, hce, hF⟩ => hce ▸ hF, fun hF =>
            ⟨check poset.one a, check_mem poset.one_mem (hTrans hAM ha), rfl, hF⟩⟩) hPA
      have hSIn : S ∈ TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A) :=
        (TransitiveModel.mem_powersetIn hPA).mpr ⟨hSM, ZFSet.sep_subset⟩
      have hMemS : ∀ p a, ZFSet.pair p a ∈ S ↔
          p ∈ poset.P ∧ a ∈ A ∧ ForcesMem poset p (check poset.one a) τ := by
        intro p a; simp only [S, ZFSet.mem_sep, ZFSet.pair_mem_prod]
        constructor
        · rintro ⟨⟨hp, ha⟩, _, _, _, _, heq, hF⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq; exact ⟨hp, ha, hF⟩
        · rintro ⟨hp, ha, hF⟩; exact ⟨⟨hp, ha⟩, p, hp, a, ha, rfl, hF⟩
      refine ⟨S, hSIn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hSIn, hX⟩,
        S, hSIn, X, hX, rfl, fun a haX => ?_, fun a haA ⟨p, hpG, hpaS⟩ => ?_⟩⟩
      · have haA : a ∈ A := hXSub haX
        have haM : a ∈ M.carrier := TransitiveModel.trans hAM haA
        have hValMem : val G (check poset.one a) ∈ val G τ := by
          rw [val_check hG.one_mem, hXeq]; exact haX
        obtain ⟨p, hpG, hpF⟩ := (truth_mem hG (check_mem poset.one_mem haM) hτM
          (isName_check poset.one_mem_P a) hτName).mp hValMem
        exact ⟨p, (mem_genericSet hG.subset).mpr hpG, (hMemS p a).mpr ⟨hG.subset hpG, haA, hpF⟩⟩
      · have hpG' : p ∈ G := (mem_genericSet hG.subset).mp hpG
        have haM : a ∈ M.carrier := TransitiveModel.trans hAM haA
        have hpF := ((hMemS p a).mp hpaS).2.2
        have hValMem := (truth_mem hG (check_mem poset.one_mem haM) hτM
          (isName_check poset.one_mem_P a) hτName).mpr ⟨p, hpG', hpF⟩
        rw [val_check hG.one_mem, hXeq] at hValMem
        exact hValMem
  exact hasInjectionIn_of_hasSurjectionIn hPowAM hPowPAM hSurj

/-- Helper: `ForcesMem poset q (check poset.one (ZFSet.pair x y)) τ` is definable in `M`. -/
theorem definable3_forcesCheckPairMem (poset : ForcingPoset M) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    Definable3 M (fun q x y => ForcesMem poset q (check poset.one (ZFSet.pair x y)) τ) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hCk := definable2_check (M := M) poset.one_mem
  have hFM := definable3_forcesMem poset
  have hFMτ : Definable2 M (fun q c => ForcesMem poset q c τ) :=
    ((hFM.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : DefinablePred M (fun ρ =>
      ∃ pr ∈ M, pr = ZFSet.pair (ρ 1) (ρ 2) ∧
      ∃ c ∈ M, c = check poset.one pr ∧ ForcesMem poset (ρ 0) c τ) :=
    (DefinablePred.ex ((Delta0Pred.isPair hT hNe 2 3 0).toDefinable.and
      (DefinablePred.ex ((hCk.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (hFMτ.reindex (fun | 0 => 2 | 1 => 0 | n => n)))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ =>
    ⟨fun ⟨_, _, h1, _, _, h2, hF⟩ => by dsimp only at h1 h2 hF ⊢; rw [← h1, ← h2]; exact hF,
     fun hF => by
       have hprM := TransitiveModel.pair_mem (hρ 1) (hρ 2)
       exact ⟨_, hprM, rfl, _, check_mem poset.one_mem hprM, rfl, hF⟩⟩


end TopologyByExample.Forcing
