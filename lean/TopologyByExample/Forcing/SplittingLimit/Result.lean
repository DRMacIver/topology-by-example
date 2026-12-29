/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Iteration
public import TopologyByExample.Forcing.SplittingLimit.Preservation
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.NoNewReals.GCH
import TopologyByExample.Forcing.SplittingLimit.Build.Result
import TopologyByExample.Forcing.SplittingLimit.Diamond

/-!
# Point families and capturing under GCH

In a constructible model use diamond to fix the tests for good submodels
and CH to construct the inverse system. The iteration freeing point families
preserves the good models needed for capturing. Its conditions are small,
and it preserves GCH.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel PointProduct.Single NoNewReals SplittingLimit

/-- Free sets for all point families are consistent with capturing and GCH. -/
theorem exists_gch_pointFamiliesFreeIn_capturingIn :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ PointFamiliesFreeIn N.carrier ∧ CapturingIn N.carrier := by
  obtain ⟨M, -, hg, -, hd⟩ := exists_ctm_constructible.{u}
  have hc := gchIn_implies_chIn hg
  obtain ⟨I, ht, hi⟩ := exists_guesses hd
  obtain ⟨H, J, hs, hr⟩ := exists_instructions hc ht
  obtain ⟨b, hb, hl⟩ := exists_listsNames hg
  obtain ⟨G, hG, -⟩ := exists_generic M (full (pointIteration hb)) (ForcingPoset.one_mem_P _)
  have hp := point_chain hb
  have hg' := (hp.fusion.noNew (ZFSet.mem_insert _ _)).gchIn_of_small hG hg
    ((point_pic hb).aleph2CC hc) (point_small hb hc _ _)
  exact ⟨_, hg', point_free hb hc hl hG,
    hp.capturing hs (hi.rich hr) ht hr (ZFSet.mem_insert _ _) hG⟩

assert_standard_axioms exists_gch_pointFamiliesFreeIn_capturingIn

end TopologyByExample.Forcing.UniverseProfile
