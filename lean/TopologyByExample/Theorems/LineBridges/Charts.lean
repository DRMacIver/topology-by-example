/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Window
public import TopologyByExample.Theorems.EuclideanCharts

/-!
# Local charts and second countability

New points have open neighbourhoods homeomorphic to open intervals.
They preserve local real charts and, in a countable family, second
countability.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

theorem interval_at (b : I × ℕ) :
    ∃ U : Set D.Space, IsOpen U ∧ D.joint b ∈ U ∧
      ∃ V : Set ℝ, IsOpen V ∧ Nonempty (V ≃ₜ U) := by
  obtain ⟨a, c, ha, hc, hi⟩ := D.window b
  have he := D.window_open b hi
  exact ⟨_, he.isOpen_range, ⟨⟨0, ha, hc⟩, D.cross_zero b⟩, _, isOpen_Ioo,
    ⟨he.isEmbedding.toHomeomorph⟩⟩

theorem chart_at (b : I × ℕ) : LocalModels.At (D.joint b) ℝ := by
  obtain ⟨a, c, ha, hc, hi⟩ := D.window b
  let z : Ioo a c := ⟨0, ha, hc⟩
  have hz : LocalModels.At z ℝ :=
    LocalModels.At.pull isOpen_Ioo.isOpenEmbedding_subtypeVal (LocalModels.self (z : ℝ))
  have ht : LocalModels.At (D.cross b 0) ℝ := hz.push (D.window_open b hi)
  rw [D.cross_zero] at ht
  exact ht

/-- An old chart persists. Each new point has an interval chart. -/
theorem line [LocalModels.Charts Y ℝ] : LocalModels.Charts D.Space ℝ := by
  constructor
  rintro (y | b)
  · exact (LocalModels.Charts.out (M := ℝ) y).push D.open_base
  exact D.chart_at b

theorem locally_hausdorff : LocallyHausdorffSpace D.Space := by
  constructor
  rintro (y | b)
  · exact ⟨_, D.open_base.isOpen_range.mem_nhds (mem_range_self y),
      D.open_base.isEmbedding.toHomeomorph.symm.isEmbedding.t2Space⟩
  obtain ⟨U, ho, hu, V, _, ⟨e⟩⟩ := D.interval_at b
  exact ⟨U, ho.mem_nhds hu, e.symm.isEmbedding.t2Space⟩

theorem t1 : T1Space D.Space := by
  have := D.locally_hausdorff
  exact LocallyHausdorffSpace.t1

theorem second_countable [Countable I] [SecondCountableTopology Y] :
    SecondCountableTopology D.Space := by
  choose U ho hu he using D.interval_at
  let A : Option (I × ℕ) → Set D.Space
    | none => range D.base
    | some b => U b
  have : ∀ i, SecondCountableTopology (A i) := by
    rintro (_ | b)
    · exact D.open_base.isEmbedding.toHomeomorph.symm.isEmbedding.secondCountableTopology
    obtain ⟨V, _, ⟨e⟩⟩ := he b
    exact e.symm.isEmbedding.secondCountableTopology
  apply secondCountableTopology_of_countable_cover (U := A)
  · rintro (_ | b)
    · exact D.open_base.isOpen_range
    exact ho b
  apply eq_univ_of_forall
  rintro (y | b)
  · exact mem_iUnion.mpr ⟨none, y, rfl⟩
  exact mem_iUnion.mpr ⟨some b, hu b⟩

end Rows

end TopologyByExample.LineBridges
