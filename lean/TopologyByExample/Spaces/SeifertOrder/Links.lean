/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.LinksBottom
public import TopologyByExample.Spaces.SeifertOrder.LinksEdges
public import TopologyByExample.Spaces.SeifertOrder.LinksFaces
public import TopologyByExample.Spaces.SeifertOrder.LinksTop
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Local duality for the eighty-point order

The incidence checks for the four levels can be performed independently.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

open Dual.LinkCheck

theorem links_checked : (List.range sphere.n).all checkLink = true := by
  have parts : List.range sphere.n = List.range 10 ++ List.range' 10 30 ++
      List.range' 40 30 ++ List.range' 70 10 := by decide +kernel
  rw [parts, List.all_append, List.all_append, List.all_append, bottom_links, edge_links,
    face_links, top_links]
  rfl

theorem links_resolved (x : sphere.Space) : Resolved x :=
  checkAt_sound rfl x (l := (links.getD x.val ([], [])).1) (r := (links.getD x.val ([], [])).2)
    (List.all_eq_true.mp links_checked x.val (List.mem_range.mpr x.lt))

assert_standard_axioms links_resolved

end TopologyByExample.FinitePoset.SmallOrders.Seifert
