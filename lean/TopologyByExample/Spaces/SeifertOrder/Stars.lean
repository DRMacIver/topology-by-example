/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.StarSearchLow
public import TopologyByExample.Spaces.SeifertOrder.StarSearchFaces
public import TopologyByExample.Spaces.SeifertOrder.StarSearchSeventy
public import TopologyByExample.Spaces.SeifertOrder.StarSearchLast

/-!
# Incidence and connectivity in stars of the eighty-point order

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

open Dual.PairCheck Dual.LinkCheck

set_option maxRecDepth 10000 in
theorem sphere_covered : covered sphere = true := by decide +kernel

set_option maxRecDepth 10000 in
theorem sphere_stars : connected sphere 60 = true := by
  change (List.range sphere.n).all searchAt = true
  have parts : List.range sphere.n = List.range 40 ++ List.range' 40 30 ++
      List.range' 70 5 ++ List.range' 75 5 := by decide +kernel
  rw [parts, List.all_append, List.all_append, List.all_append, low_stars, face_stars,
    seventy_stars, last_stars]
  rfl

end TopologyByExample.FinitePoset.SmallOrders.Seifert
