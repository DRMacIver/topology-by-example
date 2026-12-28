/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionIndices
public import TopologyByExample.Cardinals.Basic
import TopologyByExample.Cardinals.StandardOrdinals
import TopologyByExample.Theorems.SparseTwin038
import TopologyByExample.Theorems.ParacompactScattered

/-!
# Size of the clopen algebra

The clopen cuts embed the ordinal in a Boolean cube of the same
weight. Compactness bounds the number of clopen sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal Cardinals

variable (α : Ordinal.{0})

/-- Read membership in every clopen cut. -/
def cutCode (x : Domain α) (i : Index α) := (cut i).boolIndicator x

theorem cutCode_embedding : IsClosedEmbedding (cutCode α) := by
  have hc : Continuous (cutCode α) := continuous_pi fun i ↦
    (continuous_boolIndicator_iff_isClopen _).mpr (clopen_initial i)
  refine hc.isClosedEmbedding fun x y h ↦ by_contra fun hne ↦ ?_
  obtain ⟨i, hi⟩ := separate hne
  apply hi
  rw [(cut i).mem_iff_boolIndicator, (cut i).mem_iff_boolIndicator]
  exact iff_of_eq (congrArg (· = true) (congrFun h i))

theorem domain_weight : weight (Domain α) ≤ aleph α :=
  (Standard.weight_le_of_embedding (cutCode_embedding α).isEmbedding).trans
    (Standard.weight_power_le index_size.le
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le (aleph0_le_aleph _)))

theorem domain_clopens : #(Clopens (Domain α)) ≤ aleph α :=
  ClopenPatterns.cardinal_clopens_le (aleph0_le_aleph _)
    ((weight_le_iff (aleph0_le_aleph _)).mp (domain_weight α))

theorem domain_zero : ZeroDimensionalSpace (Domain α) := by
  have := (cutCode_embedding α).isEmbedding.t2Space
  have := domain_scattered α
  exact zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace

end TopologyByExample.OrdinalFunction
