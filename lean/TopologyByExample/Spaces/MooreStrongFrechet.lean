/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreRationalFan
public import TopologyByExample.Theorems.FrechetProductConverse
import TopologyByExample.Operators.FrechetSelectionProducts
import Mathlib.Topology.Separation.AlexandrovDiscrete

/-!
# Moore's L-space is strongly Fréchet–Urysohn

Taking a product with the rationals tests strong Fréchet–Urysohn selection.
The countable support argument for Moore's L-space gives the product side
of this test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

open OpenProblemFrontierSpaces

/-- The rationals suffice to test strong selection by a Fréchet–Urysohn product. -/
theorem StronglyFrechetUrysohn.iff_prod_rat {X : Type*} [TopologicalSpace X] :
    StronglyFrechetUrysohn X ↔ FrechetUrysohnSpace (X × ℚ) := by
  refine ⟨fun h ↦ h.prod.frechet, fun h ↦ (of_product_frechet h).resolve_right fun _ ↦ ?_⟩
  exact not_isOpen_singleton (0 : ℚ) (isOpen_discrete _)

/-- Moore's L-space admits strong Fréchet–Urysohn selection. -/
theorem MooreRationalFan.stronglyFrechetUrysohn : StronglyFrechetUrysohn MooreZfcLSpace :=
  StronglyFrechetUrysohn.iff_prod_rat.mpr MooreRationalFan.prod

end TopologyByExample
