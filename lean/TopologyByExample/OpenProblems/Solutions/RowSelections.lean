/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.Spaces.CofiniteRows

/-!
# Two separations for selections on compact covers

Both follow from the fan with cofinite rows described in
`notes/theorem-families/family-covers.md`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

open CofiniteRows

/-- TBE-OP-11274. A compactly coherent k-Menger space failing k-Rothberger. -/
theorem cofiniteRowsSelection : FrontierMined.RankedTriple0061 :=
  ⟨Fan, inferInstance, strategic.selection, not_kRothberger, inferInstance⟩

/-- TBE-OP-11277. The same fan separates the two strategic properties. -/
theorem cofiniteRowsStrategic : FrontierMined.RankedTriple0079 :=
  ⟨Fan, inferInstance, inferInstance, strategic, fun h ↦ not_kRothberger h.selection⟩

end TopologyByExample.OpenProblems.Resolved
