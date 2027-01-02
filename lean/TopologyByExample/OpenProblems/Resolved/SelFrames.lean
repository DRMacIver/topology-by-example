/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RichTrees
public import TopologyByExample.Theorems.RichTrees.Fusion

/-!
# Finite frames in rich trees

The construction of finite frames and their fusion is now in
`TopologyByExample.Theorems.RichTrees.Frames` and `TopologyByExample.Theorems.RichTrees.Fusion`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.RichTrees

export TopologyByExample.RichTrees (Frame)

namespace Frame

export TopologyByExample.RichTrees.Frame
  (kids child sub nodes Fits dull HasGood Ext lim Chain IsGood fusion countable_frame)

end Frame

end TopologyByExample.OpenProblems.Resolved.RichTrees
