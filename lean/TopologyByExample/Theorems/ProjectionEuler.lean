/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BinaryHomology
import all TopologyByExample.Theorems.BinaryHomology

/-!
# Euler characteristic in disjoint sums

The alternating sum has a unique integer value once the rational homology
is finite-dimensional in every degree and eventually vanishes. This lets
one prescribe the Euler characteristic of a sum by choosing an appropriate
extra summand. Doubling a space preserves and reflects vanishing even when
no finiteness assumption has been made on its homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.CWComplexes

namespace TopologyByExample.IndependentProjection

universe u

/-- Only finitely many rational homology groups are nonzero and each is finite-dimensional. -/
@[expose] def FiniteRationalHomology (X : Type u) [TopologicalSpace X] : Prop :=
  (∃ N : ℕ, ∀ n : ℕ, N ≤ n → Subsingleton (SingularHomology ℚ X n)) ∧
    ∀ n, Module.Finite ℚ (SingularHomology ℚ X n)

/-- The rational Euler characteristic exists and equals the specified integer. -/
@[expose] def HasEuler (X : Type u) [TopologicalSpace X] (z : ℤ) : Prop :=
  ∃ N : ℕ, (∀ n : ℕ, N ≤ n → Subsingleton (SingularHomology ℚ X n)) ∧
    (∀ n, Module.Finite ℚ (SingularHomology ℚ X n)) ∧
    (∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ X n) : ℤ)) = z

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {a b z : ℤ}

/-- At zero the definition agrees with the Euler characteristic property. -/
theorem hasEuler_zero_iff : HasEuler X 0 ↔ EulerCharacteristicZeroSpace X :=
  ⟨fun h ↦ ⟨h⟩, fun h ↦ h.out⟩

/-- An Euler characteristic exists precisely for spaces with finite total rational homology. -/
theorem exists_hasEuler_iff : (∃ z, HasEuler X z) ↔ FiniteRationalHomology X := by
  constructor
  · rintro ⟨_, N, hN, hf, _⟩
    exact ⟨⟨N, hN⟩, hf⟩
  · rintro ⟨⟨N, hN⟩, hf⟩
    exact ⟨_, N, hN, hf, rfl⟩

private theorem HasEuler.eventually (h : HasEuler X z) :
    ∀ᶠ N in Filter.atTop, (∀ n, N ≤ n → Subsingleton (SingularHomology ℚ X n)) ∧
      (∀ n, Module.Finite ℚ (SingularHomology ℚ X n)) ∧ chi X N = z := by
  obtain ⟨M, hM, hf, he⟩ := h
  filter_upwards [Filter.eventually_ge_atTop M] with N hN
  refine ⟨fun n hn ↦ hM n (hN.trans hn), hf, ?_⟩
  unfold chi
  rw [← Finset.sum_subset (Finset.range_mono hN) ?_]
  · exact he
  · intro i _ hi
    have := hM i (le_of_not_gt (mt Finset.mem_range.mpr hi))
    simp [Module.finrank_zero_of_subsingleton]

/-- The bound used in computing the alternating sum does not affect the result. -/
theorem HasEuler.unique (ha : HasEuler X a) (hb : HasEuler X b) : a = b := by
  obtain ⟨_, ⟨_, _, ea⟩, _, _, eb⟩ := (ha.eventually.and hb.eventually).exists
  exact ea.symm.trans eb

/-- An Euler characteristic on each side gives their sum as the Euler characteristic. -/
theorem HasEuler.sum (hx : HasEuler X a) (hy : HasEuler Y b) : HasEuler (X ⊕ Y) (a + b) := by
  obtain ⟨N, ⟨hN, hfx, ex⟩, hM, hfy, ey⟩ := (hx.eventually.and hy.eventually).exists
  refine ⟨N, fun n hn ↦ (sub_sum_iff ℚ n).mpr ⟨hN n hn, hM n hn⟩,
    fun n ↦ (fg_sum_iff ℚ n).mpr ⟨hfx n, hfy n⟩, ?_⟩
  change chi (X ⊕ Y) N = a + b
  rw [chi_sum N hfx hfy, ex, ey]

