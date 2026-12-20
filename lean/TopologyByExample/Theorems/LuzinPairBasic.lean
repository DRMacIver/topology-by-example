/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinSets

/-!
# Eventual avoidance of meagre sets in all finite powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.LuzinPair

/-- Every residual set eventually contains all tuples taken in
strictly increasing order from the sequence. -/
@[expose] def TailGeneric {X : Type} [TopologicalSpace X] (x : OmegaOne → X) : Prop :=
  ∀ n : ℕ, ∀ U ∈ residual (Fin n → X), ∃ a : OmegaOne,
    ∀ t : Fin n → OmegaOne, StrictMono t → (∀ i, a ≤ t i) → x ∘ t ∈ U

end TopologyByExample.LuzinPair
