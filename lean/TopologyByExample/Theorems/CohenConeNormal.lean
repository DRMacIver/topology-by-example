/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CohenModifiedPlank
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.UniformConeCovering
import Mathlib.Tactic.TypeStar

/-!
# Collectionwise normality of the uniform cone over Cohen's modified ordinal plank

A discrete family meets a countably compact subspace in only finitely many members.
In a normal space, this lets us extend disjoint open expansions from an open subspace
whose complement is covered by a countably compact set. In the cone, the subcone over
the top edge is countably compact and the remaining open subspace is metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y C : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace C]

/-- A normal space covered by a countably compact image and an open copy of a
collectionwise normal space is collectionwise normal. -/
theorem collectionwiseNormal_of_countablyCompact_and_openEmbedding
    [NormalSpace X] [CountablyCompactSpace C] [CollectionwiseNormalSpace Y]
    {f : C → X} {g : Y → X} (hf : Continuous f) (hg : IsOpenEmbedding g)
    (hcover : ∀ x, x ∈ range f ∨ x ∈ range g) : CollectionwiseNormalSpace X where
  expand S hc hd := by
    classical
    let F (i : S) := i.val
    have hF (i : S) : IsClosed (F i) := hc _ i.property
    let I := {i : S | (f ⁻¹' F i).Nonempty}
    have hI : I.Finite :=
      (hd.locallyFinite.preimage_continuous hf).finite_nonempty_of_countablyCompactSpace
    have hD : IsDiscreteFamily (fun i ↦ g ⁻¹' F i) := by
      intro y
      obtain ⟨W, ho, hy, hw⟩ := hd (g y)
      refine ⟨g ⁻¹' W, ho.preimage hg.continuous, hy, ?_⟩
      rintro i j ⟨a, ha, hai⟩ ⟨b, hb, hbj⟩
      exact hw i j ⟨g a, ha, hai⟩ ⟨g b, hb, hbj⟩
    obtain ⟨V, hv, hFV, hVV⟩ := CollectionwiseNormalSpace.disjoint_open_expansion
      _ (fun i ↦ (hF i).preimage hg.continuous) hD
    have hs (i : S) : F i ⊆ (⋃ j ∈ ({i} : Set S)ᶜ, F j)ᶜ := by
      intro x hx h
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
      exact disjoint_left.mp (hd.pairwiseDisjoint (show j ≠ i from hj)) hxj hx
    choose U hu hFU hcl using fun i ↦ normal_exists_closure_subset (hF i)
      (hd.isClosed_biUnion hF _).isOpen_compl (hs i)
    let A (i : S) := if i ∈ I then U i else g '' V i
    let W (i : S) := A i \ ⋃ j ∈ I \ {i}, closure (U j)
    refine ⟨W, ?_, ?_, ?_⟩
    · intro i
      have ho : IsOpen (A i) := by
        unfold A
        split
        · exact hu i
        · exact hg.isOpenMap _ (hv i)
      exact ho.sdiff (hI.sdiff.isClosed_biUnion fun _ _ ↦ isClosed_closure)
    · intro i x hx
      constructor
      · unfold A
        split
        · exact hFU i hx
        · rename_i hi
          rcases hcover x with ⟨a, rfl⟩ | ⟨b, rfl⟩
          · exact (hi ⟨a, hx⟩).elim
          · exact ⟨b, hFV i hx, rfl⟩
      · intro h
        obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
        exact hcl j hxj (mem_iUnion₂.mpr ⟨i, (show j ≠ i from hj.2).symm, hx⟩)
    · have avoid {i j : S} (hij : i ≠ j) (hi : i ∈ I) : Disjoint (W i) (W j) := by
        apply disjoint_left.mpr
        intro x hxi hxj
        have hx : x ∈ U i := by simpa only [A, ite_eq_left hi] using hxi.1
        exact hxj.2 (mem_iUnion₂.mpr ⟨i, ⟨hi, hij⟩, subset_closure hx⟩)
      intro i j hij
      by_cases hi : i ∈ I
      · exact avoid hij hi
      by_cases hj : j ∈ I
      · exact (avoid hij.symm hj).symm
      apply Disjoint.mono (sdiff_subset (s := A i)) (sdiff_subset (s := A j))
      simpa only [A, ite_eq_right hi, ite_eq_right hj] using
        disjoint_image_of_injective hg.injective (hVV hij)

/-- A normal base consisting of a countably compact set and isolated points
has a collectionwise normal uniform-height cone. -/
theorem UniformCone.collectionwiseNormal_of_isCountablyCompact [NormalSpace X]
    {K : Set X} (hK : IsCountablyCompact K) (hiso : ∀ x ∉ K, IsOpen ({x} : Set X)) :
    CollectionwiseNormalSpace (UniformCone X) := by
  have : CountablyParacompactSpace X :=
    countablyParacompactSpace_of_isCountablyCompact hK hiso
  have : NormalSpace (UniformCone X) := UniformCone.normalSpace_of_countablyParacompactSpace
  have : CountablyCompactSpace (UniformCone K) :=
    UniformCone.countablyCompactSpace_iff.mpr (isCountablyCompact_iff_countablyCompactSpace.mp hK)
  let D := Kᶜ
  have ho : IsOpen D := isOpen_iff_forall_mem_open.mpr fun x hx ↦
    ⟨{x}, singleton_subset_iff.mpr hx, hiso x hx, rfl⟩
  have : DiscreteTopology D := discreteTopology_subtype_iff'.mpr fun x hx ↦
    ⟨{x}, hiso x hx, singleton_inter_of_mem hx⟩
  have : ParacompactSpace (D × ConeHeight) := paracompactSpace_of_pseudoMetrizableSpace
  have : CollectionwiseNormalSpace (D × ConeHeight) :=
    collectionwiseNormalSpace_of_paracompactSpace
  let f : UniformCone K → UniformCone X := Option.map (Prod.map Subtype.val id)
  have hf : Continuous f := by
    apply continuous_def.mpr
    intro U hU
    obtain ⟨ho, hs⟩ := (UniformCone.isOpen_iff _).mp hU
    refine (UniformCone.isOpen_iff _).mpr ⟨?_, ?_⟩
    · exact ho.preimage (continuous_subtypeVal.prodMap (continuous_id (X := ConeHeight)))
    · intro hx
      obtain ⟨ε, hε, h⟩ := hs hx
      exact ⟨ε, hε, fun p hp ↦ h (p.1.val, p.2) hp⟩
  have hg := UniformCone.isOpenEmbedding_of.comp
    (ho.isOpenEmbedding_subtypeVal.prodMap (IsOpenEmbedding.id (X := ConeHeight)))
  apply collectionwiseNormal_of_countablyCompact_and_openEmbedding hf hg
  rintro (_ | ⟨x, t⟩)
  · exact Or.inl ⟨UniformCone.apex, rfl⟩
  by_cases hx : x ∈ K
  · exact Or.inl ⟨UniformCone.of (⟨x, hx⟩, t), rfl⟩
  · exact Or.inr ⟨(⟨x, hx⟩, t), rfl⟩

/-- The top edge supplies a countably compact set containing all nonisolated points. -/
theorem CohenModifiedPlank.collectionwiseNormal_cone :
    CollectionwiseNormalSpace (UniformCone CohenModifiedPlank) := by
  have hK : IsCountablyCompact (range CohenModifiedPlank.edge) := by
    simpa only [image_univ] using
      (isCountablyCompact_univ_iff.mpr (inferInstance : CountablyCompactSpace OmegaOne)).image
        CohenModifiedPlank.continuous_edge
  apply UniformCone.collectionwiseNormal_of_isCountablyCompact hK
  intro x hx
  apply CohenModifiedPlank.isOpen_singleton
  intro he
  exact hx ⟨(CohenModifiedPlank.toProd x).1, CohenModifiedPlank.toProd.injective
    (Prod.ext rfl he.symm)⟩

end TopologyByExample
