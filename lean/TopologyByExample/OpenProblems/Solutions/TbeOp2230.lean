/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2230.Construction

/-!
# TBE-OP-2230: finite-valued usc images of `LΣ(≤ ω)`-spaces

We prove `disproved : ¬ Opit2Ch01To17.OkunevLSigmaOmegaFiniteValuedUscImage`, a negative answer to
Question 7.5 of W. Kubiś, O. Okunev and P. J. Szeptycki, "On some classes of Lindelöf Σ-spaces",
Topology Appl. 153 (2006), recorded as Problem 13 of Okunev's chapter of *Open Problems in Topology
II*: the image of an `LΣ(≤ ω)`-space under a finite-valued upper semicontinuous map need not be an
`LΣ(≤ ω)`-space. The witness (`TbeOp2230.Construction`) is a pair of compact Hausdorff spaces
`Xsp`, `Ysp` with a map `Φ` from `Xsp` onto `Ysp` whose values have at most two points.

No published source recording this answer was found; the argument is the agents' own, adapting
the space of Example A of A. Avilés and M. Krupski (arXiv:2307.05271, a negative answer to the
neighbouring Question 7.6), and may well be known.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2230

open TopologyByExample.OpenProblems.Opit2Ch01To17

/-- The image of an `LΣ(≤ ω)`-space under a finite-valued upper semicontinuous map need not be an
`LΣ(≤ ω)`-space. -/
theorem disproved : ¬ OkunevLSigmaOmegaFiniteValuedUscImage := fun h =>
  not_lSigma_Y (h Xsp Ysp inferInstance inferInstance lSigma_X ⟨Φ, iUnion_Φ, Φ_finite, Φ_usc⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp2230
