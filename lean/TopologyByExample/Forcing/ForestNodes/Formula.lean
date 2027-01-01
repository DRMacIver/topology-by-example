/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestNodes.Types
public import TopologyByExample.Forcing.PnRows.SouslinOrder

/-!
# Formulas for the numbered order

A fixed list of finite relations allows us to describe the colours of an ordinal before we know
the forest. The relation between the numbered order and the forest is bounded in these data.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PnRows

open Runs CoherentTree

private theorem delta0_safe (t r i x n : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∀ y, Tr (ρ r) (ρ i) y (ρ n) →
      ZFSet.pair (ρ x) y ∉ ρ t := by
  refine (PureDelta0.ball_ran r (.ball_pair 0 ((PureDelta0.pair_mem (i + 3) 2 (r + 3)).imp
    ((PureDelta0.eq 0 (n + 3)).imp (PureDelta0.pair_mem (x + 3) 1 (t + 3)).not)))).of_iff ?_
  intro ρ
  simp only [envCons_zero, envCons_succ]
  constructor
  · exact fun h y hy ↦ h _ (mem_ran.mpr ⟨_, hy⟩) y _ rfl hy rfl
  · rintro h _ _ y _ rfl hy rfl
    exact h y hy

theorem delta0_fits (w t r i : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Fits (ρ w) (ρ t) (ρ r) (ρ i) := by
  refine (PureDelta0.ball_ran r (.ball_pair 0 ((PureDelta0.pair_mem (i + 3) 2 (r + 3)).imp
    ((PureDelta0.mem 1 (w + 3)).and (delta0_safe (t + 3) (r + 3) (i + 3) 1 0))))).of_iff ?_
  intro ρ
  simp only [envCons_zero, envCons_succ]
  constructor
  · exact fun h x n hx ↦ h _ (mem_ran.mpr ⟨_, hx⟩) x n rfl hx
  · rintro h _ _ x n rfl hx
    exact h x n hx

theorem delta0_specialLe (w t r i j : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ SpecialLe (ρ w) (ρ t) (ρ r) (ρ i) (ρ j) := by
  have he : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∀ a, ZFSet.pair (ρ j) a ∉ ρ r := by
    refine (PureDelta0.ball_ran r (PureDelta0.pair_mem (j + 1) 0 (r + 1)).not).of_iff ?_
    exact fun _ ↦ ⟨fun h a ha ↦ h a (mem_ran.mpr ⟨_, ha⟩) ha, fun h a _ ↦ h a⟩
  have hs : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ a, ZFSet.pair (ρ j) a ∈ ρ r → ZFSet.pair (ρ i) a ∈ ρ r := by
    refine (PureDelta0.ball_ran r ((PureDelta0.pair_mem (j + 1) 0 (r + 1)).imp
      (.pair_mem (i + 1) 0 (r + 1)))).of_iff ?_
    exact fun _ ↦ ⟨fun h a ha ↦ h a (mem_ran.mpr ⟨_, ha⟩) ha, fun h a _ ↦ h a⟩
  exact (delta0_fits w t r j).imp (he.or ((delta0_fits w t r i).and hs))

/-- The order on the ordinal is the order of finite partial colourings with the given listing. -/
def Numbered (W T ρ R : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ W, ∀ η ∈ W, ZFSet.pair ξ η ∈ R ↔ SpecialLe W T ρ ξ η

theorem delta0_numbered (w t r s : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Numbered (ρ w) (ρ t) (ρ r) (ρ s) :=
  .ball w (.ball (w + 1) ((PureDelta0.pair_mem 1 0 (s + 2)).iff
    (delta0_specialLe (w + 2) (t + 2) (r + 2) 1 0)))

theorem delta0_earlyPredecessors (w t : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ EarlyPredecessors (ρ w) (ρ t) :=
  .ball w (.bex (w + 1) (.ball (w + 2)
    ((PureDelta0.bex 2 (.pair_mem 0 1 (t + 4))).imp (.bex 1 (.ball 3
      ((PureDelta0.pair_mem 0 2 (t + 5)).iff (.pair_mem 0 1 (t + 5))))))))

/-- The companion property used for selecting a name for the forest. -/
def Companion (V : Set ZFSet.{u}) (σ : ℕ → ZFSet.{u}) : Prop :=
  ∃ ρ w, σ 3 = ZFSet.pair ρ w ∧ (w = ZFSet.omega → IndexTree V (σ 2) (σ 0)) ∧
    EarlyPredecessors (σ 2) (σ 0) ∧ Numbered (σ 2) (σ 0) ρ (σ 1)

theorem pure_companion : PureFormula.{u} Companion :=
  .bex_pair 3 ((IndexTree.pureFormula 4 2 0).and
    ((delta0_earlyPredecessors 4 2).and (delta0_numbered 4 2 1 3)).toPureFormula)

end TopologyByExample.Forcing.PnRows
