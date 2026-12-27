/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Functions
public import TopologyByExample.Forcing.Poset.Basic

/-!
# Posets ordered by reverse inclusion

A set of a transitive model with a least element, ordered by reverse inclusion, is a forcing poset.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P one : ZFSet.{u}}

private theorem pair_mem_superset {p q : ZFSet.{u}} :
    ZFSet.pair p q ∈ ZFSet.pairSep (fun p q ↦ q ⊆ p) P P ↔ p ∈ P ∧ q ∈ P ∧ q ⊆ p := by
  refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ ?_, fun ⟨hp, hq, h⟩ ↦
    ⟨p, hp, q, hq, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ha, hb, h⟩

/-- The set `P` ordered by reverse inclusion, where `one` is its least element. -/
def supersetPoset (hP : P ∈ M) (h1 : one ∈ P) (hle : ∀ p ∈ P, one ⊆ p) :
    ForcingPoset M where
  P := P
  le := ZFSet.pairSep (fun p q ↦ q ⊆ p) P P
  one := one
  P_mem := hP
  le_mem := TransitiveModel.pairSep_mem (show Definable2 M fun p q ↦ q ⊆ p from
    (Delta0Pred.subset TransitiveModel.trans TransitiveModel.nonempty 1 0).toDefinable) hP hP
  one_mem := TransitiveModel.trans hP h1
  one_mem_P := h1
  le_subset z hz := by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl p hp := pair_mem_superset.mpr ⟨hp, hp, fun _ h ↦ h⟩
  le_trans p q r h h' := by
    obtain ⟨hp, -, h1⟩ := pair_mem_superset.mp h
    obtain ⟨-, hr, h2⟩ := pair_mem_superset.mp h'
    exact pair_mem_superset.mpr ⟨hp, hr, fun _ h ↦ h1 (h2 h)⟩
  le_one p hp := pair_mem_superset.mpr ⟨hp, h1, hle p hp⟩

theorem supersetPoset_P {hP : P ∈ M} {h1 : one ∈ P} {hle : ∀ p ∈ P, one ⊆ p} :
    (supersetPoset hP h1 hle).P = P := by rfl

theorem supersetPoset_le {hP : P ∈ M} {h1 : one ∈ P} {hle : ∀ p ∈ P, one ⊆ p} {p q : ZFSet.{u}} :
    (supersetPoset hP h1 hle).Le p q ↔ p ∈ P ∧ q ∈ P ∧ q ⊆ p := by
  exact pair_mem_superset

end TopologyByExample.Forcing
