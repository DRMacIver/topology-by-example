/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Spaces.Minc.Example

/-!
# A locally connected separator of three-space with the fixed-point property

This is the negative answer to TBE-OP-3373, due to Minc (1980).

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions

/-- Local connectedness of a compact separator of three-space does not force
a fixed-point-free self-map. -/
theorem not_rudinG7BorsukLocallyConnectedSeparatingR3NoFpp :
    ¬ PearlTopologyProceedings2.RudinG7BorsukLocallyConnectedSeparatingR3NoFpp := by
  intro h
  obtain ⟨A, hc, hl, hs, hf⟩ := Minc.exists_separator
  exact h A hc hl hs hf.out

end TopologyByExample.OpenProblems.Solutions
