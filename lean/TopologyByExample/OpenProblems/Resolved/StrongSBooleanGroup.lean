/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.Resolved.CompactHereditaryCardinals
import TopologyByExample.Spaces.TodorcevicStrongS
import TopologyByExample.Theorems.Consolidated.FreeBoolean
import TopologyByExample.Theorems.HereditarySeparability

/-!
# A hereditarily separable non-Lindelöf Boolean group under CH

Use the free Boolean topological group on Todorčević's strong S-space. The generators form
a closed copy of the space, obstructing Lindelöfness. Each fixed word length gives a
continuous image of a hereditarily separable finite power. The union over the word lengths
is the whole group, so the group is hereditarily separable.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.StrongSBooleanGroup

/-- Lift any subspace of the image to a subspace of the domain. -/
private theorem image_separable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (hs : ∀ A : Set X, SeparableSpace A) :
    HereditarilySeparableSpace (range f) := by
  constructor
  intro A
  let g : X → range f := Set.rangeFactorization f
  let h : (g ⁻¹' A) → A := fun x ↦ ⟨g x, x.property⟩
  have hh : Continuous h := (hf.rangeFactorization.comp continuous_subtypeVal).subtype_mk _
  have onto : Function.Surjective h := by
    rintro ⟨⟨y, ⟨x, rfl⟩⟩, hy⟩
    exact ⟨⟨x, hy⟩, rfl⟩
  have := hs (g ⁻¹' A)
  exact onto.denseRange.separableSpace hh

/-- The free Boolean group on the strong S-space witnesses all three statements. -/
private theorem example_group (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ HereditarilySeparableSpace G ∧ ¬ LindelofSpace G := by
  have hb := TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch ch
  have := TodorcevicStrongSSpace.t2Space hb
  have := TodorcevicStrongSSpace.zeroDimensionalSpace hb
  refine ⟨FreeBoolean TodorcevicStrongSSpace, inferInstance, inferInstance,
    inferInstance, inferInstance, ?_, ?_⟩
  · apply hereditarilySeparableSpace_of_iUnion FreeBoolean.iUnion_range_word
    exact fun n ↦ image_separable (FreeBoolean.continuous_word n)
      (TodorcevicStrongSSpace.separableSpace_finite_power_subtype hb n)
  · intro hl
    exact TodorcevicStrongSSpace.not_lindelofSpace FreeBoolean.isClosedEmbedding_ι.LindelofSpace

/-- CH gives the group in TBE-OP-0871 independently of the premise. -/
public theorem op0871 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    EncyclopediaAndHandbook.ExistsSSpaceImpliesExistsSGroup := by
  obtain ⟨G, g, t, hg, ht, hs, hn⟩ := example_group ch
  exact fun _ ↦ ⟨G, g, t, hg, ht,
    Solutions.CompactHereditaryCardinals.topHereditaryDensity_le_aleph0_iff.mpr hs, hn⟩

/-- A compatible group structure for TBE-OP-7527. -/
public theorem op7527 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    FrontierMined.Curated100Frontier7527 := by
  obtain ⟨G, g, t, hg, _, hs, hn⟩ := example_group ch
  exact ⟨G, t, ⟨g, hg⟩, hs, hn⟩

/-- The same example witnesses TBE-OP-8596. -/
public theorem op8596 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    FrontierMined.Curated100Frontier8596 := by
  obtain ⟨G, t, hg, hs, hn⟩ := op7527 ch
  exact ⟨G, t, hg, hs, fun _ ↦ hn inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.StrongSBooleanGroup
