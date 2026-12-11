/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Topological consequences of two published model properties

The constructions of the models in Dow (1997) and Dow and Tall (2018) are
external to the forcing library. We use their conclusions as explicit hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CompactHausdorff

/-- The model property in Dow, *On compact separable radial spaces* (1997). -/
def DowRadial : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] [SeparableSpace Y]
    [RadialSpace Y], FrechetUrysohnSpace Y

/-- The sufficient direction of Dow and Tall (2018), Theorem 2.4. -/
def DowTall : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y] [LocallyCompactSpace Y] [T2Space Y]
    [CompletelyNormalSpace Y], (¬ ∃ e : OmegaOne → Y, IsEmbedding e) →
      HereditarilyParacompactSpace Y

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- The negative side for the separable radial profiles of uncountable tightness. -/
theorem tight_of_dowRadial [SeparableSpace X] [RadialSpace X] (h : DowRadial) :
    CountablyTightSpace X := by
  have := h X
  exact sequential_countablyTight

/-- No countably tight compact Hausdorff space contains the open first uncountable ordinal. -/
theorem no_omegaOne_of_tight [ht : CountablyTightSpace X] :
    ¬ ∃ e : OmegaOne → X, IsEmbedding e := by
  rintro ⟨e, he⟩
  have hclosed : IsClosed (range e) := by
    apply isClosed_of_closure_subset
    intro x hx
    obtain ⟨A, hA, hc, ha⟩ := ht.out (range e) x hx
    have hk := (OmegaOne.omegaBounded _ (hc.preimage he.injective)).image he.continuous
    have hsub : A ⊆ e '' closure (e ⁻¹' A) := by
      intro y hy
      obtain ⟨z, rfl⟩ := hA hy
      exact ⟨z, subset_closure hy, rfl⟩
    exact image_subset_range _ _ (closure_minimal hsub hk.isClosed ha)
  apply OmegaOne.not_compactSpace
  apply isCompact_univ_iff.mp
  exact he.isCompact_iff.mpr (by rw [image_univ]; exact hclosed.isCompact)

/-- In the Dow–Tall model countably tight, completely normal compacta are
hereditarily paracompact. -/
theorem hereditary_of_dowTall [CompletelyNormalSpace X] [CountablyTightSpace X]
    (h : DowTall) : HereditarilyParacompactSpace X :=
  h X no_omegaOne_of_tight

end TopologyByExample.CompactHausdorff
