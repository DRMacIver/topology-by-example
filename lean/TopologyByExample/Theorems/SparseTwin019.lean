/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Metrizable.Urysohn
public import TopologyByExample.Theorems.ArcJoining

/-!
# `TopologyByExample.Theorems.SparseTwin019`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ArcSubspaceTools
section _Consolidated_001

/-!
# Arcs in images and open subspaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Metric

namespace TopologyByExample

/-- An injection continuous on an arc-connected subspace has arc-connected image there. -/
theorem injectivelyPathConnectedSpace_image_of_continuousOn {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {s : Set X} {f : X → Y} (hf : ContinuousOn f s)
    (hi : InjOn f s) (hs : InjectivelyPathConnectedSpace s) : InjectivelyPathConnectedSpace (f '' s)
        := by
  let g : s → f '' s := fun x ↦ ⟨f x, mem_image_of_mem _ x.property⟩
  apply injectivelyPathConnectedSpace_of_continuous_bijective (f := g) (hf.domRestrict.subtype_mk _)
  · exact fun x y h ↦ Subtype.ext (hi x.property y.property (congrArg Subtype.val h))
  · rintro ⟨_, x, hx, rfl⟩
    exact ⟨⟨x, hx⟩, rfl⟩

/-- An open chart carries a local basis of arc-connected open sets to its image. -/
theorem LocallyInjectivelyPathConnectedSpace.exists_open_image {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [LocallyInjectivelyPathConnectedSpace X]
    {f : X → Y} (hf : IsOpenEmbedding f) (x : X) {U : Set Y} (hU : IsOpen U) (hx : f x ∈ U) :
    ∃ V : Set Y, IsOpen V ∧ f x ∈ V ∧ V ⊆ U ∧ InjectivelyPathConnectedSpace V := by
  obtain ⟨W, hW, hxW, hWU, hA⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x (f ⁻¹' U)
    (hU.preimage hf.continuous) hx
  exact ⟨f '' W, hf.isOpenMap W hW, mem_image_of_mem _ hxW, image_subset_iff.mpr hWU,
    (Homeomorph.injectivelyPathConnectedSpace_iff (hf.isEmbedding.homeomorphImage W)).mp hA⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.HausdorffPathImage
section _Consolidated_002

/-!
# Hausdorff path images

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample
/-- A Hausdorff continuous image of a compact second-countable space is second countable. -/
theorem secondCountable_of_compact_surjection {A B : Type*}
    [TopologicalSpace A] [TopologicalSpace B] [CompactSpace A]
    [SecondCountableTopology A] [T2Space B] {f : A → B}
    (hf : Continuous f) (hs : Function.Surjective f) : SecondCountableTopology B := by
  classical
  let C := countableBasis A
  have hC := isBasis_countableBasis A
  let D := sUnion '' {s : Set (Set A) | s.Finite ∧ s ⊆ C}
  have hDc : D.Countable := (countable_ofPred_finite_subset (countable_countableBasis A)).image _
  let g : Set A → Set B := fun U ↦ (f '' Uᶜ)ᶜ
  have hbase : IsTopologicalBasis (g '' D) := by
    apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨U, ⟨s, ⟨hfin, hsub⟩, rfl⟩, rfl⟩
      exact (hf.isClosedMap _
        (isOpen_sUnion (fun V hV ↦ hC.isOpen (hsub hV))).isClosed_compl).isOpen_compl
    · intro y V hy hV
      let E := {U ∈ C | U ⊆ f ⁻¹' V}
      have hcover : f ⁻¹' {y} ⊆ ⋃ U ∈ E, U := by
        intro x hx
        have hxV : x ∈ f ⁻¹' V := by
          have he : f x = y := hx
          simpa [he] using hy
        obtain ⟨U, hUC, hxU, hUV⟩ := hC.mem_nhds_iff.mp ((hV.preimage hf).mem_nhds hxV)
        exact mem_iUnion₂.mpr ⟨U, ⟨hUC, hUV⟩, hxU⟩
      obtain ⟨s, hsE, hsfin, hscov⟩ :=
        (isClosed_singleton.preimage hf).isCompact.elim_finite_subcover_image (b := E) (c := id)
          (fun U hU ↦ hC.isOpen hU.1) hcover
      let U := ⋃₀ s
      have hUD : U ∈ D := ⟨s, ⟨hsfin, fun W hW ↦ (hsE hW).1⟩, rfl⟩
      refine ⟨g U, mem_image_of_mem g hUD, ?_, ?_⟩
      · rintro ⟨x, hx, hxy⟩
        exact hx (by
          simpa only [U, sUnion_eq_biUnion, id_eq] using
            hscov (show x ∈ f ⁻¹' {y} from hxy))
      · intro z hz
        obtain ⟨x, rfl⟩ := hs z
        have hxU : x ∈ U := by
          by_contra hx
          exact hz ⟨x, hx, rfl⟩
        obtain ⟨W, hWs, hxW⟩ := hxU
        exact (hsE hWs).2 hxW
  exact hbase.secondCountableTopology (hDc.image g)

variable {X : Type*} [TopologicalSpace X] [T2Space X] {x y : X}

/-- A path into a Hausdorff space is a quotient map onto its image. -/
theorem Path.isQuotientMap_rangeFactorization (p : Path x y) :
    IsQuotientMap (Set.rangeFactorization p) := by
  exact IsQuotientMap.of_surjective_continuous Set.rangeFactorization_surjective
    (p.continuous.subtype_mk (fun t ↦ mem_range_self t))

/-- The image of a path in a Hausdorff space is locally path connected. -/
theorem Path.locallyPathConnectedSpace_range (p : Path x y) :
    LocallyPathConnectedSpace (Set.range p) := by
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  exact (Path.isQuotientMap_rangeFactorization p).locallyPathConnectedSpace

omit [T2Space X] in
/-- The image of a path is compact. -/
theorem Path.compactSpace_range (p : Path x y) : CompactSpace (Set.range p) :=
  isCompact_iff_compactSpace.mp (isCompact_range p.continuous)

/-- The image of a path in a Hausdorff space is second countable. -/
theorem Path.secondCountableTopology_range (p : Path x y) :
    SecondCountableTopology (Set.range p) :=
  secondCountable_of_compact_surjection
    (p.continuous.subtype_mk (fun t ↦ mem_range_self t)) Set.rangeFactorization_surjective

/-- The image of a path in a Hausdorff space is metrizable. -/
theorem Path.metrizableSpace_range (p : Path x y) : MetrizableSpace (Set.range p) := by
  let := Path.compactSpace_range p
  let := Path.secondCountableTopology_range p
  infer_instance

omit [T2Space X] in
/-- If the image of a path is arc connected, its endpoints can be joined by an arc
in the ambient space. -/
theorem Path.arcJoined_of_injectivelyPathConnectedSpace_range (p : Path x y)
    [InjectivelyPathConnectedSpace (Set.range p)] : ArcJoined x y := by
  let a : Set.range p := ⟨x, ⟨0, p.source⟩⟩
  let b : Set.range p := ⟨y, ⟨1, p.target⟩⟩
  exact (show ArcJoined a b from InjectivelyPathConnectedSpace.exists_injective_path a b).map
    continuous_subtypeVal Subtype.val_injective

end TopologyByExample

end
end _Consolidated_002
