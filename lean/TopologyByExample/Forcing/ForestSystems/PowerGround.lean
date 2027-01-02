/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.GenericLSpace.CountablyClosed
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.LargePower.Base
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Constructible.Consequences

/-!
# Large power grounds with compact L-space nodes

First add the generic nodes over a model of GCH. Then add `ℵ₃` subsets of `ω₁` by
countable conditions. The second forcing keeps the nodes and their splitting and catching
properties while providing the large power ground for the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A large power base is a ground for the large power iteration. -/
theorem PowerBase.isGround {M : CTM.{u}} (h : PowerBase M) : IsGround M.carrier true :=
  ⟨h.diamond, fun he ↦ (Bool.false_ne_true he.symm).elim, fun _ ↦ h.large⟩

namespace CompactLSpaces

open GenericLSpace

/-- A ground for the large power iteration carrying splitting nodes that catch the ground tasks. -/
theorem exists_powerBase_groundNodes_of_gch (M₀ : CTM.{u}) (hM₀ : GCHIn M₀.carrier) :
    ∃ M : CTM.{u}, PowerBase M ∧ ∃ S, IsGroundNodes M.carrier S ∧
      IsSplittingNodes M.carrier S ∧ CatchesTasks M.carrier S := by
  obtain ⟨M, -, -, hGCH, S, hS, hsplit, hTasks⟩ := GenericLSpace.exists_ground M₀ hM₀
  let P := addOmega1Poset M.carrier (aleph3In M.carrier) aleph3In_mem
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hc := addOmega1Poset_isCountablyClosed (aleph3In_mem (M := M.carrier))
  exact ⟨M.extend P hG, powerBase_of_ch (gchIn_implies_chIn hGCH) hG, S,
    hc.preserves_nodes hG hS hsplit hTasks⟩

/-- There is a large power ground carrying splitting and catching compact L-space nodes. -/
theorem exists_powerBase_groundNodes :
    ∃ M : CTM.{u}, PowerBase M ∧ ∃ S, IsGroundNodes M.carrier S ∧
      IsSplittingNodes M.carrier S ∧ CatchesTasks M.carrier S := by
  obtain ⟨M, -, hGCH, -, -⟩ := exists_ctm_constructible.{u}
  exact exists_powerBase_groundNodes_of_gch M hGCH

assert_standard_axioms exists_powerBase_groundNodes

end CompactLSpaces

end TopologyByExample.Forcing
