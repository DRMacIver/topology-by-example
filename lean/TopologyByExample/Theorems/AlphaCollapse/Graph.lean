/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCollapse.Laws
public import TopologyByExample.Theorems.AlphaLabels.Graph

/-!
# Replacing one point by a convergent sequence

Given a labelling by the natural numbers, take its graph and add
a whole vertical fibre over the distinguished point. When the
other points are isolated this is a closed subspace of the product
with the ordinary convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.Alpha.SequenceGraph

variable {Y : Type*}

/-- The graph and its one extra vertical fibre. -/
def graph (y : Y) (r : Y → ℕ) : Set (Y × OnePoint ℕ) :=
  Labels.graph y (fun a ↦ (r a : OnePoint ℕ))

/-- The space in which the collapses will be made. -/
abbrev Source (y : Y) (r : Y → ℕ) := ↥(graph y r)

variable (y : Y) (r : Y → ℕ)

/-- Projection onto the starting space. -/
abbrev project : Source y r → Y := Labels.project y (fun a ↦ (r a : OnePoint ℕ))

/-- Second coordinate. -/
abbrev label : Source y r → OnePoint ℕ := Labels.label y (fun a ↦ (r a : OnePoint ℕ))

/-- The original graph is a section of the projection. -/
abbrev node : Y → Source y r := Labels.node y (fun a ↦ (r a : OnePoint ℕ))

/-- The extra fibre. -/
abbrev edge : OnePoint ℕ → Source y r := Labels.edge y (fun a ↦ (r a : OnePoint ℕ))

/-- The limit of the added sequence. -/
abbrev apex := edge y r ∞

/-- The successive terms of the added sequence. -/
def tip (i : ℕ) := edge y r ↑i

/-- The clopen pieces. -/
def slice (i : ℕ) := {a : Source y r | label y r a = ↑i}

theorem node_injective : Injective (node y r) :=
  Labels.node_injective y (fun a ↦ (r a : OnePoint ℕ))

theorem injective_away : InjOn (project y r) (project y r ⁻¹' {y})ᶜ :=
  Labels.injective_away y (fun a ↦ (r a : OnePoint ℕ))

theorem onto : Surjective (project y r) := Labels.onto y (fun a ↦ (r a : OnePoint ℕ))

theorem fibre : project y r ⁻¹' {y} = Along.fibre (apex y r) (tip y r) univ := by
  ext a
  constructor
  · intro ha
    have he : edge y r (label y r a) = a := Subtype.ext (Prod.ext (Eq.symm ha) rfl)
    rw [← he]
    cases label y r a using OnePoint.rec with
    | infty => exact .inl rfl
    | coe t => exact .inr ⟨t, mem_univ _, rfl⟩
  rintro (rfl | ⟨i, -, rfl⟩) <;> exact rfl

theorem countable [Countable Y] : Countable (Source y r) := by
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  infer_instance

variable [TopologicalSpace Y]

theorem continuous_edge : Continuous (edge y r) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

theorem tends : Tendsto (tip y r) atTop (𝓝 (apex y r)) := by
  have ht : Tendsto ((↑) : ℕ → OnePoint ℕ) atTop (𝓝 ∞) := by
    rw [← Nat.cofinite_eq_atTop, ← cocompact_eq_cofinite, ← coclosedCompact_eq_cocompact]
    exact tendsto_coe_infty
  exact ((continuous_edge y r).tendsto _).comp ht

theorem continuous_project : Continuous (project y r) :=
  continuous_fst.comp continuous_subtypeVal

theorem open_slice (i : ℕ) : IsOpen (slice y r i) := by
  have ho := isOpen_image_coe.mpr (isOpen_discrete ({i} : Set ℕ))
  rw [image_singleton] at ho
  exact ho.preimage (continuous_snd.comp continuous_subtypeVal)

variable {y}

theorem proper (ho : ∀ a ≠ y, IsOpen ({a} : Set Y)) : IsProperMap (project y r) :=
  Labels.proper (fun a ↦ (r a : OnePoint ℕ)) ho

theorem first (ho : ∀ a ≠ y, IsOpen ({a} : Set Y)) : FirstFibres (project y r) := by
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have : SecondCountableTopology (OnePoint ℕ) :=
    secondCountableTopology_of_countable_of_locallyCompact_of_t2
  exact Labels.first (fun a ↦ (r a : OnePoint ℕ)) ho

end TopologyByExample.Alpha.SequenceGraph
