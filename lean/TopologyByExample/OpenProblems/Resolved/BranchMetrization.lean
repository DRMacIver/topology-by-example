/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Spaces.TinyBundle006
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Separation

/-!
# Metrization and the branch space of a binary Souslin tree

We use the branch space from the positive consistency result for TBE-OP-2130
(Gruenhage, *Handbook of Set-Theoretic Topology*, §7, p. 473).
Its hereditary Lindelöf property gives both perfect normality and paracompactness.
Its nonseparability rules out metrizability.

These are counterexamples under the binary Souslin tree hypothesis. They leave open
the consistency of the positive assertions in TBE-OP-1255, 1279 and 1687.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BranchMetrization

open SuslinLine BinarySouslinTree

private theorem witness (h : ExistsBinarySouslinTree) :
    ∃ (X : Type) (_ : TopologicalSpace X), T2Space X ∧ PerfectlyNormalSpace X ∧
      ParacompactSpace X ∧ HasPointCountableBase X ∧ ¬ MetrizableSpace X := by
  obtain ⟨T⟩ := h
  refine ⟨T.Branch, inferInstance, inferInstance,
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace,
    paracompactSpace_of_regularSpace_of_lindelofSpace,
    ⟨_, isTopologicalBasis_cone, countable_cone_mem⟩, ?_⟩
  intro hm
  exact not_separableSpace (T := T) inferInstance

/-- TBE-OP-1255. The branch space is perfectly normal and paracompact. -/
public theorem not_op1255 (h : ExistsBinarySouslinTree) :
    ¬ EncyclopediaAndHandbook.ConsistentPerfectlyNormalParacompactPcbMetrizable := by
  obtain ⟨X, t, ht, hp, hc, hb, hn⟩ := witness h
  exact fun he ↦ hn (he X ht hp hc hb)

/-- TBE-OP-1279. Hausdorff paracompactness gives collectionwise normality. -/
public theorem not_op1279 (h : ExistsBinarySouslinTree) :
    ¬ PearlTopologyProceedings2.RudinD11PerfectlyNormalCwnPcbMetrizable := by
  obtain ⟨X, t, ht, hp, hc, hb, hn⟩ := witness h
  have : CollectionwiseNormalSpace X := collectionwiseNormalSpace_of_paracompactSpace
  have hcw : IsCollectionwiseNormal X := by
    intro ι F hF hd
    obtain ⟨U, ho, hs, hu⟩ := CollectionwiseNormalSpace.disjoint_open_expansion F hF hd
    exact ⟨U, fun i ↦ ⟨ho i, hs i⟩, hu⟩
  exact fun he ↦ hn (he X hp hcw inferInstance hb)

/-- TBE-OP-1687. The same space refutes the assertion with only perfect normality. -/
public theorem not_op1687 (h : ExistsBinarySouslinTree) :
    ¬ EncyclopediaAndHandbook.ConsistentPerfectlyNormalPcbMetrizable := by
  obtain ⟨X, t, ht, hp, _, hb, hn⟩ := witness h
  exact fun he ↦ hn (he X inferInstance hp hb)

end TopologyByExample.OpenProblems.Resolved.BranchMetrization
