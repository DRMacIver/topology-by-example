/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.All
public import TopologyByExample.Forcing.JointPoints.Free
public import TopologyByExample.Forcing.JointPoints.Proper
import TopologyByExample.Forcing.Proper.AlephOne
import TopologyByExample.Forcing.ProperIteration.AddTop

/-!
# One poset for all omitted points

A single totally proper poset satisfying the isomorphism condition adds a
free sequence for every ground relation admitting a sequentially compact
family with an omitted point. Index the construction by all such triples
which still need a free sequence. No bound on the number of triples is
required.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset ProperIteration RowHitting FarRelationRows FarRelationRows.Joint

/-- A single totally proper stage adds free sequences for all the omitted points. -/
theorem exists_stagePoset (N : CTM.{u}) :
    ∃ Q : ForcingPoset N.carrier, Q.one = ∅ ∧ IsPicIn N.carrier Q ∧ TotallyProper N.carrier Q ∧
      ∀ R F z, R ⊆ ZFSet.prod (realsIn N.carrier) (realsIn N.carrier) →
        Omits N.carrier R F z → ∀ G (hG : IsGeneric Q G),
          HasFreeSequenceOver N.carrier (N.extend Q hG).carrier R := by
  obtain ⟨I, S, hs⟩ := exists_system N.carrier
  obtain ⟨J, H⟩ := S.exists_ideal
  have h0 : ∅ ∉ H.poset.P := by
    intro hp
    exact pair_ne_empty _ _ (H.cond_iff.mp hp).eq.symm
  have ht := H.hasPairedMasters.totallyProper
  refine ⟨addTop H.poset h0, rfl, isPicIn_addTop H.hasPairedMasters.isPicIn,
    totallyProper_addTop ht, fun R F z hr ho G hG ↦ ?_⟩
  by_cases hn : NoFree N.carrier R
  · obtain ⟨i, hi, rfl⟩ := hs R F z hr ho hn
    obtain ⟨G', hG', he⟩ := exists_generic_of_addTop hG
    rw [he]
    exact H.free hi hG' (proper_preserves_aleph1 N _ ht.isProperIn hG')
  unfold NoFree at hn
  push Not at hn
  obtain ⟨A, ha, B, hb, he⟩ := hn
  exact HasFreeSequenceOver.mono (L := N.carrier) ⟨A, ha, B, hb, he⟩
    (fun _ h ↦ h) (subset_genericExtension _ hG.one_mem) fun _ h ↦ h

end TopologyByExample.Forcing.CompactPoints.Joint
