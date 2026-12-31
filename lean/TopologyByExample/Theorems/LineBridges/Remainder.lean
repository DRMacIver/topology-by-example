/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Topology
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# A dense open subspace with closed discrete complement

The complement of the old space consists precisely of the bridges.
It is infinite as soon as there is at least one row of marks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] (D : Rows Y I)

/-- Each crossing adds a single point to the original open space. -/
theorem new_point (b : I × ℕ) (t : ℝ) : D.cross b t ∈ range D.base ∨ D.cross b t = D.joint b := by
  rcases lt_trichotomy t 0 with h | rfl | h
  · exact .inl ⟨_, (D.left b h).symm⟩
  · exact .inr (D.cross_zero b)
  exact .inl ⟨_, (D.right b h).symm⟩

theorem remainder : (range D.base)ᶜ = range D.joint := by
  ext x
  constructor
  · rcases x with y | b
    · exact fun h ↦ (h ⟨y, rfl⟩).elim
    exact fun _ ↦ ⟨b, rfl⟩
  rintro ⟨b, rfl⟩ ⟨y, hy⟩
  exact D.apart y b hy

theorem closed : IsClosed (range D.joint) := by
  rw [← D.remainder]
  exact D.open_base.isOpen_range.isClosed_compl

theorem discrete : IsDiscrete (range D.joint) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨b, rfl⟩
  refine ⟨_, (D.cross_open b).isOpen_range, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨⟨0, D.cross_zero b⟩, mem_range_self b⟩)⟩
  rintro _ ⟨⟨t, rfl⟩, ht⟩
  rw [← D.remainder] at ht
  exact (D.new_point b t).resolve_left ht

theorem noncompact [Nonempty I] : ¬ CountablyCompactSpace D.Space := by
  intro h
  obtain ⟨x, hx, ha⟩ := D.closed.isCountablyCompact.exists_accPt_of_infinite
    Subset.rfl (infinite_range_of_injective D.joint_injective)
  exact ha.ne (isDiscrete_iff_nhdsNE.mp D.discrete x hx)

theorem dense : DenseRange D.base := by
  rintro (y | b)
  · exact subset_closure (mem_range_self y)
  apply mem_closure_iff_nhds.mpr
  intro U hu
  change U ∈ 𝓝 (D.joint b) at hu
  rw [D.joint_filter] at hu
  have hl : ∀ᶠ t in 𝓝[<] (0 : ℝ), D.base (D.chart b t) ∈ U := hu.2.1
  obtain ⟨t, ht⟩ := hl.exists
  exact ⟨_, ht, mem_range_self _⟩

end Rows

end TopologyByExample.LineBridges
