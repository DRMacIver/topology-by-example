/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.Access
public import TopologyByExample.Spaces.Mandelbrot.Cuts
import TopologyByExample.Spaces.Mandelbrot.LocalConnectivity

/-!
# External access on the real trace

Almost every real boundary parameter in the sense of a countable
exceptional set has exactly two accesses. The points between the tips
disconnect the two real ends, and triple accesses are countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

attribute [local instance] locallyConnectedSpace_mandelbrotSet

/-- Every real frontier parameter strictly between the endpoints is
reached by at least two distinct external rays. -/
theorem two_le_encard_parameterRays {t : ℝ} (ht : t ∈ Ioo (-2 : ℝ) (1 / 4))
    (hp : (t : ℂ) ∈ frontier mandelbrotSet) : 2 ≤ (parameterRays t).encard :=
  isExteriorChart_mandelbrotExteriorMap.two_le_encard isCompact_mandelbrotSet hp
    (not_isPreconnected_mandelbrotSet_sdiff_real ht hp)

/-- At all but countably many real boundary parameters exactly two rays land. -/
theorem countable_real_exceptions_parameterRays :
    {t : ℝ | (t : ℂ) ∈ frontier mandelbrotSet ∧ (parameterRays t).encard ≠ 2}.Countable := by
  have h := countable_triple_parameterRays.preimage Complex.ofReal_injective
  refine (h.insert (-2) |>.insert (1 / 4)).mono ?_
  rintro t ⟨ht, hn⟩
  obtain ⟨ha, hb⟩ := ofReal_mem_mandelbrotSet_iff.mp
    (isCompact_mandelbrotSet.isClosed.frontier_subset ht)
  rcases hb.eq_or_lt with he | hb
  · exact Or.inl he
  rcases ha.eq_or_lt with he | ha
  · exact Or.inr (Or.inl he.symm)
  exact Or.inr (Or.inr (lt_of_le_of_ne
    (two_le_encard_parameterRays ⟨ha, hb⟩ ht) hn.symm))

/-- Once two accesses are known, the puncture separates the set
into exactly two connected components. -/
theorem two_components_of_two_parameterRays
    {p : ℂ} (hp : p ∈ frontier mandelbrotSet) (ht : (parameterRays p).encard = 2) :
    (connectedComponentIn (mandelbrotSet \ {p}) '' (mandelbrotSet \ {p})).encard = 2 :=
  (encard_parameterRays hp).symm.trans ht

end TopologyByExample
