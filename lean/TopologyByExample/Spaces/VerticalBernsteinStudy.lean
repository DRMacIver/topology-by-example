/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinLocal
public import TopologyByExample.Spaces.VerticalBernsteinMembers
public import TopologyByExample.Spaces.VerticalBernsteinCountable

/-!
# Vertical Bernstein sections

The base controls both the category and the connectedness properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein

theorem countable_section_not_baire {X : Set V} {S : Set ℂ} (h : Bernstein X)
    (hc : S.Countable) (hd : Dense S) : ¬BaireSpace (sectionSet X S) :=
  mt (section_baire h).mp (countable_not_baire hc hd)

end TopologyByExample.VerticalBernstein
