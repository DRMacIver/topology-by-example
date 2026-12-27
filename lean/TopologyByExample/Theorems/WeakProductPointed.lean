/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductBoxes
public import Mathlib.Data.Set.Countable

/-!
# Dense point-countable pointed open covers

Replace the labels of an open cover by the sets of points visible at
each argument. Conversely use the interior of the set of arguments
from which a given label is visible.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

/-- The point attached to an open set need not lie in that open set. -/
def Pointed (Y : Type) [TopologicalSpace Y] : Prop :=
  ∃ P : Set (Y × Set Y), (∀ p ∈ P, IsOpen p.2) ∧
    (⋃ p ∈ P, p.2) = univ ∧ (∀ y : Y, {p ∈ P | y ∈ p.2}.Countable) ∧
      ∀ y : Y, y ∈ closure {x : Y | ∃ U : Set Y, (x, U) ∈ P ∧ y ∈ U}

/-- A label near the point can be viewed from all arguments in a neighbourhood. -/
def Visible (Y : Type) [TopologicalSpace Y] : Prop :=
  ∃ T : Y → Set Y, (∀ y, (T y).Countable) ∧
    ∀ x U, IsOpen U → x ∈ U → ∃ d ∈ U, ∀ᶠ y in 𝓝 x, d ∈ T y

variable {Y : Type} [TopologicalSpace Y]

theorem pointed_iff : Pointed Y ↔ Visible Y := by
  constructor
  · rintro ⟨P, ho, -, hc, hd⟩
    refine ⟨fun y ↦ Prod.fst '' {p ∈ P | y ∈ p.2}, fun y ↦ (hc y).image _, ?_⟩
    intro x U hu hx
    obtain ⟨d, hdu, V, hp, hv⟩ := mem_closure_iff.mp (hd x) U hu hx
    refine ⟨d, hdu, ?_⟩
    filter_upwards [(ho _ hp).mem_nhds hv] with y hy
    exact ⟨(d, V), ⟨hp, hy⟩, rfl⟩
  rintro ⟨T, hc, he⟩
  let V (d : Y) := interior {y | d ∈ T y}
  let f (d : Y) := (d, V d)
  refine ⟨range f, forall_mem_range.mpr fun _ ↦ isOpen_interior, eq_univ_of_forall ?_, ?_, ?_⟩
  · intro x
    obtain ⟨d, -, hd⟩ := he x _ isOpen_univ (mem_univ x)
    exact mem_iUnion₂.mpr ⟨f d, mem_range_self d, mem_interior_iff_mem_nhds.mpr hd⟩
  · intro y
    refine ((hc y).image f).mono ?_
    rintro _ ⟨⟨d, rfl⟩, hy⟩
    exact ⟨d, interior_subset (s := {z | d ∈ T z}) hy, rfl⟩
  intro x
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨d, hd, hm⟩ := he x U hu hx
  exact ⟨d, hd, _, mem_range_self d, mem_interior_iff_mem_nhds.mpr hm⟩

end TopologyByExample.WeakProduct
