/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Iteration
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.MarkedTree.Ground
import TopologyByExample.Forcing.MarkedTree.Guesses
import TopologyByExample.Forcing.MarkedTree.Special

/-!
# A marked tree, thin sets and large tower number

In a constructible ground, choose labels giving reflection in
countable submodels by diamond. Along a countable support iteration,
the paired masters at those models suffice to preserve the first
uncountable ordinal and the chain condition at the second.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open StageReflect

/-- A common model of the marked tree principle and the thin set
principle with no tower of length `ω₁`. -/
theorem exists_model :
    ∃ N : CTM.{u}, MarkedTreeIn N.carrier ∧ ThinSetPrincipleIn N.carrier ∧
      ¬ TowerNumberEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, hd, ⟨B⟩⟩ := exists_ground.{u}
  obtain ⟨T, hT, ht, hf⟩ := Sparse.exists_labels hd
  have ha : Abundant M.carrier T := hf
  obtain ⟨b, hb, hB⟩ := CompactPoints.exists_isPointBook hGCH
  let S := Schedule.spec B hT hb
  have hs := ha.hasSpecials hT (gchIn_implies_chIn hGCH) S
  have hS := hs.bounds (Schedule.stable B hT hb ht)
  obtain ⟨G, hG, -⟩ := exists_generic M (full S) (full S).one_mem_P
  exact ⟨_, Schedule.result B hT hb ht hB hGCH hS hG⟩

assert_standard_axioms exists_model

end TopologyByExample.Forcing.MarkedTree
