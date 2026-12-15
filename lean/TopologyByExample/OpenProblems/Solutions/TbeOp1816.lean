/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Theorems.LindelofSequentialSubcover
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-1816: a countably metacompact weakly `θ`-refinable Tychonoff non-D-space under CH

Arhangel'skii's question (*Open Problems in Topology II*, Ch. 13, Question 4) asks whether every
countably metacompact weakly `θ`-refinable Tychonoff space is a D-space
(`ArhangelskiiCountablyMetacompactWeaklyThetaRefinableIsDSpace`). Every Lindelöf space is weakly
`θ`-refinable (a countable subcover, enumerated one set per level, is a weak `θ`-refinement), and
a regular Lindelöf space is paracompact, hence countably metacompact. Under CH, Tsaban's space
(Boaz Tsaban, *A consistent solution of the D-space Problem*, arXiv:2609.08039, 2026) is a regular
Lindelöf Tychonoff space that is not a D-space, so the answer is consistently negative (CH is
consistent with ZFC: `Forcing.chIndependentOfZFC`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1816

open Opit2Ch01To17 Forcing

/-- Every Lindelöf space is weakly `θ`-refinable. -/
theorem isWeaklyThetaRefinable_of_lindelofSpace (X : Type*) [TopologicalSpace X]
    [LindelofSpace X] : IsWeaklyThetaRefinable X := by
  intro 𝒰 h𝒰o h𝒰
  obtain ⟨𝒱, h𝒱, hcov⟩ := LindelofSpace.exists_seq_subsingleton_subcover 𝒰 h𝒰o h𝒰
  refine ⟨𝒱, fun n V hV => ⟨h𝒰o V ((h𝒱 n).1 hV), V, (h𝒱 n).1 hV, subset_rfl⟩, hcov,
    fun x => ?_⟩
  obtain ⟨n, V, hV, hxV⟩ := by simpa using (hcov.ge (mem_univ x))
  exact ⟨n, ⟨V, hV, hxV⟩, (h𝒱 n).2.finite.subset (sep_subset _ _)⟩

/-- Under CH, `ArhangelskiiCountablyMetacompactWeaklyThetaRefinableIsDSpace` (`TBE-OP-1816`)
fails: Tsaban's space is a countably metacompact weakly `θ`-refinable Tychonoff space that is not
a D-space. -/
theorem not_arhangelskiiCountablyMetacompactWeaklyThetaRefinableIsDSpace_of_ch
    (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ ArhangelskiiCountablyMetacompactWeaklyThetaRefinableIsDSpace := by
  have := TsabanSpace.hereditarilyLindelofSpace hCH
  intro h
  exact TsabanSpace.not_vanDouwenDSpace hCH
    (h TsabanSpace inferInstance inferInstance
      (isWeaklyThetaRefinable_of_lindelofSpace TsabanSpace))

/-- Certified consistency of CH (`𝔠 = ℵ₁`), the hypothesis of the refutation above. -/
def chConsistent : ConsistentWithZFC (Cardinal.continuum.{0} = ℵ₁) :=
  chIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Solutions.TbeOp1816
