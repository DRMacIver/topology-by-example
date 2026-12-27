/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.AbsoluteValue.Basic
public import Mathlib.Data.Rat.Floor
public import TopologyByExample.Forcing.Boolean.Product.Extension
public import TopologyByExample.Forcing.Capture.Frame.Patterns.NoNew




/-!
# Products of generic filters

A product of filters is generic exactly when the first filter is generic
and the second is generic over the first extension. Both descriptions
give the same extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

export Product (joint mem_joint joint_filter joint_generic second_generic joint_extension)

end TopologyByExample.Forcing.CapturePatterns
