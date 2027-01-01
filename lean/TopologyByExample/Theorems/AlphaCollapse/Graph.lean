/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCollapse.Laws
public import TopologyByExample.Theorems.AlphaQuotients.Change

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
  {a | a.1 = y ∨ a.2 = ↑(r a.1)}

/-- The space in which the collapses will be made. -/
abbrev Source (y : Y) (r : Y → ℕ) := ↥(graph y r)

variable (y : Y) (r : Y → ℕ)

/-- Projection onto the starting space. -/
def project (a : Source y r) : Y := a.val.1

/-- Second coordinate. -/
def label (a : Source y r) : OnePoint ℕ := a.val.2

/-- The original graph is a section of the projection. -/
def node (a : Y) : Source y r := ⟨(a, ↑(r a)), .inr rfl⟩

/-- The extra fibre. -/
def edge (t : OnePoint ℕ) : Source y r := ⟨(y, t), .inl rfl⟩

/-- The limit of the added sequence. -/
abbrev apex := edge y r ∞

/-- The successive terms of the added sequence. -/
def tip (i : ℕ) := edge y r ↑i

/-- The clopen pieces. -/
def slice (i : ℕ) := {a : Source y r | label y r a = ↑i}

theorem node_injective : Injective (node y r) :=
  LeftInverse.injective (g := project y r) fun _ ↦ rfl

theorem off_edge {a : Source y r} (ha : project y r a ≠ y) :
    node y r (project y r a) = a :=
  Subtype.ext (Prod.ext rfl (a.property.resolve_left ha).symm)

theorem injective_away : InjOn (project y r) (project y r ⁻¹' {y})ᶜ :=
  fun _ ha _ hb he ↦ (off_edge y r ha).symm.trans
    ((congrArg (node y r) he).trans (off_edge y r hb))

theorem onto : Surjective (project y r) := fun a ↦ ⟨node y r a, rfl⟩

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

theorem closed (ho : ∀ a ≠ y, IsOpen ({a} : Set Y)) : IsClosed (graph y r) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_forall_mem_open.mpr
  rintro ⟨a, t⟩ ha
  have he : a ≠ y := fun h ↦ ha (.inl h)
  refine ⟨{a} ×ˢ ({↑(r a)} : Set (OnePoint ℕ))ᶜ, ?_, (ho _ he).prod isClosed_singleton.isOpen_compl,
    rfl, fun h ↦ ha (.inr h)⟩
  rintro ⟨b, s⟩ ⟨hb, hs⟩ (h | h)
  · exact he ((show b = a from hb).symm.trans h)
  obtain rfl : b = a := hb
  exact hs h

theorem proper (ho : ∀ a ≠ y, IsOpen ({a} : Set Y)) : IsProperMap (project y r) :=
  isProperMap_fst_of_compactSpace.comp (closed r ho).isClosedEmbedding_subtypeVal.isProperMap

theorem first [T2Space Y] (ho : ∀ a ≠ y, IsOpen ({a} : Set Y)) : FirstFibres (project y r) := by
  refine FirstFibres.of_countable (proper r ho) (onto y r) fun z ↦ ?_
  by_cases he : z = y
  · rw [he, fibre]
    exact Along.countable _ _ _
  exact (countable_singleton (node y r z)).mono fun a ha ↦
    ((off_edge y r (show project y r a ≠ y from fun h ↦ he (Eq.trans (Eq.symm ha) h))).symm.trans
      (congrArg (node y r) ha))

end TopologyByExample.Alpha.SequenceGraph
