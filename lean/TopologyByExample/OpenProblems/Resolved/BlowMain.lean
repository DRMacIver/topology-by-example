/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlowHom
public import TopologyByExample.OpenProblems.Resolved.BlowUnit
public import TopologyByExample.OpenProblems.Resolved.BlowCW

/-!
# Fixed points on the blow-up of a rational homology sphere

If a compact space has the rational homology of a sphere of dimension twice an even number,
the blow-up of a ball of full dimension has the rational homology of a complex projective
space of even dimension. If it is a cell complex, every homeomorphism has a fixed point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

variable {M : Type} [TopologicalSpace M] [CompactSpace M] [T2Space M] {m : ℕ}
  (b : Ball M (m + 1))

/-- First homology survives only from the original space. -/
theorem first_homology (hm : 1 ≤ m) (R : Type) [CommRing R]
    [Subsingleton (SingularHomology R M 1)] : Subsingleton (SingularHomology R (Space b) 1) := by
  obtain ⟨e⟩ := homology_sum b R 0 (by omega) (by omega)
  have := (homology_projective R m).1 1 le_rfl (Or.inl odd_one)
  exact e.symm.toEquiv.subsingleton

/-- The rational homology of a compact cell complex is finite-dimensional. -/
theorem finite_rational {X : Type} [TopologicalSpace X] [CompactSpace X] [CWComplexSpace X]
    (n : ℕ) : Module.Finite ℚ (SingularHomology ℚ X n) := by
  have := CWComplexes.cw_compact_metrizable (X := X)
  let := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨d, hd⟩ := (CWComplexes.cw_compact_finiteDimensional (X := X)).out
  exact (Lefschetz.finite_homology (Lefschetz.cw_locallyContractibleSpace X) hd n).1

/-- Every homeomorphism of the blow-up of a rational homology sphere has a fixed point. -/
theorem fixed_blow (hm : Odd m) [CWComplexSpace (Space b)] [PathConnectedSpace (Space b)]
    (h1 : ∀ j, 1 ≤ j → j ≠ 2 * m + 1 + 1 → Subsingleton (SingularHomology ℚ M j))
    (h2 : Module.finrank ℚ (SingularHomology ℚ M (2 * m + 1 + 1)) = 1) :
    HomeomorphismFixedPointProperty (Space b) := by
  have hc := homology_projective ℚ m
  have hinj : Function.Injective fun i : ℕ ↦ 2 * i := fun i j h ↦ by
    dsimp only at h
    omega
  refine homeomorph_fixed_of_lines ((Finset.range (m + 2)).image fun i ↦ 2 * i) ?_ ?_ ?_
  · rw [Finset.card_image_of_injective _ hinj, Finset.card_range]
    obtain ⟨k, rfl⟩ := hm
    exact ⟨k + 1, by ring⟩
  · intro n hn
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hn
    have hi' := Finset.mem_range.mp hi
    rcases Nat.eq_zero_or_pos i with rfl | hp
    · rw [mul_zero, (pathConnectedSingularHomologyZeroEquiv (X := Space b) ℚ).finrank_eq,
        Module.finrank_self]
    · rcases (Nat.lt_succ_iff.mp hi').lt_or_eq with h | rfl
      · obtain ⟨e⟩ := homology_sum b ℚ (2 * i - 1) (by omega) (by omega)
        obtain ⟨e'⟩ := hc.2 i hp (by omega)
        rw [show 2 * i - 1 + 1 = 2 * i by omega] at e
        have := h1 (2 * i) (by omega) (by omega)
        let : Unique (SingularHomology ℚ M (2 * i)) := ⟨⟨0⟩, fun _ ↦ Subsingleton.elim _ _⟩
        rw [← e.finrank_eq, (LinearEquiv.prodUnique (R := ℚ)
          (M := SingularHomology ℚ (CP m) (2 * i))).finrank_eq, e'.finrank_eq,
          Module.finrank_self]
      · have := Module.finite_of_finrank_eq_succ h2
        have : Module.Finite ℚ (SingularHomology ℚ (Space b) (2 * m + 1 + 1)) :=
          finite_rational _
        exact (homology_top b).trans h2
  · intro n hn
    have hn' (i : ℕ) (hi : i < m + 2) : n ≠ 2 * i := fun h ↦
      hn (Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr hi, h.symm⟩)
    have hn0 := hn' 0 (by omega)
    by_cases h3 : n = 2 * m + 1
    · rw [h3]
      exact (homology_below b ℚ).mpr (h1 _ (by omega) (by omega))
    · have h4 : Odd n ∨ 2 * m < n := by
        rcases Nat.even_or_odd n with ⟨i, hi⟩ | h
        · have := hn' i
          omega
        · exact Or.inl h
      have h5 := hn' (m + 1) (by omega)
      obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' (show 1 ≤ n by omega)
      obtain ⟨e⟩ := homology_sum b ℚ n (by omega) h3
      have := hc.1 (n + 1) (by omega) h4
      have := h1 (n + 1) (by omega) (by omega)
      exact e.symm.toEquiv.subsingleton

end TopologyByExample.OpenProblems.Resolved.BlowUp
