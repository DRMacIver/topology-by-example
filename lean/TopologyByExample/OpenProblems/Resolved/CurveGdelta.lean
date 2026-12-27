/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Theorems.CurveGdelta
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Two obstructions in covering dimension one with Gδ points

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-11339. The higher homotopy groups of such a space vanish. -/
theorem no_nonaspherical_curve_gdelta : ¬ FrontierMined.RankedTriple0383 := by
  rintro ⟨X, t, hn, hd, hg⟩
  exact hn (CurveGdelta.aspherical hg)

/-- TBE-OP-11500. All integral homology groups of such a space are torsion-free. -/
theorem no_torsion_homology_curve_gdelta : ¬ FrontierMined.RankedTriple0998 := by
  rintro ⟨X, t, hd, hg, hn⟩
  exact hn (CurveGdelta.homology_torsionFree hg)

assert_standard_axioms no_nonaspherical_curve_gdelta
assert_standard_axioms no_torsion_homology_curve_gdelta

end TopologyByExample.OpenProblems.Resolved
