/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PrivatePointSeparation
public import TopologyByExample.Theorems.PrivateConvergence
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# Private leaves along a dense subset

Retain just one isolated leaf over each point of a dense subset of a
space. This closed subspace of the private extension has dense isolated
points. The base is a closed retract and every clopen set is determined
by its trace on the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DensePrivateLeaves

open PrivateExtension

variable {X : Type*} (D : Set X)

/-- Retain the base and one leaf over each member of the specified subset. -/
def carrier : Set (PrivateExtension X) := {p | match p with
  | base _ => True
  | leaf x i => x ∈ D ∧ i = false}

/-- The subspace obtained by discarding the other leaves. -/
abbrev Space := ↥(carrier D)

/-- The inclusion of the base. -/
def old (x : X) : Space D := ⟨base x, trivial⟩

/-- The isolated point over a member of the chosen set. -/
def tip (d : D) : Space D := ⟨leaf d.val false, d.property, rfl⟩

/-- Projection onto the base. -/
def forget (p : Space D) : X := proj p.val

instance [Nontrivial X] : Nontrivial (Space D) :=
  Function.Injective.nontrivial (f := old D)
    fun _ _ he ↦ base.inj (congrArg Subtype.val he)

variable [TopologicalSpace X]

theorem closed_carrier : IsClosed (carrier D) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  rintro (x | ⟨x, i⟩) hx
  · exact (hx trivial).elim
  exact Filter.mem_of_superset ((open_leaf x i).mem_nhds rfl) (singleton_subset_iff.mpr hx)

theorem closed_old : IsClosedEmbedding (old D) :=
  IsClosedEmbedding.of_comp (g := Subtype.val) .subtypeVal embedding

theorem continuous_forget : Continuous (forget D) :=
  continuous_proj.comp continuous_subtypeVal

omit [TopologicalSpace X] in
theorem surjective_forget : Function.Surjective (forget D) := fun x ↦ ⟨old D x, rfl⟩

theorem specializes_old (p : Space D) : p ⤳ old D (forget D p) := by
  apply specializes_iff_forall_open.mpr
  rintro _ ⟨U, ho, rfl⟩ hp
  exact (specializes_base p.val).mem_open ho hp

theorem open_tip (d : D) : IsOpen ({tip D d} : Set (Space D)) := by
  convert (open_leaf d.val false).preimage
    (continuous_subtypeVal (p := fun x ↦ x ∈ carrier D)) using 1
  ext p
  exact Subtype.ext_iff

variable {D}

theorem dense_tips (hd : Dense D) : Dense (range (tip D)) := by
  apply dense_iff_inter_open.mpr
  rintro _ ⟨U, ho, rfl⟩ ⟨⟨x | ⟨x, i⟩, hp⟩, hx⟩
  · obtain ⟨d, hu, hm⟩ := dense_iff_inter_open.mp hd _ ho.1 ⟨x, hx⟩
    exact ⟨tip D ⟨d, hm⟩, ho.2 d hu false, mem_range_self _⟩
  change x ∈ D ∧ i = false at hp
  obtain ⟨hm, rfl⟩ := hp
  exact ⟨tip D ⟨x, hm⟩, hx, mem_range_self _⟩

theorem denseIsolatedPoints (hd : Dense D) : DenseIsolatedPoints (Space D) :=
  (dense_tips hd).mono (by rintro _ ⟨d, rfl⟩; exact open_tip D d)

theorem separable (hc : D.Countable) (hd : Dense D) : SeparableSpace (Space D) := by
  let := hc.to_subtype
  exact ⟨⟨_, countable_range _, (dense_tips hd)⟩⟩

variable (D)

instance [FirstCountableTopology X] : FirstCountableTopology (Space D) := by
  have : FirstCountableTopology (PrivateExtension X) := firstCountable_iff.mpr inferInstance
  infer_instance

instance [LocallyCompactSpace X] : LocallyCompactSpace (Space D) := by
  have : LocallyCompactSpace (PrivateExtension X) := locallyCompact_iff.mpr inferInstance
  exact (closed_carrier D).locallyCompactSpace

instance [PseudonormalSpace X] : PseudonormalSpace (Space D) := by
  have : PseudonormalSpace (PrivateExtension X) := pseudonormal_iff.mpr inferInstance
  exact PseudonormalSpace.of_isClosedEmbedding (closed_carrier D).isClosedEmbedding_subtypeVal

instance [PreconnectedSpace X] : PreconnectedSpace (Space D) := by
  refine preconnectedSpace_iff_clopen.mpr fun U hu ↦ ?_
  have he : U = forget D ⁻¹' (old D ⁻¹' U) := by
    ext p
    exact ⟨fun h ↦ (specializes_old D p).mem_closed hu.isClosed h,
      fun h ↦ (specializes_old D p).mem_open hu.isOpen h⟩
  rw [he]
  rcases isClopen_iff.mp (hu.preimage (closed_old D).continuous) with h | h <;> simp [h]

theorem not_collectionwiseHausdorff (h : ¬ CollectionwiseHausdorffSpace X) :
    ¬ CollectionwiseHausdorffSpace (Space D) :=
  fun _ ↦ h (CollectionwiseHausdorffSpace.of_closedEmbedding (closed_old D))

theorem not_pseudocompact (h : ¬ PseudocompactSpace X) : ¬ PseudocompactSpace (Space D) :=
  fun _ ↦ h (PseudocompactSpace.of_surjective (continuous_forget D) (surjective_forget D))

end TopologyByExample.DensePrivateLeaves
