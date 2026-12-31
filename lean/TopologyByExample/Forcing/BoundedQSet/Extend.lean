/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.RowCoding
public import TopologyByExample.Forcing.Model.Elements

/-!
# Extending coding conditions

The coding conditions are partial functions with a requirement on each row of the almost disjoint
family. This gives the extensions which are needed for the fusion.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing

/-- The data for the coding: a tower, an almost disjoint family and a set to be coded. -/
structure Setting (V : Set ZFSet.{u}) [TransitiveModel V] (B A e Y : ZFSet.{u})
    (d : GapDemand := .rapid) : Prop where
  memB : B ∈ V
  memA : A ∈ V
  meme : e ∈ V
  memY : Y ∈ V
  code : IsCode e
  tower : IsTower V (aleph1In V) B A d

/-- The coding conditions. -/
abbrev Cnd (V : Set ZFSet.{u}) [TransitiveModel V] (B A e Y : ZFSet.{u})
    (d : GapDemand := .rapid) : ZFSet.{u} :=
  codeP V (aleph1In V) B A e Y d

/-- Everything defined on the set `F` and extending `p` belongs to `D`. -/
def Decided (C e D F p : ZFSet.{u}) : Prop :=
  ∀ r ∈ C, r ⊆ p → (∀ k ∈ F, ¬Free e r k) → r ∈ D

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y p : ZFSet.{u}}

namespace Setting

variable {mode : GapDemand} (S : Setting V B A e Y mode)

local notation "𝒞" => Cnd V B A e Y mode

include S

/-- The set of conditions belongs to the model. -/
theorem memC : 𝒞 ∈ V := codeP_mem aleph1In_mem S.memB S.memA S.meme S.memY mode

/-- The conditions are the coding sets. -/
theorem mem_iff : p ∈ 𝒞 ↔ p ∈ V ∧ IsCoding (aleph1In V) B A e (· ∈ Y) p := by
  refine mem_codeP.trans (and_congr_right fun _ ↦ ⟨?_, fun h ↦ .inr ⟨⟨S.code, S.tower⟩, h⟩⟩)
  rintro (rfl | h)
  · have hf {k b} : ¬Has e rndBinSeqs.{u} k b := fun ⟨_, hs, _, h⟩ ↦ h hs
    have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega := ZFSet.omega_zero
    exact ⟨fun _ h ↦ h, fun s hs h ↦ (h hs).elim, fun _ _ h ↦ hf h.1,
      ⟨∅, omega_subset_alephNatIn 1 h0, ∅, h0, fun _ _ _ _ _ _ ↦ hf⟩,
      fun _ _ ↦ ⟨∅, h0, fun _ _ _ _ ↦ ⟨fun _ ↦ hf, fun _ ↦ hf⟩⟩⟩
  · exact h.2

/-- The conditions as partial functions with a requirement on each row of `A`. -/
theorem coding : RowCoding V B A e 𝒞 fun i T ↦
    Ev fun k ↦ ZFSet.pair i k ∈ A →
    (i ∈ Y → ¬Has e T k ∅) ∧ (i ∉ Y → ¬Has e T k (zfNat 1)) := by
  refine ⟨S.memB, S.memA, S.meme, S.memC, S.code, S.tower.unbounded, S.mem_iff,
    mem_codeP.mpr ⟨rndBinSeqs_mem, .inl rfl⟩, fun l _ ↦ ?_⟩
  by_cases hl : l ∈ Y
  · refine ⟨zfNat 1, zfNat_one_mem_two, fun p q hp h ↦ ev_iff.mpr ?_⟩
    filter_upwards [ev_iff.mp hp, h] with k h₁ h₂ hkA
    refine ⟨fun _ hh ↦ ?_, fun h ↦ (h hl).elim⟩
    exact (h₂ hkA _ empty_mem_zfNat_two hh).elim ((h₁ hkA).1 hl) fun h ↦ zfNat_one_ne_empty h.symm
  · refine ⟨∅, empty_mem_zfNat_two, fun p q hp h ↦ ev_iff.mpr ?_⟩
    filter_upwards [ev_iff.mp hp, h] with k h₁ h₂ hkA
    refine ⟨fun h ↦ (hl h).elim, fun _ hh ↦ ?_⟩
    exact (h₂ hkA _ zfNat_one_mem_two hh).elim ((h₁ hkA).2 hl) zfNat_one_ne_empty

end Setting

end TopologyByExample.Forcing.BoundedQSet
