/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOneTopNoetherian
public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.RadialMore
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# Transfinite convergence and compact tests in private extensions

The original points see neighbourhoods pulled back along the projection.
For compact generation, it suffices to test the original subspace and
the pairs consisting of a point and one of its leaves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.PrivateExtension

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem nhds_original (x : X) : 𝓝 (base x) = comap proj (𝓝 x) := by
  refine le_antisymm (map_le_iff_le_comap.mp (continuous_proj.tendsto (base x))) ?_
  intro S hs
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
  exact ⟨base ⁻¹' U, ho.1.mem_nhds hx, (expand_subset ho).trans hu⟩

/-- A well-ordered decreasing neighbourhood base pulls back under projection. -/
theorem wellBased_iff :
    RadialMore.WellBased (PrivateExtension X) ↔ RadialMore.WellBased X := by
  refine ⟨fun _ ↦ RadialMore.embedding embedding.isEmbedding, fun h ↦ ⟨?_⟩⟩
  rintro (x | ⟨x, i⟩)
  · rw [nhds_original]
    exact (h.out x).comap proj
  rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (open_leaf x i)]
  exact RadialMore.based_countable _

/-- Transfinite sequences approaching original points can be lifted term by term. -/
theorem radial_iff : RadialSpace (PrivateExtension X) ↔ RadialSpace X := by
  constructor
  · intro h
    refine RadialSpace.of_net.{u, u} fun A x hx ↦ ?_
    obtain ⟨S, _, _, _, hs, ht⟩ := h.out (base '' A) (base x)
      (image_closure_subset_closure_image embedding.continuous (mem_image_of_mem _ hx))
    refine ⟨S, inferInstance, inferInstance, inferInstance, proj ∘ Subtype.val, ?_,
      (continuous_proj.tendsto (base x)).comp ht⟩
    intro i
    obtain ⟨a, ha, he⟩ := hs i.property
    simpa [Function.comp, ← he, proj] using ha
  intro h
  apply RadialSpace.of_net.{u, u}
  rintro A (x | ⟨x, i⟩) hx
  · obtain ⟨S, _, _, _, hs, ht⟩ := h.out (proj '' A) x
      (image_closure_subset_closure_image continuous_proj (mem_image_of_mem _ hx))
    choose f hf he using fun i : S ↦ hs i.property
    refine ⟨S, inferInstance, inferInstance, inferInstance, f, hf, ?_⟩
    rw [nhds_original, tendsto_comap_iff, show proj ∘ f = Subtype.val from funext he]
    exact ht
  obtain ⟨_, rfl, ha⟩ := mem_closure_iff.mp hx _ (open_leaf x i) rfl
  exact ⟨PUnit, inferInstance, inferInstance, inferInstance, fun _ ↦ leaf x i,
    fun _ ↦ ha, tendsto_const_nhds⟩

/-- A radially closed set containing a leaf also contains its original point. -/
theorem pseudo_iff :
    RadialMore.Pseudo (PrivateExtension X) ↔ RadialMore.Pseudo X := by
  refine ⟨fun h ↦ ⟨fun A ha ↦ ?_⟩, fun h ↦ ⟨fun A ha ↦ ?_⟩⟩
  · exact (h.out _ (ha.preimage continuous_proj)).preimage embedding.continuous
  refine isOpen_compl_iff.mp
    ⟨(h.out _ (ha.preimage embedding.continuous)).isOpen_compl, ?_⟩
  intro x hx i hi
  apply hx
  apply ha.mem (f := fun _ : ℕ ↦ leaf x i) (fun _ ↦ hi)
  rw [nhds_original, tendsto_comap_iff]
  exact tendsto_const_nhds

/-- Compact Hausdorff tests detect openness on the original copy and on each leaf pair. -/
theorem k2_iff : CompactlyGeneratedSpace (PrivateExtension X) ↔ CompactlyGeneratedSpace X := by
  constructor
  · intro h
    refine compactlyGeneratedSpace_of_isOpen fun A ha ↦ ?_
    have ho : IsOpen (proj ⁻¹' A) := CompactlyGeneratedSpace.isOpen'
      fun K _ _ _ f hf ↦ ha K (proj ∘ f) (continuous_proj.comp hf)
    exact ho.preimage embedding.continuous
  intro h
  refine compactlyGeneratedSpace_of_isOpen fun A ha ↦ ⟨?_, ?_⟩
  · exact CompactlyGeneratedSpace.isOpen'
      fun K _ _ _ f hf ↦ ha K (base ∘ f) (embedding.continuous.comp hf)
  intro x hx i
  let S : Set (PrivateExtension X) := {base x, leaf x i}
  have : Finite S := (finite_singleton (leaf x i)).insert (base x) |>.to_subtype
  have ho : IsOpen ((Subtype.val : S → PrivateExtension X) ⁻¹' A) :=
    CompactlyGeneratedSpace.isOpen'
    fun K _ _ _ f hf ↦ ha K (Subtype.val ∘ f) (continuous_subtypeVal.comp hf)
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp ho
  have hmem (z : PrivateExtension X) (hz : z ∈ S) : z ∈ U ↔ z ∈ A :=
    Set.ext_iff.mp he ⟨z, hz⟩
  exact (hmem _ (by simp [S])).mp (hu.2 x ((hmem _ (by simp [S])).mpr hx) i)

end TopologyByExample.PrivateExtension
