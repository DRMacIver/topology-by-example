/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer017
public import VaughtConjecture.Layer043

/-!
# `VaughtConjecture.Layer049`

DAG-level consolidated bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.BlockSuccessor
section _Consolidated_001

/-! # Successor stages and the next block

This arithmetic bridge is independent of terminal defects and occurrence supply.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight
open Value

/-- Successor block stages are next blocks. -/
theorem blockStage_succ_eq_nextBlock (ρ : Ordinal.{0}) :
    blockStage (ρ + 1) = (blockStage ρ).nextBlock := by
  apply Subtype.ext
  change blockLevel (ρ + 1) = blockLevel ρ + Ordinal.omega0
  have h := blockLevel_succ ρ
  rwa [Order.succ_eq_add_one] at h

end VaughtConjecture.Knight

end

end _Consolidated_001
