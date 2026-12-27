/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreHomotopy.Signs
public import TopologyByExample.Slices.FiniteT0.BundlePart02
import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import TopologyByExample.Theorems.FiniteCovers

/-!
# Recording the signs of finite spaces

The rational Euler number of a finite T₀ space can be computed by
alternating chain counts. Finite generation of both the fundamental
groups and total integral homology is automatic. A finite aspherical
space also has torsion-free fundamental groups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreHomotopy

open TopologicalSpace
open scoped Function

open IndependentProjection FiniteT0

variable {X : Type} [TopologicalSpace X] [Finite X]

/-- Alternating chain counts give the rational Euler characteristic with its value. -/
theorem finite_euler (X : Type) [TopologicalSpace X] [Finite X] [T0Space X] :
    HasEuler X (eulerNumber X) :=
  ⟨Nat.card X, singularHomology_subsingleton_of_card_le ℚ, moduleFinite_ratHomology,
    ratEulerSum_card_eq_eulerNumber X⟩

/-- The two finite generation conditions on a finite space require no further hypotheses. -/
theorem finite_signs {a t u q : Bool} {m : ℤ} (ha : AsphericalSpace X ↔ a = true)
    (hg : TorsionFreeFundamentalGroupSpace X ↔ t = true)
    (ht : TorsionFreeHomologySpace X ↔ u = true) (hq : TrivialFirstHomologySpace X ↔ q = true)
    (he : HasEuler X m) : Signs X a true t true u q m :=
  ⟨ha, iff_of_true AlexandrovLoops.finiteFG rfl, hg,
    iff_of_true (FiniteOpens.fgHomology inferInstance) rfl, ht, hq, he⟩

/-- In a finite aspherical model only the integral homology and the Euler value
remain to be specified. -/
theorem finite_aspherical {u q : Bool} {m : ℤ} [T0Space X] (ha : AsphericalSpace X)
    (ht : TorsionFreeHomologySpace X ↔ u = true) (hq : TrivialFirstHomologySpace X ↔ q = true)
    (he : HasEuler X m) : Signs X true true true true u q m :=
  finite_signs (iff_of_true ha rfl)
    (iff_of_true FinitePoset.torsionFreeFundamentalGroupSpace_of_aspherical rfl) ht hq he

end TopologyByExample.CoreHomotopy
