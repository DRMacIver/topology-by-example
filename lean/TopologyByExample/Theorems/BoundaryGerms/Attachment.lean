/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Maps.Basic
import Mathlib.Tactic.TypeStar

/-!
# Duplicating points in compact open patches

Start with a continuous injection from a space covered by compact
open sets into a second space. Each compact open set prescribes
a chart that uses the new copies exactly on its image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

/-- A map describing where to put the additional points. -/
structure Attachment (P M : Type*) [TopologicalSpace P] [TopologicalSpace M] where
  /-- The point of the base over which an additional point lies. -/
  place : P → M
  /-- Different additional points lie over different points. -/
  injection : Injective place
  /-- The placement is continuous. -/
  continuous : Continuous place
  /-- The compact open sets cover the additional points. -/
  cover : ∀ x : P, ∃ U, IsOpen U ∧ IsCompact U ∧ x ∈ U

/-- The compact open patches, including the empty patch. -/
abbrev Patch (P : Type*) [TopologicalSpace P] := {K : Set P // IsOpen K ∧ IsCompact K}

namespace Attachment

variable {P M : Type*} [TopologicalSpace P] [TopologicalSpace M] (D : Attachment P M)

/-- The underlying set with one extra point for each member of the source. -/
def Space (_D : Attachment P M) := M ⊕ P

/-- The ordinary copy of a point of the base. -/
def old (m : M) : D.Space := Sum.inl m

/-- An additional point. -/
def extra (x : P) : D.Space := Sum.inr x

/-- Send each point to the point of the base that it lies over. -/
def project : D.Space → M := Sum.elim id D.place

theorem different (m : M) (x : P) : D.old m ≠ D.extra x := Sum.inl_ne_inr

theorem extra_injective : Injective D.extra := Sum.inr_injective

theorem section_old : LeftInverse D.project D.old := fun _ ↦ rfl

open Classical in
/-- A chart changes the copy at exactly those points specified by the patch. -/
def chart (K : Patch P) : M → D.Space :=
  extend D.place (fun x ↦ if x ∈ K.val then D.extra x else D.old (D.place x)) D.old

theorem inside (K : Patch P) {x : P} (h : x ∈ K.val) :
    D.chart K (D.place x) = D.extra x := by
  rw [chart, D.injection.extend_apply, ite_eq_left h]

theorem outside (K : Patch P) {x : P} (h : x ∉ K.val) :
    D.chart K (D.place x) = D.old (D.place x) := by
  rw [chart, D.injection.extend_apply, ite_eq_right h]

theorem off (K : Patch P) {m : M} (h : m ∉ range D.place) : D.chart K m = D.old m :=
  extend_apply' _ _ _ h

theorem section_chart (K : Patch P) : LeftInverse D.project (D.chart K) := by
  intro m
  by_cases h : m ∈ range D.place
  · obtain ⟨x, rfl⟩ := h
    rw [chart, D.injection.extend_apply]
    split <;> rfl
  rw [D.off _ h]
  rfl

theorem ordinary : D.chart ⟨∅, isOpen_empty, isCompact_empty⟩ = D.old := by
  ext m
  by_cases h : m ∈ range D.place
  · obtain ⟨x, rfl⟩ := h
    exact D.outside _ (notMem_empty x)
  exact D.off _ h

theorem covers (z : D.Space) : ∃ K m, D.chart K m = z := by
  rcases z with m | x
  · exact ⟨_, m, congrFun D.ordinary m⟩
  obtain ⟨K, ho, hc, hx⟩ := D.cover x
  exact ⟨⟨K, ho, hc⟩, D.place x, D.inside _ hx⟩

theorem when_agree (K L : Patch P) (x : P) :
    D.chart K (D.place x) = D.chart L (D.place x) ↔ (x ∈ K.val ↔ x ∈ L.val) := by
  by_cases h : x ∈ K.val <;> by_cases k : x ∈ L.val
  · rw [D.inside _ h, D.inside _ k]
    simp [h, k]
  · rw [D.inside _ h, D.outside _ k]
    exact iff_of_false (D.different _ _).symm fun e ↦ k (e.mp h)
  · rw [D.outside _ h, D.inside _ k]
    exact iff_of_false (D.different _ _) fun e ↦ h (e.mpr k)
  rw [D.outside _ h, D.outside _ k]
  simp [h, k]

end Attachment

end TopologyByExample.BoundaryGerms
