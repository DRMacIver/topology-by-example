/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovExtension
public import TopologyByExample.Theorems.CompletelyBairePieces
public import TopologyByExample.Theorems.LocalVolterra
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.Subspaces.Traces
import Mathlib.Tactic.TypeStar

/-!
# Subspaces of the Katětov extension

The original copy is dense and open, and the remainder is closed and
discrete. Together these facts control category, discrete covers and
density in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.KatetovExtension

variable {X : Type*} [TopologicalSpace X]

/-- Baireness is detected on the dense open copy. -/
theorem baire_iff : BaireSpace (KatetovExtension X) ↔ BaireSpace X :=
  ⟨fun _ ↦ embedding.baireSpace, fun _ ↦
    baireSpace_of_isInducing_of_denseRange embedding.isEmbedding.isInducing dense⟩

/-- Complete Baireness is detected on the old copy because the remainder is discrete. -/
theorem completelyBaire_iff : CompletelyBaire (KatetovExtension X) ↔ CompletelyBaire X := by
  refine ⟨fun h ↦ h.of_openEmbedding embedding, fun h ↦ ?_⟩
  let R := (range (base : X → KatetovExtension X))ᶜ
  have : DiscreteTopology R := discrete_remainder.to_subtype
  refine CompletelyBaire.of_open_outside (f := (Subtype.val : R → KatetovExtension X))
    IsEmbedding.subtypeVal CompletelyBaire.of_scattered fun y hy ↦ ?_
  rw [Subtype.range_val, mem_compl_iff, not_not] at hy
  exact ⟨range base, hy, embedding.isOpen_range,
    (CompletelyBaire.invariant embedding.isEmbedding.toHomeomorph).mp h⟩

/-- The Volterra property of the extension. -/
theorem volterra_iff : VolterraSpace (KatetovExtension X) ↔ VolterraSpace X :=
  VolterraSpace.dense_open_iff embedding dense

/-- The weak Volterra property of the extension. -/
theorem weaklyVolterra_iff : WeaklyVolterraSpace (KatetovExtension X) ↔ WeaklyVolterraSpace X :=
  WeaklyVolterraSpace.dense_open_iff embedding dense

/-- The isolated points are dense exactly when they were dense originally. -/
theorem denseIsolated_iff : DenseIsolatedPoints (KatetovExtension X) ↔ DenseIsolatedPoints X :=
  ⟨DenseIsolatedPoints.of_isOpenEmbedding embedding,
    DenseIsolatedPoints.map embedding.continuous embedding.isOpenMap dense⟩

/-- The extension has a Cantor copy exactly when the original space does. -/
theorem containsCantor_iff : ContainsCantorSet (KatetovExtension X) ↔ ContainsCantorSet X := by
  refine ⟨?_, fun h ↦ h.embedding embedding.isEmbedding⟩
  rintro ⟨g, hg⟩
  refine ContainsCantorSet.of_open_trace embedding hg ?_
  by_contra hn
  let R := (range (base : X → KatetovExtension X))ᶜ
  have : DiscreteTopology R := discrete_remainder.to_subtype
  have hc : ContainsCantorSet R :=
    ContainsCantorSet.of_subset_range IsEmbedding.subtypeVal hg fun x ↦ by
      rw [Subtype.range_val]
      exact fun hx ↦ hn ⟨x, hx⟩
  exact hc.not_scattered inferInstance

/-- A countable original space gives countable open neighbourhoods. -/
theorem locallyCountable [Countable X] : LocallyCountableSpace (KatetovExtension X) :=
  ⟨fun y ↦ ⟨_, (open_insert_range y).mem_nhds (mem_insert _ _), (countable_range base).insert y⟩⟩

/-- Over a countable Hausdorff space the closed discrete remainder and
the old singletons give a countable closed discrete cover. -/
theorem sigmaClosedDiscrete [Countable X] [T2Space X] :
    SigmaClosedDiscreteSpace (KatetovExtension X) := by
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat X
  let A : ℕ → Set (KatetovExtension X)
    | 0 => (range base)ᶜ
    | n + 1 => base '' (f ⁻¹' {n})
  refine ⟨A, eq_univ_of_forall fun y ↦ mem_iUnion.mpr ?_, ?_⟩
  · by_cases h : y ∈ range base
    · obtain ⟨x, rfl⟩ := h
      exact ⟨f x + 1, mem_image_of_mem _ (show x ∈ f ⁻¹' {f x} from rfl)⟩
    exact ⟨0, h⟩
  rintro (_ | n)
  · exact ⟨embedding.isOpen_range.isClosed_compl, discrete_remainder⟩
  have hs : (A (n + 1)).Subsingleton := (subsingleton_singleton.preimage hf).image base
  exact ⟨hs.isClosed, hs.isDiscrete⟩

/-- A countable cover by discrete sets is preserved and reflected. -/
theorem sigmaDiscrete_iff : SigmaDiscreteSpace (KatetovExtension X) ↔ SigmaDiscreteSpace X := by
  refine ⟨fun _ ↦ SigmaDiscreteSpace.of_injective embedding.continuous embedding.injective,
    fun h ↦ ?_⟩
  obtain ⟨D, hc, hd⟩ := h.out
  let A : ℕ → Set (KatetovExtension X)
    | 0 => (range base)ᶜ
    | n + 1 => base '' D n
  refine ⟨A, eq_univ_of_forall fun y ↦ mem_iUnion.mpr ?_, ?_⟩
  · by_cases h : y ∈ range base
    · obtain ⟨x, rfl⟩ := h
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hc.symm.subset (mem_univ x))
      exact ⟨n + 1, mem_image_of_mem _ hn⟩
    exact ⟨0, h⟩
  rintro (_ | n)
  · exact discrete_remainder
  exact (hd n).image embedding.isEmbedding.isInducing

/-- Separability is detected on the dense open copy. -/
theorem separable_iff : SeparableSpace (KatetovExtension X) ↔ SeparableSpace X :=
  ⟨fun _ ↦ embedding.separableSpace, fun _ ↦ dense.separableSpace embedding.continuous⟩

/-- Resolvability is detected on the dense open copy. -/
theorem resolvable_iff : ResolvableSpace (KatetovExtension X) ↔ ResolvableSpace X := by
  refine ⟨ResolvableSpace.of_isOpenMap embedding.isOpenMap, ?_⟩
  rintro ⟨A, B, ha, hb, hd⟩
  exact ⟨_, _, dense.dense_image embedding.continuous ha, dense.dense_image embedding.continuous hb,
    disjoint_image_of_injective embedding.injective hd⟩

/-- A countable π-base on the original space works throughout the extension. -/
theorem piWeight_iff : CountablePiWeight (KatetovExtension X) ↔ CountablePiWeight X := by
  refine ⟨fun _ ↦ Subspaces.piWeight_open embedding, fun h ↦ ?_⟩
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := h.out
  refine ⟨_, ⟨?_, ?_⟩, hc.image (Set.image base)⟩
  · rintro _ ⟨b, hbb, rfl⟩
    exact ⟨embedding.isOpenMap _ (hb b hbb).1, (hb b hbb).2.image _⟩
  intro U hu hn
  obtain ⟨b, hbb, hs⟩ := hr _ hu.1 (trace_nonempty hu hn)
  exact ⟨_, mem_image_of_mem _ hbb, image_subset_iff.mpr hs⟩

end TopologyByExample.KatetovExtension
