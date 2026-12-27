/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.Spaces.RationalDispersion.Example

/-!
# Grispolakis's question on dispersion points and rational continua

The negative answer is due to D. S. Lipham, Dispersion points and
rational curves (Proc. Amer. Math. Soc. 148 (2020), Example 1,
arXiv:1904.04463v8). This version uses separate jump columns instead
of a tiling and proves the rational compactification assertion directly.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RationalDispersion

open TopologyByExample.RationalDispersion

/-- TBE-OP-2885. -/
theorem refuted :
    ¬ HoustonAndNadlerContinua.GrispolakisNoBiconnectedDispersionInRationalContinuum := by
  obtain ⟨X, Y, _, _, p, e, hn, hx, hp, he, _, hy, hc, hk, ht, hm, hs⟩ :=
    exists_rational_dispersion
  exact fun h ↦ h X Y
    ⟨hn, hx, fun _ _ ha hb hd _ ↦ dispersion_biconnected p hp ha hb hd⟩
    ⟨p, hn, hx, hp⟩ ⟨⟨⟨hy, hc, hk, ht⟩, hm⟩, hs⟩ ⟨e, he⟩

end TopologyByExample.OpenProblems.Solutions.RationalDispersion
