/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanMartin
public import TopologyByExample.OpenProblems.Resolved.TransversalFanAdapter
public import TopologyByExample.Axioms.Independence.TransversalFanCertificate
public import TopologyByExample.OpenProblems.Opit1SetTheoretic

/-!
# A consistent counterexample for weakly uniform Moore spaces

In Model 8 the thinned transversal fan has a weakly uniform
basis but has no point-countable basis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TransversalFanMartinSolution

open Set Cardinal SetTheory TransversalFans Opit1SetTheoretic

/-- The negative consistency direction of TBE-OP-2964. -/
theorem op2964 (h : MartinsAxiomKappa ℵ₁ ∧ continuum.{0} = aleph 2) :
    ¬ ReedMooreWeaklyUniformBaseImpliesPointCountableBase := by
  obtain ⟨M, _, _, _, hw, _, hn, _⟩ := Data.martin_fan h.1 h.2
  exact fun hr ↦ hn (hr M.Space (CompactTraceAdapter.moore M.moore) ⟨M.basis, M.isBasis, hw⟩)

end TopologyByExample.OpenProblems.Resolved.TransversalFanMartinSolution
