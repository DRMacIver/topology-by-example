/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart04

/-!
# A ten-point finite order with the fixed-point property

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.TenSphere

open MapSearch

/-- The finite order from the ten-point census, given by its principal lower sets. -/
def order : Code :=
  ⟨[1, 2, 4, 11, 19, 37, 70, 155, 367, 631], by decide +kernel⟩

/-- The arcs of the Hasse diagram, with the principal sets packed in ten-bit blocks. -/
def search : Problem where
  n := 10
  downs := 781584023637320918088785332225
  ups := 634134937199795631105539795897
  edges := [(0, 3), (1, 3), (0, 4), (1, 4), (0, 5), (2, 5), (1, 6), (2, 6),
    (3, 7), (4, 7), (3, 8), (5, 8), (6, 8), (4, 9), (5, 9), (6, 9)]
  strict := false
  accepted := []
  fuel := 64

theorem matches_order : search.Matches order = true := by decide +kernel

/-- All monotone endomorphisms have a fixed point. -/
theorem order_fpp : OrderFixedPointProperty order.Space :=
  Code.orderFixedPointProperty_of_run matches_order
    (tokens := [2, 0, 1, 2, 1, 0, 0, 0, 0]) (by decide +kernel) rfl rfl

/-- All continuous endomorphisms have a fixed point. -/
theorem fpp : FixedPointProperty order.Space :=
  fixedPointProperty_iff.mpr order_fpp

end TopologyByExample.FinitePoset.TenSphere
