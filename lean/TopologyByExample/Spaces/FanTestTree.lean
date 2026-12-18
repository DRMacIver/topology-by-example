/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FanTestsConnected
public import TopologyByExample.Spaces.FanTestsCover
public import TopologyByExample.Spaces.FanTestsLabels
public import TopologyByExample.Spaces.FanTestsSize

/-!
# The fan test tree

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section
namespace TopologyByExample.FanTests.Tree

instance : BiconnectedSpace Tree := biconnected inferInstance

/-- Two levels of tests witness failure of the Fréchet–Urysohn property. -/
theorem not_frechetUrysohn : ¬FrechetUrysohnSpace Tree := not_frechet inferInstance

end TopologyByExample.FanTests.Tree
