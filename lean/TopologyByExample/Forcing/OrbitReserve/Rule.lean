/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReserve.Decision

/-!
# A uniform formula for the iteration with reserved orders

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitReserve

open TransitiveModel OrbitProduct

open TreePoset IndependentSplitting

/-- A description of any stage, including the extra test on the free product. -/
@[expose] def Rule (V : Set ZFSet.{u}) [TransitiveModel V]
    (S H α R A C F D z j k L e t X w d : ZFSet.{u}) : Prop :=
  ∃ r ∈ V, Orbit.Rule V r H α R A C F D z j k L e ∧
    Decision V (aleph1In V) t X w d α (apply k α) r S

theorem uniform_rule : Uniform.{u} fun V _ ρ ↦
    Rule V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 11) (ρ 12)
      (ρ 13) (ρ 14) (ρ 15) (ρ 16) := by
  unfold Rule
  uform_auto [Orbit.uniform_rule, uniform_decision]

/-- Parameters for a single stage formula. -/
@[expose] def pack (R A C F D z j k L e t X w d : ZFSet.{u}) :=
  ZFSet.pair (Orbit.pack R A C F D z j k L e)
    (ZFSet.pair (ZFSet.pair t X) (ZFSet.pair w d))

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R A C F D z j k L e t X w d : ZFSet.{u}}

theorem pack_mem (hr : R ∈ V) (ha : A ∈ V) (hc : C ∈ V) (hf : F ∈ V) (hd : D ∈ V)
    (hz : z ∈ V) (hj : j ∈ V) (hk : k ∈ V) (hl : L ∈ V) (he : e ∈ V)
    (ht : t ∈ V) (hx : X ∈ V) (hw : w ∈ V) (hi : d ∈ V) :
    pack R A C F D z j k L e t X w d ∈ V :=
  pair_mem (Orbit.pack_mem hr ha hc hf hd hz hj hk hl he)
    (pair_mem (pair_mem ht hx) (pair_mem hw hi))

private def AtStage (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ α ∈ V, ∃ R ∈ V, ∃ A ∈ V, ∃ C ∈ V, ∃ F ∈ V, ∃ D ∈ V, ∃ z ∈ V, ∃ j ∈ V, ∃ k ∈ V,
    ∃ L ∈ V, ∃ e ∈ V, ∃ t ∈ V, ∃ X ∈ V, ∃ w ∈ V, ∃ d ∈ V,
      ρ 3 = ZFSet.pair α (pack R A C F D z j k L e t X w d) ∧
        Rule V (ρ 0) (ρ 1) α R A C F D z j k L e t X w d

private theorem uniform_stage : Uniform.{u} fun V _ ρ ↦ AtStage V ρ := by
  unfold AtStage pack Orbit.pack
  uform_auto [uniform_rule]

theorem exists_rule :
    ∃ Ψ, PureFormula.{u} Ψ ∧ ∀ (V : Set ZFSet.{u}) [TransitiveModel V]
      (S H α R A C F D z j k L e t X w d : ZFSet.{u}), S ∈ V → H ∈ V → α ∈ V → R ∈ V →
      A ∈ V → C ∈ V → F ∈ V → D ∈ V → z ∈ V → j ∈ V → k ∈ V → L ∈ V → e ∈ V →
      t ∈ V → X ∈ V → w ∈ V → d ∈ V →
      (Ψ V (stageEnv S H (aleph1In V) (ZFSet.pair α (pack R A C F D z j k L e t X w d))) ↔
        Rule V S H α R A C F D z j k L e t X w d) := by
  obtain ⟨φ, hφ⟩ := uniform_stage.{u}
  refine ⟨fun V ρ ↦ Realize V φ ρ, ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩, ?_⟩
  intro V _ S H α R A C F D z j k L e t X w d hs hh hα hr ha hc hf hd hz hj hk hl he ht hx hw hi
  have hm := pack_mem hr ha hc hf hd hz hj hk hl he ht hx hw hi
  have hρ : ∀ i, stageEnv S H (aleph1In V) (ZFSet.pair α (pack R A C F D z j k L e t X w d)) i ∈ V
    | 0 => hs
    | 1 => hh
    | 2 => aleph1In_mem
    | _ + 3 => pair_mem hα hm
  refine (hφ V _ hρ).trans ?_
  constructor
  · rintro ⟨α', -, R', -, A', -, C', -, F', -, D', -, z', -, j', -, k', -, L', -, e', -,
      t', -, X', -, w', -, d', -, eq, h⟩
    change ZFSet.pair α (pack R A C F D z j k L e t X w d) =
      ZFSet.pair α' (pack R' A' C' F' D' z' j' k' L' e' t' X' w' d') at eq
    simp only [pack, Orbit.pack, ZFSet.pair_inj] at eq
    obtain ⟨rfl, ⟨⟨⟨rfl, rfl⟩, rfl, rfl⟩, ⟨⟨rfl, rfl⟩, rfl, rfl⟩, rfl, rfl⟩,
      ⟨rfl, rfl⟩, rfl, rfl⟩ := eq
    exact h
  exact fun h ↦ ⟨α, hα, R, hr, A, ha, C, hc, F, hf, D, hd, z, hz, j, hj, k, hk, L, hl, e, he,
    t, ht, X, hx, w, hw, d, hi, rfl, h⟩

end TopologyByExample.Forcing.OrbitReserve
