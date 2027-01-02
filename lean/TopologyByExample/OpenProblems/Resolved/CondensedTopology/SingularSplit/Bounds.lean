/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Combine
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.MemoryBuild
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LowerSystem
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.EmbedSystem
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An iteration for singular open splitting

The upper bound uses the sequence of products on the full alphabet. For the
lower bound, completeness of the restrictions to individual rows follows by
induction from the supply of reals with all the labels active at that row.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V}


open SplitOrder.Embed Supported

/-- Sufficiency of the supply condition in the smaller extensions. -/
theorem model_of_supply (M : CTM.{u})
    (h : ∀ D : Memory M.carrier, ∀ J : MainSystem D, ∀ k, ∀ hk : k ∈ D.I,
      ∀ K : SmallSystem hk, ∀ β ∈ aleph1In M.carrier, β ≠ ∅ → SupplyAt J K β) :
    ∃ N : CTM.{u}, HasSplitModel N.carrier := by
  let D := Memory.build M.carrier
  obtain ⟨J⟩ := exists_system D D.memI D.memL
  let K : ∀ k, ∀ hk : k ∈ D.I, SmallSystem hk := fun k hk ↦
    Classical.choice (exists_system D (own_mem hk) (D.active_mem hk))
  have hfull (k) (hk : k ∈ D.I) := full_of_supply J (K k hk) (h D J k hk (K k hk))
  have hb := Lower.scheduled_system J K (fun k hk α hα ↦ hfull k hk α hα hα hα)
  exact (combine J hb).exists_model

assert_standard_axioms model_of_supply

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
