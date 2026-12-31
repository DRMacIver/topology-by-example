/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Fusion
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.OneSidedCoding.Coding

/-!
# Extending conditions of the one-sided coding

The conditions of the one-sided coding are partial functions with a requirement on each row of the
almost disjoint family. This gives the extensions which are needed for the fusion.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel PartitionForcing
open BoundedQSet (Ev ev_iff Has IsCode IsTower)

/-- The data for the coding: a tower, an almost disjoint family and a set to be coded. -/
structure Setting (V : Set ZFSet.{u}) [TransitiveModel V] (B A e Y : ZFSet.{u}) : Prop
    extends BoundedQSet.Setting V B A e Y .unbounded

/-- The coding conditions. -/
abbrev Cnd (V : Set ZFSet.{u}) [TransitiveModel V] (B A e Y : ZFSet.{u}) : ZFSet.{u} :=
  codeP V (aleph1In V) B A e Y

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y p l : ZFSet.{u}}

namespace Setting

variable (S : Setting V B A e Y)

include S

/-- The set of conditions belongs to the model. -/
theorem memC : Cnd V B A e Y ∈ V := codeP_mem aleph1In_mem S.memB S.memA S.meme S.memY

/-- The conditions are the coding sets. -/
theorem mem_iff : p ∈ Cnd V B A e Y ↔ p ∈ V ∧ IsCoding (aleph1In V) B A e (· ∈ Y) p := by
  refine mem_codeP.trans (and_congr_right fun _ ↦ ⟨?_, fun h ↦ .inr ⟨⟨S.code, S.tower⟩, h⟩⟩)
  rintro (rfl | h)
  · have hf {k b} : ¬Has e rndBinSeqs.{u} k b := fun ⟨_, hs, _, h⟩ ↦ h hs
    have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega := ZFSet.omega_zero
    refine ⟨fun _ h ↦ h, fun s hs h ↦ (h hs).elim, fun _ _ h ↦ hf h.1,
      ⟨∅, omega_subset_alephNatIn 1 h0, ∅, h0, fun _ _ _ _ _ _ ↦ hf⟩,
      fun i hi ↦ ⟨fun _ ↦ ⟨∅, h0, fun _ _ _ _ ↦ hf⟩, fun _ m hm ↦ ?_⟩⟩
    obtain ⟨k, hk, hmk, h⟩ := S.tower.2.2.2.1 i hi m hm
    exact ⟨k, hk, hmk, h, hf⟩
  · exact h.2

/-- A condition has few ones on a set with index in `Y`. -/
theorem no_ones (hp : p ∈ Cnd V B A e Y) (hl : l ∈ aleph1In V) (hy : l ∈ Y) :
    ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A → ¬Has e p (zfNat k) (zfNat 1) :=
  ev_iff.mp (((S.mem_iff.mp hp).2.2.2.2.2 l hl).1 hy)

/-- A condition leaves out many zeros on a set with index outside `Y`. -/
theorem not_zeros (hp : p ∈ Cnd V B A e Y) (hl : l ∈ aleph1In V) (hy : l ∉ Y) :
    ∃ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A ∧ ¬Has e p (zfNat k) ∅ :=
  fr_iff.mp (((S.mem_iff.mp hp).2.2.2.2.2 l hl).2 hy)

/-- The conditions as partial functions with a requirement on each row of `A`. -/
theorem coding : BoundedQSet.RowCoding V B A e (Cnd V B A e Y) (fun i T ↦
    (i ∈ Y → Ev fun k ↦ ZFSet.pair i k ∈ A → ¬Has e T k (zfNat 1)) ∧
      (i ∉ Y → Fr fun k ↦ ZFSet.pair i k ∈ A ∧ ¬Has e T k ∅)) := by
  refine ⟨S.memB, S.memA, S.meme, S.memC, S.code, S.tower, S.mem_iff,
    mem_codeP.mpr ⟨rndBinSeqs_mem, .inl rfl⟩, fun l _ ↦ ?_⟩
  by_cases hl : l ∈ Y
  · refine ⟨∅, empty_mem_zfNat_two, fun p q hp h ↦ ⟨fun _ ↦ ev_iff.mpr ?_, fun h ↦ (h hl).elim⟩⟩
    filter_upwards [ev_iff.mp (hp.1 hl), h] with k h₁ h₂ hkA hh
    exact (h₂ hkA _ zfNat_one_mem_two hh).elim (h₁ hkA) zfNat_one_ne_empty
  · refine ⟨zfNat 1, zfNat_one_mem_two, fun p q hp h ↦ ⟨fun h ↦ (hl h).elim, fun _ ↦ fr_iff.mpr ?_⟩⟩
    refine ((fr_iff.mp (hp.2 hl)).and_eventually h).mono fun k ⟨⟨hkA, h₁⟩, h₂⟩ ↦ ⟨hkA, fun hh ↦ ?_⟩
    exact (h₂ hkA _ empty_mem_zfNat_two hh).elim h₁ fun h ↦ zfNat_one_ne_empty h.symm

end Setting

end TopologyByExample.Forcing.OneSidedCoding
