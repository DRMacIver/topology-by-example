/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanDetection
public import TopologyByExample.Theorems.FieldTests

/-!
# Integral homology near the ambient dimension

Combine detection on punctured spaces with the prime-field and
rational tests. The first potentially nonzero homology below the
vanishing range is torsion-free.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {U : Set E} {m : ℕ}

/-- An open set in dimension `d ≥ 2` has no integral homology in degrees at least `d`. -/
theorem integralHomology_open_higher
    (hd : 2 ≤ Module.finrank ℝ E) (ho : IsOpen U) (hm : Module.finrank ℝ E ≤ m) :
    Subsingleton (SingularHomology ℤ U m) := by
  refine singularHomology_subsingleton_of_fields (by omega)
    (singularHomology_open_higher ℚ hd ho hm) fun p hp ↦ ?_
  have : Fact p.Prime := ⟨hp⟩
  exact singularHomology_open_higher (ZMod p) hd ho (by omega)

/-- An open set in dimension `d ≥ 2` has torsion-free homology in degree `d - 1`. -/
theorem integralHomology_open_torsionFree
    (hd : 2 ≤ Module.finrank ℝ E) (ho : IsOpen U) (hm : Module.finrank ℝ E ≤ m + 1)
    (x : SingularHomology ℤ U m) (k : ℕ) (hk : k ≠ 0) (hx : k • x = 0) : x = 0 := by
  refine homology_torsionFree_of_prime_fields (fun p hp ↦ ?_) x k hk hx
  have : Fact p.Prime := ⟨hp⟩
  exact singularHomology_open_higher (ZMod p) hd ho hm

/-- When all complementary components are unbounded, integral homology
vanishes from one below the ambient dimension up. -/
theorem integralHomology_open_of_unbounded_components
    (hd : 2 ≤ Module.finrank ℝ E) (ho : IsOpen U)
    (hu : ∀ p ∉ U, ¬ Bornology.IsBounded (connectedComponentIn Uᶜ p))
    (hm : Module.finrank ℝ E ≤ m + 1) : Subsingleton (SingularHomology ℤ U m) := by
  refine singularHomology_subsingleton_of_fields (by omega)
    (singularHomology_open_of_unbounded_components ℚ hd ho hu hm) fun p hp ↦ ?_
  have : Fact p.Prime := ⟨hp⟩
  exact singularHomology_open_of_unbounded_components (ZMod p) hd ho hu (by omega)

/-- When all complementary components are unbounded, integral homology
is torsion-free two degrees below the ambient dimension. -/
theorem integralHomology_open_torsionFree_of_unbounded_components
    (hd : 2 ≤ Module.finrank ℝ E) (ho : IsOpen U)
    (hu : ∀ p ∉ U, ¬ Bornology.IsBounded (connectedComponentIn Uᶜ p))
    (hm : Module.finrank ℝ E ≤ m + 2)
    (x : SingularHomology ℤ U m) (k : ℕ) (hk : k ≠ 0) (hx : k • x = 0) : x = 0 := by
  refine homology_torsionFree_of_prime_fields (fun p hp ↦ ?_) x k hk hx
  have : Fact p.Prime := ⟨hp⟩
  exact singularHomology_open_of_unbounded_components (ZMod p) hd ho hu hm

end TopologyByExample
