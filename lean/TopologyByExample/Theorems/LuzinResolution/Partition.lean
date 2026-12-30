/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Layers
import all TopologyByExample.Theorems.PolishSpacesCore
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Tactic.Ring

/-!
# Four zero-dimensional pieces of every resolution

The four translates of the rationals used here play the same role as in
the finite marked-sheet construction. At a site the vanished coordinates
of the base leave room for a free value.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace ZeroLayers

private def avoid (i : ℕ) := {x : ℝ | Irrational (x - i * √2)}

private theorem zero_avoid (i : ℕ) : ZeroDimensionalSpace (avoid i) := by
  apply PolishSpaces.zeroDimensional_of_embedding_real_dense_compl
    ((Homeomorph.subRight ((i : ℝ) * √2)).isEmbedding.comp IsEmbedding.subtypeVal)
  apply (Rat.denseRange_cast (𝕜 := ℝ)).mono
  rintro _ hx ⟨x, rfl⟩
  exact x.property hx

private theorem unique_miss {x : ℝ} {i j : ℕ} (hi : x ∉ avoid i) (hj : x ∉ avoid j) :
    i = j := by
  obtain ⟨p, hp⟩ := not_not.mp hi
  obtain ⟨q, hq⟩ := not_not.mp hj
  by_contra hn
  have he : (i : ℤ) - j ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast hn)
  apply irrational_sqrt_two.intCast_mul he
  refine ⟨q - p, ?_⟩
  rw [Rat.cast_sub, Int.cast_sub, Int.cast_natCast, Int.cast_natCast, hp, hq]
  ring

private theorem miss (x : Fin 3 → ℝ) :
    ∃ i : Fin 4, ∀ j, x j ∈ avoid i := by
  by_contra! h
  choose f hf using h
  have hi : Injective f := by
    intro i j he
    exact Fin.ext (unique_miss (he ▸ hf i) (hf j))
  have hc := Fintype.card_le_of_injective f hi
  rw [Fintype.card_fin, Fintype.card_fin] at hc
  omega

private theorem triple (a b c : ℝ) :
    ∃ i : Fin 4, a ∈ avoid i ∧ b ∈ avoid i ∧ c ∈ avoid i := by
  obtain ⟨i, hi⟩ := miss ![a, b, c]
  exact ⟨i, hi 0, hi 1, hi 2⟩

/-- The whole resolution is covered by four zero-dimensional subspaces. -/
theorem cover (E : Set ℝ) :
    ∃ A : Fin 4 → Set (Space E), (⋃ i, A i) = univ ∧
      ∀ i, ZeroDimensionalSpace (A i) := by
  refine ⟨fun i ↦ trace E (avoid i), eq_univ_of_forall fun p ↦ mem_iUnion.mpr ?_, ?_⟩
  · by_cases h : ∃ x, Over p x
    · obtain ⟨x, hx⟩ := h
      obtain ⟨i, hi, h0, hz⟩ := triple (t p) 0 (z x p)
      exact ⟨i, hi, hx.u_zero.symm ▸ h0, hx.2.symm ▸ h0, fun y hy ↦ hx.unique hy ▸ hz⟩
    obtain ⟨i, hi, hu, hv⟩ := triple (t p) (u p) (v p)
    exact ⟨i, hi, hu, hv, fun x hx ↦ (h ⟨x, hx⟩).elim⟩
  intro i
  have := zero_avoid i
  exact zero_trace _ _

/-- Every resolution is countable-dimensional, with no assumptions
on the set of sites. -/
theorem countable (E : Set ℝ) : CountableDimensionalSpace (Space E) := by
  obtain ⟨A, hA, hz⟩ := cover E
  obtain ⟨f, hf⟩ := exists_surjective_nat (Fin 4)
  refine ⟨fun n ↦ A (f n), eq_univ_of_forall fun x ↦ ?_, fun n ↦ hz (f n)⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hA.symm ▸ mem_univ x : x ∈ ⋃ i, A i)
  obtain ⟨n, rfl⟩ := hf i
  exact mem_iUnion.mpr ⟨n, hi⟩

end ZeroLayers

end TopologyByExample.LuzinResolution
