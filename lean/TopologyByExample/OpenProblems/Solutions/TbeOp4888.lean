/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.Spaces.T1CoreCompactCopies

/-!
# TBE-OP-4888: a core-compact T₁ space that is not locally compact

We prove `proved : NonHausdorffFrontierT1CoreCompactNotLocallyCompact`: there is a core-compact
T₁ space that is not locally compact (every neighbourhood of a point contains a compact
neighbourhood).

The witness replaces each point of the Hofmann–Lawson space `HofmannLawsonSpace` (core-compact,
not locally compact; already in the library) by countably many copies. On `X × ℕ` the basic open
sets are `π⁻¹' U \ F` for `U` open in `X` and `F` finite, where `π` is the first projection.

* Removing a single point from the whole space is a basic open set, so the space is T₁.
* Since fibres are infinite, `π (π⁻¹' U \ F) = U`; hence `π` is an open quotient map, and local
  compactness would descend along it to `X`.
* If `V ≪ U` in `X`, then `π⁻¹' V \ F ≪ π⁻¹' U \ F`: for an open cover of `π⁻¹' U \ F`, the open
  sets `A` of `X` such that some member of the cover contains all but finitely many points of
  `π⁻¹' A` cover `U`; finitely many of them cover `V`, and the finitely many points of
  `π⁻¹' V \ F` that the chosen members miss are covered one at a time.

Since every T₁ space is a monotone convergence space and a T_D space, the same witness settles
TBE-OP-4882 and TBE-OP-4884.

The construction and its formal proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked
by Claude agents and by Lean.
The agents know of no published source recording this example; it is not claimed to be
new (it may well be known).

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4888

/-- There is a core-compact T₁ space that is not locally compact: countably many copies of each
point of the Hofmann–Lawson space, with basic open sets the preimages of open sets minus finite
sets. -/
public theorem proved : FrontierMined.NonHausdorffFrontierT1CoreCompactNotLocallyCompact :=
  ⟨Copies HofmannLawsonSpace, inferInstance, inferInstance,
    not_locallyCompactSpace_copies_hofmannLawson,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4888
