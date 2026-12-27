/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestBasic

/-!
# Countably many samples for finitely many tests

The ambient alphabet can be arbitrary. Only the realised labels at
each individual test need form a countable set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set

variable (D : Data)

open Space

/-- Every test has countable range, possibly depending on the test. -/
def SmallColumns : Prop := ∀ i, (range (D.label i)).Countable

/-- Every assignment agreeing with a prescription on their common
entries has such a witness with support contained in the specified set. -/
def Samples (h : D.Y → Finset D.I) (A : Set D.Y) (J B : Set D.I) : Prop :=
  ∀ z, ∀ x ∈ A, (∀ i ∈ J, i ∈ h x → D.label i x = D.label i z) →
    ∃ y ∈ A, ↑(h y) ⊆ B ∧ ∀ i ∈ J, i ∈ h y → D.label i y = D.label i z

variable {D}

theorem SmallColumns.samples (hc : D.SmallColumns) (h : D.Y → Finset D.I)
    (A : Set D.Y) {J : Set D.I} (hj : J.Finite) :
    ∃ B, B.Countable ∧ D.Samples h A J B := by
  classical
  let P := ∀ i : J, range (D.label i.val)
  let : Finite J := hj.to_subtype
  let (i : J) : Countable (range (D.label i.val)) := (hc i.val).to_subtype
  have : Countable P := by unfold P; infer_instance
  let R (p : P) (y : D.Y) := ∀ i : J, i.val ∈ h y → D.label i.val y = (p i).val
  let F := {p : P | ∃ y ∈ A, R p y}
  choose y hy hr using fun p : F ↦ p.property
  refine ⟨⋃ p : F, (↑(h (y p)) : Set D.I), countable_iUnion fun p ↦
    Finset.countable_toSet _, ?_⟩
  intro z x hx he
  let p : P := fun i ↦ ⟨D.label i.val z, mem_range_self z⟩
  let a : F := ⟨p, x, hx, fun i hi ↦ he _ i.property hi⟩
  exact ⟨y a, hy a, fun _ hi ↦ mem_iUnion.mpr ⟨a, hi⟩,
    fun i hi ↦ hr a ⟨i, hi⟩⟩

end TopologyByExample.FiniteTests.Data
