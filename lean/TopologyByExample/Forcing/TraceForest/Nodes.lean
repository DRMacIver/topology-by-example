/-
Copyright (c) 2026 David R. MacIver, 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.TraceForest.Ground
public import TopologyByExample.Forcing.GenericLSpace.CountablyClosed
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.JointProfiles.GroundChoice
import TopologyByExample.Forcing.PnRows.OnePoset
import TopologyByExample.Forcing.Preservation.GCH

/-!
# Common forests over the nodes of a compact L-space

Add the generic nodes over the constructible model before forcing the power
gap. The resulting two-step extension has definable choice. Both the second
forcing and the subsequent preparation of the common forests are countably
closed, so neither spoils the nodes.

The original preparations were written by Claude (Anthropic's AI model)
and Codex (OpenAI's AI model) under the direction of David R. MacIver.
These extensions were written by Codex (OpenAI's AI model) working under
the direction of Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel GenericLSpace TopologyByExample.Forcing.CompactLSpaces

/-- The preparations of the common forests and the generic nodes can be combined. -/
theorem exists_ground_nodes : ∃ M : CTM.{u}, ∃ A S, Ground M A ∧ IsGroundNodes M.carrier S ∧
    IsSplittingNodes M.carrier S ∧ CatchesTasks M.carrier S := by
  obtain ⟨L, hL, hGCH, -, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨G, hg, -⟩ := exists_generic L (treePoset L.carrier) (treePoset L.carrier).one_mem_P
  have hch := gchIn_implies_chIn (ccc_small_preserves_gchIn L _ treePoset_hasCCC
    treePoset_small hGCH hg)
  obtain ⟨Q, H, hh, hc, hm⟩ := exists_isGround_of_ch (L.extend _ hg) hch
  obtain ⟨R, K, hk, he⟩ := exists_extend_eq hg Q hh
  have hd := hasDefinableChoice_extend L R hk hL
  rw [he] at hd
  obtain ⟨P, J, hj, hp, D, hD⟩ := exists_ground_over _ hm hd
  obtain ⟨hn, hs, ht⟩ := hc.preserves_nodes hh (isGroundNodes hg) (isSplittingNodes hg)
    (catchesTasks hg)
  exact ⟨_, D, _, hD, hp.preserves_nodes hj hn hs ht⟩

assert_standard_axioms exists_ground_nodes

end TopologyByExample.Forcing.TraceForest
