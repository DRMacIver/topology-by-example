/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Spaces.ClosedDouble
import TopologyByExample.Spaces.MichaelLine
import TopologyByExample.Spaces.MooreSheets
import TopologyByExample.Theorems.HereditaryLayers

/-!
# Three subparacompactness questions

Three sheets over Moore's L-space give a Rothberger counterexample with Gδ
points. Doubling the rationals in the Michael line gives a paracompact
counterexample with a Gδ diagonal. Hereditary paracompactness together
with Gδ points suffices for subparacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Resolved.Subparacompact

/-- TBE-OP-11343. Rothberger selection and Gδ points do not imply subparacompactness. -/
public theorem rothberger : RankedTriple0400 :=
  ⟨ThreeSheets (PairedMoore.Copy false), inferInstance, ThreeSheets.moore_example⟩

/-- TBE-OP-11353. A paracompact space with a Gδ diagonal need not be subparacompact. -/
public theorem paracompact : RankedTriple0456 := by
  have hd : IsGδ (diagonal MichaelLine) := by
    have he : diagonal MichaelLine =
        Prod.map MichaelLine.toReal MichaelLine.toReal ⁻¹' diagonal ℝ := by
      ext ⟨x, y⟩
      exact MichaelLine.toReal.injective.eq_iff.symm
    rw [he]
    exact isClosed_diagonal.isGδ.preimage
      (MichaelLine.continuous_toReal.prodMap MichaelLine.continuous_toReal)
  have hc := MichaelLine.isClosed_rationals
  exact ⟨_, _, ClosedDouble.isGδ_diagonal hc hd, ClosedDouble.paracompactSpace hc, fun h ↦
    MichaelLine.not_isGδ_rationals (ClosedDouble.isGδ_of_subparacompactSpace hc h)⟩

/-- TBE-OP-11483. Hereditary paracompactness and Gδ points imply subparacompactness. -/
public theorem hereditary : ¬ RankedTriple0918 := by
  rintro ⟨X, t, hg, hp, hn⟩
  exact hn (HereditarilyParacompactSpace.subparacompact_of_gdelta_points hg)

end TopologyByExample.OpenProblems.Resolved.Subparacompact
