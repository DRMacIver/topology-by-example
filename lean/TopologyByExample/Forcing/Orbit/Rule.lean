/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Factors
public import TopologyByExample.Forcing.IndependentSplitting.GenericBook

/-!
# A single formula specifying all the iterands

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel TreePoset CaptureFormula

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X R D π N z j e C A α g h F H S k L : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

open IndependentSplitting

/-- All parameters are fixed before the iteration begins. -/
@[expose] def pack (R A C F D z j k L e : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair (ZFSet.pair R A) (ZFSet.pair C F))
    (ZFSet.pair (ZFSet.pair (ZFSet.pair D z) (ZFSet.pair j k)) (ZFSet.pair L e))

/-- Stage zero uses the given tree. All later stages use the products. -/
@[expose] def Rule (V : Set ZFSet.{u}) [TransitiveModel V]
    (S H α R A C F D z j k L e : ZFSet.{u}) : Prop :=
  (α = ∅ ∧ S = R) ∨ (α ≠ ∅ ∧
    S = OrbitProduct.order (aleph1In V) (finSubsetsIn V (aleph1In V)) e
      (factors V (fsDomain V α) A (apply C α) (apply F α) D z j (apply k α) L H))

private theorem uniform_rule : Uniform.{u} fun V _ ρ ↦
    Rule V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 11) (ρ 12) := by
  unfold Rule
  uform_auto [OrbitProduct.term_order, term_factors, term_fsDomain]

private def AtStage (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ α ∈ V, ∃ R ∈ V, ∃ A ∈ V, ∃ C ∈ V, ∃ F ∈ V, ∃ D ∈ V, ∃ z ∈ V, ∃ j ∈ V, ∃ k ∈ V,
    ∃ L ∈ V, ∃ e ∈ V, ρ 3 = ZFSet.pair α (pack R A C F D z j k L e) ∧
      Rule V (ρ 0) (ρ 1) α R A C F D z j k L e

private theorem uniform_stage : Uniform.{u} fun V _ ρ ↦ AtStage V ρ := by
  unfold AtStage pack
  uform_auto [uniform_rule]

theorem pack_mem (hr : R ∈ V) (ha : A ∈ V) (hc : C ∈ V) (hf : F ∈ V) (hd : D ∈ V)
    (hz : z ∈ V) (hj : j ∈ V) (hk : k ∈ V) (hl : L ∈ V) (he : e ∈ V) :
    pack R A C F D z j k L e ∈ V :=
  pair_mem (pair_mem (pair_mem hr ha) (pair_mem hc hf))
    (pair_mem (pair_mem (pair_mem hd hz) (pair_mem hj hk)) (pair_mem hl he))

/-- The same formula works for every model, stage and generic filter. -/
theorem exists_rule :
    ∃ Ψ, PureFormula.{u} Ψ ∧ ∀ (V : Set ZFSet.{u}) [TransitiveModel V]
      (S H α R A C F D z j k L e : ZFSet.{u}), S ∈ V → H ∈ V → α ∈ V → R ∈ V → A ∈ V →
      C ∈ V → F ∈ V → D ∈ V → z ∈ V → j ∈ V → k ∈ V → L ∈ V → e ∈ V →
      (Ψ V (stageEnv S H (aleph1In V) (ZFSet.pair α (pack R A C F D z j k L e))) ↔
        Rule V S H α R A C F D z j k L e) := by
  obtain ⟨φ, hφ⟩ := uniform_stage.{u}
  refine ⟨fun V ρ ↦ Realize V φ ρ, ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩, ?_⟩
  intro V _ S H α R A C F D z j k L e hs hh hα hr ha hc hf hd hz hj hk hl he
  have hρ : ∀ i, stageEnv S H (aleph1In V) (ZFSet.pair α (pack R A C F D z j k L e)) i ∈ V
    | 0 => hs
    | 1 => hh
    | 2 => aleph1In_mem
    | _ + 3 => pair_mem hα (pack_mem hr ha hc hf hd hz hj hk hl he)
  refine (hφ V _ hρ).trans ?_
  constructor
  · rintro ⟨α', -, R', -, A', -, C', -, F', -, D', -, z', -, j', -, k', -, L', -, e', -, eq, h⟩
    change ZFSet.pair α (pack R A C F D z j k L e) =
      ZFSet.pair α' (pack R' A' C' F' D' z' j' k' L' e') at eq
    simp only [pack, ZFSet.pair_inj] at eq
    obtain ⟨rfl, ⟨⟨rfl, rfl⟩, rfl, rfl⟩, ⟨⟨rfl, rfl⟩, rfl, rfl⟩, rfl, rfl⟩ := eq
    exact h
  exact fun h ↦ ⟨α, hα, R, hr, A, ha, C, hc, F, hf, D, hd, z, hz, j, hj, k, hk, L, hl, e, he,
    rfl, h⟩

end TopologyByExample.Forcing.Orbit
