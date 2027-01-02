/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Stars.CoarseCodes
public import TopologyByExample.Theorems.Transversal.Analytic

/-!
# The full dichotomy in the two tree spaces

The same analytic code works in both topologies. In each, the partial
dichotomy fails on the disjoint family of all stars.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.Alpha.TransversalStars

/-- Analytic convergence at the root gives the full dichotomy there. -/
theorem fullAt : FullAt root :=
  fullAt_of_analytic_supports fun f _ _ ↦ .inl (analytic_codes f)

/-- The Fréchet–Urysohn tree space satisfies the full dichotomy. -/
theorem full : FullTransversalDichotomy Point :=
  (full_iff_at isolated).mpr fullAt

namespace Coarse

/-- The same convergence family works for the coarser topology. -/
theorem fullAt : FullAt apex :=
  fullAt_of_analytic_supports fun f _ _ ↦ .inl (analytic_codes f)

/-- The tree space with Fσ open codes also satisfies the full dichotomy. -/
theorem full : FullTransversalDichotomy Loose :=
  (full_iff_at isolated).mpr fullAt

end Coarse

end TopologyByExample.Alpha.TransversalStars
