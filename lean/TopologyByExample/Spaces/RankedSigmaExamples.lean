/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaInvariants
public import TopologyByExample.Spaces.RankedSigmaPseudocharacter
public import TopologyByExample.Spaces.RankedSigmaStructures
public import TopologyByExample.Spaces.RankedSigmaProfilesAll
public import TopologyByExample.Spaces.RankedSigmaCross
public import TopologyByExample.Spaces.NarrowPExamples

/-!
# The four support rules and the obstruction to embeddings in P-groups

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] [PSpace G]

/-- For each rule the underlying space has no continuous injection into
an ℝ-factorizable Hausdorff P-group. -/
theorem not_inject (A : Type) [Nonempty A] (q : Rule) (hg : RFactorizableGroup G)
    {e : Model A q → G} (hc : Continuous e) : ¬ Function.Injective e := by
  have := inhabited A q
  have := choquet_all A q
  exact NarrowP.no_injection no_isolated hg hc

theorem pseudo (A : Type) [Nonempty A] (q : Rule) :
    Cardinals.pseudocharacter (Model A q) = size A ∧
      Cardinals.localPseudocharacter (Model A q)
        (smallPoint A q ⟨∅, countable_empty, empty_subset _⟩) = size A :=
  ⟨pseudocharacter A q, pseudo_at_empty A q⟩

end TopologyByExample.RankedSigma
