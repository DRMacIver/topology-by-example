/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.TorsionLocalOrbits
public import TopologyByExample.OpenProblems.HomeomorphismProfiles

/-!
# Impossible profiles with infinitely many open orbits

All these profiles require a T₁ space with strong local homogeneity, a torsion
homeomorphism group and infinitely many orbits. The first three conditions contradict
the fourth independently of the remaining properties.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits

open HomeoGroups HomeomorphismProfiles

/-- TBE-OP-6567. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6567 : ¬ HomeomorphismProfile00001000000101001000000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6568. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6568 : ¬ HomeomorphismProfile00001000000101001100000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6569. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6569 : ¬ HomeomorphismProfile00001000000101101000000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6570. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6570 : ¬ HomeomorphismProfile00001000000101101100000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6575. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6575 : ¬ HomeomorphismProfile00001000000111001000000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6576. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6576 : ¬ HomeomorphismProfile00001000000111001100000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6577. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6577 : ¬ HomeomorphismProfile00001000000111101000000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6578. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6578 : ¬ HomeomorphismProfile00001000000111101100000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6597. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6597 : ¬ HomeomorphismProfile00001100000101001000000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6598. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6598 : ¬ HomeomorphismProfile00001100000101001100000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6599. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6599 : ¬ HomeomorphismProfile00001100000101101000000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6600. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6600 : ¬ HomeomorphismProfile00001100000101101100000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6603. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6603 : ¬ HomeomorphismProfile00001100000111001000000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6604. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6604 : ¬ HomeomorphismProfile00001100000111001100000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6605. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6605 : ¬ HomeomorphismProfile00001100000111101000000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

/-- TBE-OP-6606. Strong local homogeneity and torsion force finitely many orbits. -/
theorem op6606 : ¬ HomeomorphismProfile00001100000111101100000 := by
  rintro ⟨X, t, h₁, _, _, _, _, _, ht, _, _, hn, _, _, hs, _⟩
  exact hn finitelyManyOrbits_of_slh_torsion

end TopologyByExample.OpenProblems.Solutions.TorsionLocalOrbits
