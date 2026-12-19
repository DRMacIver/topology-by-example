/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotRigid
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer014

/-!
# A connected countable dense homogeneous space with a nonhomogeneous open subspace

Apply van Mill's example to Fitzpatrick and Zhou's homogeneity questions.
The open subspace is connected and rigid.

## Reference

Jan van Mill, *A countable dense homogeneous space with a dense rigid open subspace*,
Fundamenta Mathematicae 201 (2008), 91–98, Theorem 4.1.
DOI 10.4064/fm201-1-3.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologyByExample.VanMillCubes

namespace TopologyByExample.OpenProblems.Solutions.FitzpatrickZhou

/-- TBE-OP-1345. A connected CDH metrizable space can have a nonhomogeneous
connected open subspace. -/
theorem not_open_connected_homogeneous :
    ¬ Opit1GeneralContinuaAlgCp.FitzpatrickZhouOpenConnectedInCdhMetricHomogeneous := by
  intro h
  have : PolishSpace Space := polishSpace_remainder
  obtain ⟨U, ho, hc, hn⟩ := exists_nonhomogeneous_open
  exact hn ⟨h Space inferInstance connectedSpace_remainder
    ⟨inferInstance, countableDenseHomogeneous_remainder.out⟩ U ho hc⟩

/-- TBE-OP-3036. Countable dense homogeneity can fail in open subspaces. -/
theorem not_open_subset_cdh :
    ¬ CompactaAndHomogeneity.FitzpatrickZhouOpenSubsetCdhMetric :=
  HomogeneityImplications.cdh_open not_open_connected_homogeneous

/-- TBE-OP-1331. A connected CDH metrizable space can fail strong local homogeneity. -/
theorem not_connected_slh :
    ¬ CompactaAndHomogeneity.FitzpatrickZhouConnectedCdhMetricSlh :=
  HomogeneityImplications.slh_open not_open_connected_homogeneous

end TopologyByExample.OpenProblems.Solutions.FitzpatrickZhou
