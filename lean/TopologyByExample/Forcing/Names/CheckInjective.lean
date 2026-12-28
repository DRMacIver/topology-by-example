/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Names.Valuation

/-!
# The canonical names of sets are different

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- Different sets have different canonical names. -/
theorem check_injective {o x y : ZFSet.{u}} (h : check o x = check o y) : x = y := by
  have h := congrArg (val {o}) h
  rwa [val_check rfl, val_check rfl] at h

end TopologyByExample.Forcing
