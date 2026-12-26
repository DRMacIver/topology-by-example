/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Spaces.CofiniteLineProperties
import TopologyByExample.Spaces.CofiniteLineHomology
import TopologyByExample.Operators.CofinitePointGames

/-!
# Compact Hausdorff tests, selection and paths

Two cofinite points over countably many lines give further witnesses for
TBE-OP-11376 and TBE-OP-11481. The recorded solutions use a single
cofinite point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.CofiniteLineSolutions

/-- TBE-OP-11376. A strategically Rothberger k₃-space with nonconstant paths. -/
theorem op11376 : FrontierMined.RankedTriple0541 :=
  ⟨CofiniteLineSums.Space ℕ, inferInstance, CofiniteLineSums.kThree,
    CofinitePoint.strategicallyRothberger, CofiniteLineSums.not_totallyPathDisconnected⟩

/-- TBE-OP-11481. A Rothberger k₃-space with nonzero first integral homology. -/
theorem op11481 : FrontierMined.RankedTriple0902 :=
  ⟨CofiniteLineSums.Space ℕ, inferInstance, CofiniteLineSums.kThree,
    CofinitePoint.strategicallyRothberger.selection, CofiniteLineSums.not_trivial⟩

end TopologyByExample.OpenProblems.Resolved.CofiniteLineSolutions
