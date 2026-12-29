/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Pixley.Simplex
public import TopologyByExample.Theorems.PL.Realization.Faces
import Mathlib.Tactic.TypeStar

/-!
# The weak realization of an abstract simplicial complex

The weak topology tests openness on each finite face. Use a separate type so that the
topology on the source of each face inclusion is the ordinary topology of barycentric
coordinates. The weights and the weak topology are those of `Banach.FaceExtension`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set Topology Banach

variable {V : Type*} {K : PreAbstractSimplicialComplex V} {s : Finset V}

/-- The geometric realization of an arbitrary simplicial complex, with its weak topology. -/
def WeakRealization (K : PreAbstractSimplicialComplex V) :=
  FaceExtension.Realization V K.faces

namespace WeakRealization

instance (K : PreAbstractSimplicialComplex V) : TopologicalSpace (WeakRealization K) :=
  FaceExtension.weakTopology V K.faces

/-- The underlying coordinates, viewed in the product topology on the realization. -/
def coordinates (x : WeakRealization K) : FaceExtension.Realization V K.faces := x

/-- The barycentric weights of a point in the weak realization. -/
def weight (x : WeakRealization K) : V → ℝ := x.coordinates.val

@[ext]
theorem ext {x y : WeakRealization K} (h : ∀ i, x.weight i = y.weight i) : x = y :=
  Subtype.ext (funext h)

theorem nonneg (x : WeakRealization K) (i : V) : 0 ≤ x.weight i :=
  x.coordinates.property.1 i

/-- The unique face whose relative interior contains this point. -/
def support (x : WeakRealization K) : Finset V := FaceExtension.support x.coordinates

@[simp] theorem mem_support {x : WeakRealization K} {i : V} :
    i ∈ x.support ↔ x.weight i ≠ 0 := FaceExtension.mem_support

theorem mem_support_iff_pos {x : WeakRealization K} {i : V} :
    i ∈ x.support ↔ 0 < x.weight i :=
  mem_support.trans (x.nonneg i).lt_iff_ne'.symm

theorem support_mem (x : WeakRealization K) : x.support ∈ K :=
  FaceExtension.support_mem (S := K.faces) (fun _ hs _ ht h ↦ face_of_subset hs h ht)
    x.coordinates

theorem sum_support (x : WeakRealization K) : ∑ i ∈ x.support, x.weight i = 1 :=
  FaceExtension.sum_support x.coordinates

theorem sum_of_subset (x : WeakRealization K) (h : x.support ⊆ s) :
    ∑ i ∈ s, x.weight i = 1 :=
  FaceExtension.sum_face (x := x.coordinates) h

/-- All points supported in the given vertex set. If the set is a face, this is its
closed simplex in the weak realization. -/
def simplex (K : PreAbstractSimplicialComplex V) (s : Finset V) : Set (WeakRealization K) :=
  {x | x.support ⊆ s}

/-- The ordinary closed simplex before mapping into the weak realization. -/
abbrev ProductFace (K : PreAbstractSimplicialComplex V) (s : Finset V) :=
  FaceExtension.face (FaceExtension.support (S := K.faces)) s

/-- The canonical map from an ordinary face to the weak realization. -/
def faceInclusion (K : PreAbstractSimplicialComplex V) (s : Finset V)
    (x : ProductFace K s) : WeakRealization K := x.val

theorem continuous_faceInclusion (hs : s ∈ K) : Continuous (faceInclusion K s) :=
  FaceExtension.continuous_face_inclusion hs

theorem range_faceInclusion (K : PreAbstractSimplicialComplex V) (s : Finset V) :
    range (faceInclusion K s) = simplex K s := by
  ext x
  exact ⟨by rintro ⟨y, rfl⟩; exact y.property, fun h ↦ ⟨⟨x, h⟩, rfl⟩⟩

/-- Continuity of a map out of the weak realization is tested on the ordinary faces. -/
theorem continuous_iff {Y : Type*} [TopologicalSpace Y] {f : WeakRealization K → Y} :
    Continuous f ↔ ∀ s ∈ K, Continuous (f ∘ faceInclusion K s) :=
  ⟨fun h _ hs ↦ h.comp (continuous_faceInclusion hs),
    fun h ↦ FaceExtension.continuous_of_faces (S := K.faces)
      fun s hs ↦ continuousOn_iff_continuous_domRestrict.mpr (h s hs)⟩

