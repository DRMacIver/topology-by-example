/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Theorems.KappaDowker

/-!
# TBE-OP-0019

The construction and proof are in `TopologyByExample.Theorems.KappaDowker`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0019

open TopologyByExample.KappaDowker

/-- **Atsuji–Rudin.** A normal `T₁` space whose product with every normal `T₁` space is normal is
discrete. -/
theorem proved : SetTheoreticFlagship.MoritaConjectureA :=
  fun X _ _ _ ↦ discrete_of_normal_products X

end TopologyByExample.OpenProblems.Solutions.TbeOp0019
