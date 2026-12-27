/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreMixedWeakDimension
public import TopologyByExample.Spaces.WeakMoreOrbitTypes
public import TopologyByExample.Spaces.WeakProductReal
public import TopologyByExample.Theorems.VectorRecognition

/-!
# Mixed powers of the real line

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {I : Type} {L : Set I}

theorem line_dimensions [Infinite I] :
    CountableDimensionalSpace (Mixed Line L) ∧ WeaklyInfiniteDimensionalSpace (Mixed Line L) := by
  have : EmbeddableInRealLine Line := ⟨id, IsEmbedding.id⟩
  have : CountableDimensionalSpace Line := PolishSpaces.embeddableInRealLine_countableDimensional
  have : SeparableSpace Line := inferInstanceAs (SeparableSpace ℝ)
  exact ⟨mixed_countable_dimensional_iff.mpr ‹_›, weak_of_countable_dimension⟩

theorem euclidean_distinct {n m : ℕ} (hn : n < m)
    (e : (Fin n → ℝ) ≃ₜ (Fin m → ℝ)) : False := by
  choose d hd using fun i : Fin m ↦ (VectorRecognition.finite_euclidean i).out
  let k := Finset.univ.sup d + 1
  obtain ⟨i, ⟨f⟩⟩ := reduce_power hn e k
  have h := Homeomorph.coveringDimLe_of_homeomorph f.symm (hd i)
  have hr := VectorRecognition.rank_lt_succ h
  have hi : d i < k := Nat.lt_succ_of_le (Finset.le_sup (f := d) (Finset.mem_univ i))
  rw [← Module.finrank_eq_rank, Module.finrank_pi, Fintype.card_fin] at hr
  exact (not_lt_of_ge (Nat.cast_le.mpr hi : ((d i + 1 : ℕ) : Cardinal) ≤ ↑k)) hr

theorem line_infinitely_many_orbits [Infinite I] (hl : L.Finite) :
    ¬ FinitelyManyOrbitsSpace (Mixed Line L) := by
  intro h
  obtain ⟨_, _, hn, ⟨e⟩⟩ := (finite_orbits_iff hl).mp h
  exact euclidean_distinct hn e

end TopologyByExample.WeakProduct.Switch