theorem continuous_coordinates (K : PreAbstractSimplicialComplex V) :
    Continuous (coordinates (K := K)) :=
  continuous_iff.mpr fun _ _ ↦ continuous_subtypeVal

theorem continuous_weight (K : PreAbstractSimplicialComplex V) (i : V) :
    Continuous fun x : WeakRealization K ↦ x.weight i :=
  (continuous_apply i).comp (continuous_subtypeVal.comp (continuous_coordinates K))

instance (K : PreAbstractSimplicialComplex V) : T2Space (WeakRealization K) :=
  T2Space.of_injective_continuous (f := weight) (fun _ _ h ↦ ext (congrFun h))
    (continuous_pi (continuous_weight K))

/-- A map into a single closed simplex is continuous whenever each weight is continuous. -/
theorem continuous_of_simplex {Y : Type*} [TopologicalSpace Y] {f : Y → WeakRealization K}
    (hs : s ∈ K) (h : ∀ y, (f y).support ⊆ s) (hc : ∀ i, Continuous fun y ↦ (f y).weight i) :
    Continuous f := by
  let g : Y → ProductFace K s := fun y ↦ ⟨(f y).coordinates, h y⟩
  have hg : Continuous g := by
    apply Continuous.subtype_mk
    exact (continuous_pi hc).subtype_mk (fun y ↦ (f y).coordinates.property)
  exact (continuous_faceInclusion hs).comp hg

theorem isCompact_face (hs : s ∈ K) : IsCompact (simplex K s) := by
  have : CompactSpace (ProductFace K s) :=
    isCompact_iff_compactSpace.mp (FaceExtension.isCompact_face hs)
  rw [← range_faceInclusion]
  exact isCompact_range (continuous_faceInclusion hs)

/-- Even when the specified finite set is not a face, the points supported there form
a compact set, as a finite union of closed simplices. -/
theorem isCompact_simplex (K : PreAbstractSimplicialComplex V) (s : Finset V) :
    IsCompact (simplex K s) := by
  let S := {t : Finset V | t ∈ K ∧ t ⊆ s}
  have hf : S.Finite :=
    s.powerset.finite_toSet.subset fun _ h ↦ Finset.mem_powerset.mpr h.2
  have he : simplex K s = ⋃ t ∈ S, simplex K t := by
    ext x
    constructor
    · intro hx
      exact mem_biUnion ⟨x.support_mem, hx⟩ (Finset.Subset.refl x.support)
    · intro hx
      obtain ⟨t, ht, h⟩ := mem_iUnion₂.mp hx
      exact Finset.Subset.trans h ht.2
  rw [he]
  exact hf.isCompact_biUnion fun _ h ↦ isCompact_face h.1

/-- The topology of the realization is the weak topology with respect to its simplices. -/
theorem isClosed_iff {A : Set (WeakRealization K)} :
    IsClosed A ↔ ∀ s ∈ K, IsClosed (A ∩ simplex K s) := by
  refine ⟨fun h _ hs ↦ h.inter (isCompact_face hs).isClosed, fun h ↦ ?_⟩
  apply isOpen_compl_iff.mp
  refine TopologicalSpace.GenerateOpen.basic _ ?_
  intro s hs
  have he : {x : FaceExtension.Realization V K.faces | ∀ i, x.val i ≠ 0 → i ∈ s} =
      ProductFace K s := Set.ext fun _ ↦ FaceExtension.mem_face_iff.symm
  rw [he]
  have hc := (h s hs).preimage (continuous_faceInclusion hs)
  have heq : faceInclusion K s ⁻¹' (A ∩ simplex K s) = faceInclusion K s ⁻¹' A :=
    Set.ext fun y ↦ and_iff_left y.property
  rw [heq] at hc
  exact hc.isOpen_compl

end WeakRealization

end TopologyByExample.PL
