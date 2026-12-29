/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcAvoidance.Axis
public import TopologyByExample.Theorems.FixedPointMoveOffFlats
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Small disjunction in three or more dimensions

Combining the separate treatment of pairs of chart lines in three
dimensions with the mixed projection argument gives disjunction for
all pairs of finite unions of affine flats
whose dimensions sum to less than the ambient dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.ArcAvoidance

variable {X : Type} [MetricSpace X] {k l m : ℕ}

/-- Disjunction of finite families of chart lines in dimension three. -/
theorem lines : FlatDisjunction X 3 1 1 := by
  intro e f he hf K L hk hl hK hL O ho hs ε hε
  have h : SeparablePair (e '' K) (f '' L) := by
    apply onLines he hk hK (hl.image hf.continuous)
    intro A ha hA
    apply SeparablePair.symm
    apply onLines hf hl hL ha
    exact fun _ hb hB ↦ hB.separablePair hb ha hA
  have ht := h (.refl X) (.refl X) ho
  simpa using ht (by simpa using hs) hε

private theorem smaller (hkl : k ≤ l) (hd : k + l < 3) :
    FlatDisjunction X 3 k l := by
  refine FlatDisjunction.of_lines hd (by omega) ?_
  intro h
  obtain rfl : l = 1 := by omega
  exact lines

/-- Compact subsets of finite unions of affine flats in two arbitrary
charts can be separated by a small isotopy whenever the sum of dimensions
is less than the chart dimension, in dimensions at least three. -/
theorem move_off_flats_of_three (hm : 3 ≤ m) (hd : k + l < m) :
    FlatDisjunction X m k l := by
  rcases hm.eq_or_lt with rfl | h
  · rcases le_total k l with h | h
    · exact smaller h hd
    exact FlatDisjunction.symm (smaller h (by omega))
  intro e f he hf K L hk hl hK hL O ho hs ε hε
  exact move_off_flats h hd he hf hk hl hK hL ho hs hε

assert_standard_axioms lines
assert_standard_axioms move_off_flats_of_three

end TopologyByExample.FixedPointIndex.ArcAvoidance
