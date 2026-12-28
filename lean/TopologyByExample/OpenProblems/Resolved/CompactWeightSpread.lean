/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import all TopologyByExample.OpenProblems.Resolved.StrongSCpNetwork
import TopologyByExample.Spaces.TodorcevicStrongS
import TopologyByExample.Operators.OnePoint

/-!
# Weight of a compact space and spread of its pointwise function space

Under CH use the compactification from Deklan Webster's solution of TBE-OP-0845.
Its pointwise function space is hereditarily Lindelöf and hence has countable spread.
The compactification itself has uncountable weight since its open subspace,
Todorčević's strong S-space, is not Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CompactWeightSpread

open TkachukCpOpenProblems

/-- TBE-OP-0638 fails under CH. The consistency of the equality remains open. -/
public theorem not_op0638 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ ConsistentCompactWeightEqualsCpSpread := by
  have hb := TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch ch
  have := TodorcevicStrongSSpace.t2Space hb
  have := TodorcevicStrongSSpace.locallyCompactSpace hb
  let K := OnePoint TodorcevicStrongSSpace
  have := StrongSCpNetwork.cp_hl (StrongSCpNetwork.powers ch)
  have hs : topSpread (CpSpace K) ≤ ℵ₀ := by
    refine csSup_le' ?_
    rintro _ ⟨D, hd, rfl⟩
    exact le_aleph0_iff_set_countable.mpr
      ((HereditarilyLindelofSpace.isLindelof D).countable_of_isDiscrete hd)
  intro he
  have hw : topWeight K ≤ ℵ₀ :=
    (he K inferInstance inferInstance inferInstance inferInstance).trans_le hs
  have hne : {κ : Cardinal.{0} | ∃ B : Set (Set K), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
    ⟨_, _, isTopologicalBasis_opens, rfl⟩
  obtain ⟨B, hb, hB⟩ := csInf_mem hne
  have : SecondCountableTopology K :=
    ⟨⟨B, le_aleph0_iff_set_countable.mp (hB.trans_le hw), hb.eq_generateFrom⟩⟩
  have : SecondCountableTopology TodorcevicStrongSSpace :=
    OnePoint.isOpenEmbedding_coe.isEmbedding.secondCountableTopology
  exact TodorcevicStrongSSpace.not_lindelofSpace inferInstance

end TopologyByExample.OpenProblems.Resolved.CompactWeightSpread
