/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Slices.Dispersion.Weak
import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.CWFixedCategory
import TopologyByExample.Theorems.CWFixedCategoryCylinder

/-!
# Fixed points on CW-complexes and their cylinders

A CW-complex with the fixed-point property is a nonempty Baire space.
The cylinder of the countable CW-star has the fixed-point property but
fails to be Fréchet–Urysohn.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-8531. A CW-complex with the fixed-point property cannot be meagre. -/
theorem not_curated100Frontier8531 : ¬ FrontierMined.Curated100Frontier8531 := by
  rintro ⟨X, _, hcw, hf, h⟩
  exact h CWComplexes.cw_fixedPointProperty_secondCategory

/-- TBE-OP-9076. The fixed-point property forces the Baire property on a CW-complex. -/
theorem not_curated100Frontier9076 : ¬ FrontierMined.Curated100Frontier9076 := by
  rintro ⟨X, _, hcw, hf, h⟩
  exact h CWComplexes.cw_fixedPointProperty_baire

/-- TBE-OP-10313. The countable CW-star times an interval is a CW-complex
with the fixed-point property which fails to be Fréchet–Urysohn. -/
theorem curated100Frontier10313 : FrontierMined.Curated100Frontier10313 := by
  have := CWStar.cwComplexSpace (ι := ℕ)
  have := CWManifolds.unitInterval_cwComplexSpace
  exact ⟨CountableStar × I, inferInstance, CWComplexes.prod_cwComplex_of_locallyCompact_right,
    PilotWeak.fixedPointProperty, CWStar.not_frechet_cylinder⟩

end TopologyByExample.OpenProblems.Resolved
