/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveHomology
public import TopologyByExample.Theorems.DispersionCompactFactor
import all TopologyByExample.Theorems.QuotientDimensionOne
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.HomologyPairs

/-!
# Homology with a countable dispersion set and passage to the Kolmogorov quotient

Unique sequential limits give the compact test for countable dispersion.
Preregular spaces admit Hausdorff models through their Kolmogorov quotients.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CurveHomology

variable [UniqueSequentialLimitsSpace X] [HasCountableDispersionSet X]

/-- The quotient by coincidences gives the compact test under countable dispersion. -/
theorem dispersion_test : CompactTest X := by
  intro A _ _ _ _ f
  obtain ⟨K, t, _, ht, hd, g, i, -, he⟩ := DispersionCompact.factor f
  exact ⟨K, t, ht, hd, g, i, he⟩

/-- A countable dispersion set and unique sequential limits give torsion-free homology. -/
theorem dispersion_torsionFree : TorsionFreeHomologySpace X :=
  (of_compact_test (X := X) dispersion_test).1

/-- With a countable dispersion set and unique sequential limits the higher groups vanish. -/
theorem dispersion_higher (n : ℕ) : Subsingleton (SingularHomology ℤ X (n + 2)) :=
  (of_compact_test (X := X) dispersion_test).2 n

end CurveHomology

namespace KolmogorovQuotient

/-- Identifying indistinguishable points preserves and reflects torsion-free homology. -/
theorem torsionFreeHomologySpace_iff :
    TorsionFreeHomologySpace (SeparationQuotient X) ↔ TorsionFreeHomologySpace X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  exact (CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv e).symm

private theorem descend (h : CurveHomology.Conclusion (SeparationQuotient X)) :
    CurveHomology.Conclusion X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  refine ⟨torsionFreeHomologySpace_iff.mp h.1, fun n ↦ ?_⟩
  have := h.2 n
  exact (homotopyEquivSingularHomologyEquiv ℤ e (n + 2)).toEquiv.subsingleton

variable [R1Space X]

/-- Integral homology in dimension at most one for preregular spaces. -/
theorem r1_curve [DimAtMostOneSpace X] : CurveHomology.Conclusion X := by
  have := quotient_weak (X := X)
  have := quotient_dim (X := X)
  exact descend (CurveHomology.of_compact_test CurveHomology.weak_test)

/-- Preregular spaces of dimension at most one have torsion-free homology. -/
theorem r1_curve_torsionFree [DimAtMostOneSpace X] : TorsionFreeHomologySpace X :=
  (r1_curve (X := X)).1

/-- Integral homology of a preregular space with a countable dispersion set. -/
theorem r1_dispersion [HasCountableDispersionSet X] : CurveHomology.Conclusion X := by
  have : UniqueSequentialLimitsSpace (SeparationQuotient X) :=
    ⟨fun ha hb ↦ tendsto_nhds_unique ha hb⟩
  have := hasCountableDispersionSet_of (X := X)
  exact descend (CurveHomology.of_compact_test CurveHomology.dispersion_test)

/-- Preregular spaces with a countable dispersion set have torsion-free homology. -/
theorem r1_dispersion_torsionFree [HasCountableDispersionSet X] : TorsionFreeHomologySpace X :=
  (r1_dispersion (X := X)).1

end KolmogorovQuotient

end TopologyByExample
