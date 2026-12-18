/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCircleLocal
public import TopologyByExample.Theorems.WeakNoCircle
public import TopologyByExample.Theorems.QuotientDimensionOne
import all TopologyByExample.Theorems.QuotientDimensionOne
import all TopologyByExample.Theorems.DendriteRecognition
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.HomologyPairs

/-!
# Small loops and finitely generated first homology

No normality hypothesis is required to detect arbitrarily small circles
by independent first homology classes. The same obstruction works in a
preregular space by passing to the Kolmogorov quotient.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [DimAtMostOneSpace X]

namespace DendriteCriteria

variable [WeakHausdorffSpace X]

/-- Finiteness over any nontrivial commutative coefficient ring suffices. -/
theorem weak_semiSimple (R : Type) [CommRing R] [Nontrivial R]
    (h : Module.Finite R (SingularHomology R X 1)) : LocalHomotopy.SemiSimple X :=
  semiSimple_of_weak_local_no_circle
    (PolishSpaces.weak_locally_no_circle_of_finite_first_homology R h)

/-- Finitely generated integral homology excludes small essential loops. -/
theorem weak_semiSimple_of_fg_homology [h : FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  weak_semiSimple ℤ (h.fg 1)

/-- Euler characteristic zero gives finite-dimensional first rational homology. -/
theorem weak_semiSimple_of_euler [h : EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X := by
  obtain ⟨_, _, hfg, _⟩ := h.out
  exact weak_semiSimple ℚ (hfg 1)

/-- In the path connected case use the abelianization of the fundamental group. -/
theorem weak_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : LocalHomotopy.SemiSimple X := by
  intro x
  have : Nonempty X := ⟨x⟩
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  exact weak_semiSimple ℤ PolishSpaces.fg_first_of_fg_pi x

end DendriteCriteria

namespace KolmogorovQuotient

variable [R1Space X]

/-- Detect semilocal simple connectivity in the Hausdorff quotient. -/
theorem r1_semiSimple (R : Type) [CommRing R] [Nontrivial R]
    (h : Module.Finite R (SingularHomology R X 1)) : LocalHomotopy.SemiSimple X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  have := quotient_weak (X := X)
  have := quotient_dim (X := X)
  exact DendriteCriteria.semiSimple_of_homotopyEquiv e
    (DendriteCriteria.weak_semiSimple R
      (Module.Finite.equiv (homotopyEquivSingularHomologyEquiv R e 1)))

/-- Finitely generated integral homology suffices in the preregular case. -/
theorem r1_semiSimple_of_fg_homology [h : FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  r1_semiSimple ℤ (h.fg 1)

/-- Euler characteristic zero suffices in the preregular case. -/
theorem r1_semiSimple_of_euler [h : EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X := by
  obtain ⟨_, _, hfg, _⟩ := h.out
  exact r1_semiSimple ℚ (hfg 1)

/-- Path connected preregular spaces with finitely generated fundamental group. -/
theorem r1_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : LocalHomotopy.SemiSimple X := by
  intro x
  have : Nonempty X := ⟨x⟩
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  exact r1_semiSimple ℤ PolishSpaces.fg_first_of_fg_pi x

end KolmogorovQuotient

end TopologyByExample