/-- Each summand must itself have an Euler characteristic whenever the sum has one. -/
theorem sum_hasEuler_iff :
    HasEuler (X ⊕ Y) z ↔ ∃ a b, HasEuler X a ∧ HasEuler Y b ∧ a + b = z := by
  constructor
  · rintro ⟨N, hN, hf, he⟩
    have hx (n) := ((fg_sum_iff ℚ n).mp (hf n)).1
    have hy (n) := ((fg_sum_iff ℚ n).mp (hf n)).2
    refine ⟨chi X N, chi Y N, ⟨N, fun n hn ↦ ((sub_sum_iff ℚ n).mp (hN n hn)).1, hx, rfl⟩,
      ⟨N, fun n hn ↦ ((sub_sum_iff ℚ n).mp (hN n hn)).2, hy, rfl⟩, ?_⟩
    exact (chi_sum N hx hy).symm.trans he
  · rintro ⟨_, _, hx, hy, rfl⟩
    exact hx.sum hy

/-- Finiteness of total rational homology is preserved and reflected by disjoint sums. -/
theorem sum_finiteRationalHomology_iff :
    FiniteRationalHomology (X ⊕ Y) ↔ FiniteRationalHomology X ∧ FiniteRationalHomology Y := by
  rw [← exists_hasEuler_iff, ← exists_hasEuler_iff, ← exists_hasEuler_iff]
  constructor
  · rintro ⟨_, h⟩
    obtain ⟨a, b, hx, hy, _⟩ := sum_hasEuler_iff.mp h
    exact ⟨⟨a, hx⟩, ⟨b, hy⟩⟩
  · rintro ⟨⟨_, hx⟩, ⟨_, hy⟩⟩
    exact ⟨_, hx.sum hy⟩

/-- No choice of first summand can make the Euler characteristic vanish if
the second summand has infinite total rational homology. -/
theorem not_euler_sum (hy : ¬ FiniteRationalHomology Y) :
    ¬ EulerCharacteristicZeroSpace (X ⊕ Y) := by
  intro h
  have ht := exists_hasEuler_iff.mp ⟨0, hasEuler_zero_iff.mpr h⟩
  exact hy (sum_finiteRationalHomology_iff.mp ht).2

/-- Taking two copies does not change whether the Euler characteristic vanishes. -/
theorem euler_double_iff (X : Type u) [TopologicalSpace X] :
    EulerCharacteristicZeroSpace (X ⊕ X) ↔ EulerCharacteristicZeroSpace X := by
  refine ⟨fun h ↦ ?_, fun h ↦ sum_eulerZero h h⟩
  obtain ⟨a, b, ha, hb, hab⟩ := sum_hasEuler_iff.mp (hasEuler_zero_iff.mpr h)
  have := ha.unique hb
  have eq : a = 0 := by omega
  exact hasEuler_zero_iff.mp (eq ▸ ha)

variable {P : ∀ M : Type u, TopologicalSpace M → Prop}
  (markers : ∀ z : ℤ, ∃ (M : Type u) (t : TopologicalSpace M), P M t ∧ HasEuler M z)

include markers

/-- If the marker property allows every integer as Euler characteristic, one
can choose a marker producing any prescribed total. -/
theorem exists_euler_sum (hX : FiniteRationalHomology X) (z : ℤ) :
    ∃ (M : Type u) (t : TopologicalSpace M), P M t ∧ HasEuler (M ⊕ X) z := by
  obtain ⟨a, ha⟩ := exists_hasEuler_iff.mpr hX
  obtain ⟨M, t, hp, hm⟩ := markers (z - a)
  exact ⟨M, t, hp, by simpa using hm.sum ha⟩

/-- The marker can force either truth value of vanishing Euler characteristic.
Only requesting vanishing requires finite total rational homology of the input. -/
theorem exists_euler_sum_iff (Q : Prop) (hX : Q → FiniteRationalHomology X) :
    ∃ (M : Type u) (t : TopologicalSpace M), P M t ∧
      (EulerCharacteristicZeroSpace (M ⊕ X) ↔ Q) := by
  by_cases hq : Q
  · obtain ⟨M, t, hp, hm⟩ := exists_euler_sum markers (hX hq) 0
    exact ⟨M, t, hp, fun _ ↦ hq, fun _ ↦ hasEuler_zero_iff.mp hm⟩
  by_cases hf : FiniteRationalHomology X
  · obtain ⟨M, t, hp, hm⟩ := exists_euler_sum markers hf 1
    refine ⟨M, t, hp, fun he ↦ ?_, fun h ↦ (hq h).elim⟩
    exact (one_ne_zero (hm.unique (hasEuler_zero_iff.mpr he))).elim
  obtain ⟨M, t, hp, _⟩ := markers 0
  exact ⟨M, t, hp, fun he ↦ (not_euler_sum hf he).elim, fun h ↦ (hq h).elim⟩

end TopologyByExample.IndependentProjection
