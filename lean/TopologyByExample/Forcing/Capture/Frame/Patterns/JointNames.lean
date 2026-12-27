/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.AbsoluteValue.Basic
public import Mathlib.Data.Rat.Floor
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Joint




/-!
# Names at a product generic

A name on either factor evaluates at that component after transport to
the product. These rules apply also to the names for the two filters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CapturePatterns

export Product (preimage_left preimage_right eval_left eval_right)

end TopologyByExample.Forcing.CapturePatterns
