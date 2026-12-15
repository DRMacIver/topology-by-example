/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Theorems.LindelofSequentialSubcover

/-!
# TBE-OP-3053: a screenable Tychonoff non-D-space under CH

Eisworth asks whether every screenable Tychonoff space is a D-space
(`EisworthScreenableTychonoffIsDSpace`). Every Lindelöf space is screenable: enumerating a
countable subcover gives a `σ`-disjoint open refinement with one set at each level. Under CH,
Tsaban's space (Boaz Tsaban, *A consistent solution of the D-space Problem*, arXiv:2609.08039,
2026) is a Lindelöf, regular, hence normal and Tychonoff space that is not a D-space, so the answer
is consistently negative (CH is consistent with ZFC: `Forcing.chIndependentOfZFC`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3053

open GeneralAndOrdered Forcing

/-- Every Lindelöf space is screenable. -/
theorem isScreenable_of_lindelofSpace (X : Type*) [TopologicalSpace X] [LindelofSpace X] :
    IsScreenable X := by
  intro 𝒰 h𝒰o h𝒰
  obtain ⟨𝒱, h𝒱, hcov⟩ := LindelofSpace.exists_seq_subsingleton_subcover 𝒰 h𝒰o h𝒰
  refine ⟨𝒱, fun n => ⟨fun V hV => ⟨h𝒰o V ((h𝒱 n).1 hV), V, (h𝒱 n).1 hV, subset_rfl⟩,
    (h𝒱 n).2.pairwise _⟩, hcov⟩

/-- Under CH, `EisworthScreenableTychonoffIsDSpace` (`TBE-OP-3053`) fails: Tsaban's space is a
screenable Tychonoff space that is not a D-space. -/
theorem not_eisworthScreenableTychonoffIsDSpace_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ EisworthScreenableTychonoffIsDSpace := by
  have := TsabanSpace.hereditarilyLindelofSpace hCH
  intro h
  exact TsabanSpace.not_vanDouwenDSpace hCH
    (h TsabanSpace inferInstance (isScreenable_of_lindelofSpace TsabanSpace))

/-- Certified consistency of CH (`𝔠 = ℵ₁`), the hypothesis of the refutation above. -/
def chConsistent : ConsistentWithZFC (Cardinal.continuum.{0} = ℵ₁) :=
  chIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Solutions.TbeOp3053
