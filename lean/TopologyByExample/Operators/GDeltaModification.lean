/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PSpaces

/-!
# The Gδ modification of a space

The original Gδ sets form a basis for the coarsest finer
P-space topology. A map out of a P-space is continuous into this
modification exactly when it is continuous into the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

/-- The underlying points of the Gδ modification. -/
@[ext] structure GDeltaModification (X : Type*) where
  /-- The point in the original space. -/
  val : X

namespace GDeltaModification

variable {X Y : Type*}

/-- The canonical bijection to the original space. -/
def equiv : GDeltaModification X ≃ X :=
  ⟨val, mk, fun _ ↦ rfl, fun _ ↦ rfl⟩

/-- The canonical map back to the space is surjective. -/
theorem surjective : Surjective (val : GDeltaModification X → X) :=
  equiv.surjective

/-- The canonical map back to the space is injective. -/
theorem injective : Injective (val : GDeltaModification X → X) :=
  equiv.injective

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- The original Gδ sets give basic open sets. -/
instance : TopologicalSpace (GDeltaModification X) where
  IsOpen S := ∀ p ∈ S, ∃ G : Set X, IsGδ G ∧ p.val ∈ G ∧ val ⁻¹' G ⊆ S
  isOpen_univ _ _ := ⟨univ, isOpen_univ.isGδ, trivial, subset_univ _⟩
  isOpen_inter _ _ hs ht p hp := by
    obtain ⟨U, hu, hx, hU⟩ := hs p hp.1
    obtain ⟨V, hv, hy, hV⟩ := ht p hp.2
    exact ⟨U ∩ V, hu.inter hv, ⟨hx, hy⟩, inter_subset_inter hU hV⟩
  isOpen_sUnion _ hs p hp := by
    obtain ⟨A, ha, hx⟩ := mem_sUnion.mp hp
    obtain ⟨U, hu, hy, hU⟩ := hs A ha p hx
    exact ⟨U, hu, hy, hU.trans (subset_sUnion_of_mem ha)⟩

/-- Testing openness in the modification. -/
theorem isOpen_iff {S : Set (GDeltaModification X)} :
    IsOpen S ↔ ∀ p ∈ S, ∃ G : Set X, IsGδ G ∧ p.val ∈ G ∧ val ⁻¹' G ⊆ S := Iff.rfl

/-- Every original Gδ set becomes open. -/
theorem isOpen_preimage {G : Set X} (hg : IsGδ G) :
    IsOpen (val ⁻¹' G) :=
  fun _ hx ↦ ⟨G, hg, hx, Subset.rfl⟩

/-- The topology is finer than the original topology. -/
theorem continuous_val : Continuous (val : GDeltaModification X → X) :=
  continuous_def.mpr fun _ ho ↦ isOpen_preimage ho.isGδ

/-- Every Gδ modification is a P-space. -/
instance pSpace : PSpace (GDeltaModification X) where
  isOpen_of_isGδ S hs := by
    obtain ⟨V, hv, rfl⟩ := hs.eq_iInter_nat
    intro p hp
    choose G hg hx he using fun n ↦ (isOpen_iff.mp (hv n)) p (mem_iInter.mp hp n)
    refine ⟨_, IsGδ.iInter hg, mem_iInter.mpr hx, ?_⟩
    rw [preimage_iInter]
    exact iInter_mono he

/-- The lifting property for maps from P-spaces. -/
theorem lift [PSpace Y] {f : Y → X} (hf : Continuous f) :
    Continuous (mk ∘ f) := by
  refine continuous_def.mpr fun S hs ↦ isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  obtain ⟨G, hg, hx, he⟩ := isOpen_iff.mp hs (mk (f y)) hy
  have ho := TopologyByExample.isOpen_of_isGδ (hg.preimage hf)
  exact Filter.mem_of_superset (ho.mem_nhds hx) fun z hz ↦ he (show mk (f z) ∈ val ⁻¹' G from hz)

/-- Continuous maps remain continuous on modifying both spaces. -/
theorem continuous_map {f : X → Y} (hf : Continuous f) :
    Continuous (fun p : GDeltaModification X ↦ mk (f p.val)) :=
  lift (hf.comp continuous_val)

/-- A P-space is unchanged by Gδ modification. -/
def homeomorph (X : Type*) [TopologicalSpace X] [PSpace X] :
    GDeltaModification X ≃ₜ X :=
  ⟨equiv, continuous_val, lift continuous_id⟩

/-- Homeomorphisms induce homeomorphisms of the modifications. -/
def mapHomeomorph (e : X ≃ₜ Y) : GDeltaModification X ≃ₜ GDeltaModification Y :=
  ⟨(equiv.trans e.toEquiv).trans equiv.symm, continuous_map e.continuous,
    continuous_map e.symm.continuous⟩

/-- The modification is discrete exactly when points are Gδ. -/
theorem discrete_iff :
    DiscreteTopology (GDeltaModification X) ↔ ∀ x : X, IsGδ ({x} : Set X) := by
  constructor
  · intro _ x
    obtain ⟨G, hg, hx, hs⟩ := isOpen_iff.mp (isOpen_discrete {mk x}) (mk x) rfl
    have he : G = {x} := Subset.antisymm (fun y hy ↦
      congrArg val (show mk y = mk x from hs hy)) (singleton_subset_iff.mpr hx)
    exact he ▸ hg
  intro h
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  exact fun _ he ↦ ⟨_, h x.val, congrArg val (mem_singleton_iff.mp he),
    fun _ hy ↦ injective hy⟩

/-- The modification preserves the specialization relation exactly. -/
theorem specializes_iff {x y : GDeltaModification X} : x ⤳ y ↔ x.val ⤳ y.val := by
  refine ⟨fun h ↦ h.map continuous_val, fun h ↦ specializes_iff_forall_open.mpr ?_⟩
  intro U hu hy
  obtain ⟨G, hg, hm, hs⟩ := isOpen_iff.mp hu y hy
  obtain ⟨V, hv, rfl⟩ := hg.eq_iInter_nat
  exact hs (mem_iInter.mpr fun n ↦ h.mem_open (hv n) (mem_iInter.mp hm n))

end GDeltaModification

end TopologyByExample
