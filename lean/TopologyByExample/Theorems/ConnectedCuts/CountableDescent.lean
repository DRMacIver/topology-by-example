/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.OrdinalTests
public import Mathlib.Topology.Bases

/-!
# A countable stage equals the connected component

The open complements of all tests through the countable ordinals have
the same union as countably many of them. Beyond these selected indices
no test can remove another point. The first such stage already gives
the connected component of the marked point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Components

open Order
open scoped Ordinal

variable {X : Type*} [TopologicalSpace X] [SecondCountableTopology X]

theorem countable_bound (U : Ordinal.{0} → Set X) (hU : ∀ a, IsOpen (U a)) :
    ∃ a < ω₁, U a ⊆ ⋃ b < a, U b := by
  obtain ⟨J, hJ, he⟩ := isOpen_iUnion_countable
    (fun i : Iio (ω₁ : Ordinal.{0}) ↦ U i.val) (fun i ↦ hU i.val)
  have := hJ.to_subtype
  let a := ⨆ i : J, succ i.val.val
  have ha : a < ω₁ := Ordinal.iSup_lt_omega_one fun i ↦
    (Cardinal.isSuccLimit_omega 1).succ_lt i.val.property
  refine ⟨a, ha, fun z hz ↦ ?_⟩
  have hm : z ∈ ⋃ i : Iio (ω₁ : Ordinal.{0}), U i.val := mem_iUnion.mpr ⟨⟨a, ha⟩, hz⟩
  rw [← he] at hm
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp hm
  have hlt : i.val < a := (lt_succ _).trans_le
    (Ordinal.le_iSup (fun j : J ↦ succ j.val.val) ⟨i, hi⟩)
  exact mem_iUnion₂.mpr ⟨i.val, hlt, hzi⟩

variable {Y : Set X} {x y : X}

theorem component_at_countable (hx : x ∈ Y) :
    ∃ a < ω₁, stage Y x a = connectedComponentIn Y x := by
  have ht := tests_system Y x
  obtain ⟨a, ha, hs⟩ := countable_bound (fun a ↦ (tests Y x a).1ᶜ)
    (fun a ↦ (ht.test a).left.isOpen_compl)
  have hkeep : stage Y x a ⊆ (tests Y x a).1 := by
    intro z hz
    by_contra hn
    obtain ⟨b, hb, hzb⟩ := mem_iUnion₂.mp (hs hn)
    exact hzb (hz.2 b hb)
  rw [tests_eq] at hkeep
  have hxa : x ∈ stage Y x a := ht.kept hx a
  have hp := (chooseTest_spec x _).2 hxa hkeep
  exact ⟨a, ha, Subset.antisymm (hp.subset_connectedComponentIn hxa fun _ hz ↦ hz.1)
    (ht.component_subset hx a)⟩

theorem excluded_iff_countable_stage (hx : x ∈ Y) :
    y ∉ connectedComponentIn Y x ↔ ∃ a < ω₁, y ∉ stage Y x a := by
  obtain ⟨a, ha, he⟩ := component_at_countable hx
  exact ⟨fun h ↦ ⟨a, ha, he.symm ▸ h⟩, fun ⟨b, _, hb⟩ hy ↦
    hb ((tests_system Y x).component_subset hx b hy)⟩

/-- An explicit well-ordered certificate, with the final survivor equal
to the whole component and each successor clopen in its predecessor. -/
theorem exists_chain (hx : x ∈ Y) :
    ∃ a < ω₁, ∃ S : Ordinal.{0} → Set X,
      S 0 = Y ∧ Antitone S ∧ (∀ i, x ∈ S i) ∧
      (∀ i, IsClosed (Subtype.val ⁻¹' S i : Set Y)) ∧
      (∀ i, IsClopen (Subtype.val ⁻¹' S (succ i) : Set (S i))) ∧
      (∀ i, IsSuccLimit i → S i = ⋂ j < i, S j) ∧ S a = connectedComponentIn Y x := by
  obtain ⟨a, ha, he⟩ := component_at_countable hx
  exact ⟨a, ha, stage Y x, stage_zero Y x, stage_anti Y x,
    (tests_system Y x).kept hx, stage_closed Y x, stage_clopen Y x,
    fun _ ↦ stage_limit Y x, he⟩

end Components

end TopologyByExample.ConnectedCuts
