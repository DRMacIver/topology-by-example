/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpFiniteImage.Fort
public import TopologyByExample.OpenProblems.Solutions.CpFiniteImage.DoubleJump
public import TopologyByExample.OpenProblems.Solutions.CpFiniteImage.OnePointLindelofSigma

/-!
# Noncosmic σ-compact images of pointwise function spaces

These examples answer Problems 4.11–4.13 and 4.15 of V. V. Tkachuk, *Condensations of
Cₚ(X) onto σ-compact spaces*, Applied General Topology 10 (2009), 39–48, p. 47.
The Eberlein, Corson and perfectly normal cases are also Problems 71–73 on p. 36 of
his survey *Sixteen years of Cₚ-theory*.

For an uncountable discrete set, the differences from the value at infinity on its one-point
compactification vanish cofinitely. On the double arrow, jumps across adjacent pairs have
the same property. In both cases, thresholding the differences gives a continuous map
onto the finite-support cube. This cube is σ-compact and has no countable network.

This file was written by Codex (OpenAI's GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

open FiniteCoordinates

/-- The Eberlein compact case of Tkachuk's question. -/
theorem TbeOp2326.disproved : ¬ TkachukCpVol4.EberleinCpSigmaCompactImageCosmic := not_eberlein

/-- The Corson compact case of the same question. -/
theorem TbeOp2769.disproved : ¬ TkachukCpVol4.CorsonCpSigmaCompactImageCosmic := not_corson

/-- Even the Lindelöf Σ hypothesis on the domain function space is insufficient. -/
theorem TbeOp2317.disproved :
    ¬ TkachukCpOpenProblems.LindelofSigmaCpSurjectionOntoSigmaCompactIsCosmic := by
  let D := WithDiscreteTopology ℝ
  have : Uncountable D := (WithTopology.equiv ℝ ⊥).uncountable_iff.mpr inferInstance
  obtain ⟨φ, hc, hs⟩ := fort_surjection D
  intro h
  exact no_network D (h (OnePoint D) (Y D) φ inferInstance
    (OnePointLindelofSigma.lindelofSigma_cp_onePoint D) inferInstance (sigmaCompact D) hc hs).2.2

/-- The perfectly normal compact case from the problem book. -/
theorem TbeOp1899.disproved :
    ¬ TkachukCpOpenProblems.PerfectlyNormalCompactCpSigmaCompactImageCountableNetwork :=
  not_perfect_countableNetwork

/-- The perfectly normal compact case from the survey. -/
theorem TbeOp3517.disproved : ¬ QagtPartQ2.TkachukPerfectlyNormalCompactCpOntoSigmaCompactCosmic :=
  not_perfect_cosmic

end TopologyByExample.OpenProblems.Solutions
