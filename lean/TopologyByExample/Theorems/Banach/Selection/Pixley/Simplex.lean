/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Pixley.Face
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Compact faces of a simplicial realization

Use the product topology on barycentric coordinates within a face.
The weak topology on the realization tests continuity separately on
each face. Every point has a least supporting face, given by its
nonzero coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.Banach.FaceExtension

variable {V : Type*} {S K : Set (Finset V)}

/-- Realization by nonnegative barycentric coordinates. -/
abbrev Realization (V : Type*) (S : Set (Finset V)) :=
  {t : V → ℝ // (∀ v, 0 ≤ t v) ∧
    ∃ s ∈ S, (∀ v, t v ≠ 0 → v ∈ s) ∧ ∑ v ∈ s, t v = 1}

/-- Weak topology of the simplicial realization. -/
abbrev weakTopology (V : Type*) (S : Set (Finset V)) : TopologicalSpace (Realization V S) :=
  TopologicalSpace.generateFrom {U : Set (Realization V S) |
    ∀ s ∈ S, IsOpen ((Subtype.val : {t : Realization V S | ∀ v, t.val v ≠ 0 → v ∈ s} →
      Realization V S) ⁻¹' U)}

/-- The part of a realization supported on a given family of faces. -/
def subcomplex (S K : Set (Finset V)) : Set (Realization V S) :=
  {t | ∃ s ∈ K, (∀ v, t.val v ≠ 0 → v ∈ s) ∧ ∑ v ∈ s, t.val v = 1}

/-- Finite support of barycentric coordinates. -/
def support (x : Realization V S) :=
  Set.Finite.toFinset (s := {i | x.val i ≠ 0}) (by
    obtain ⟨s, _, h, _⟩ := x.property.2
    exact s.finite_toSet.subset fun i hi ↦ h i hi)

@[simp] theorem mem_support {x : Realization V S} {i : V} :
    i ∈ support x ↔ x.val i ≠ 0 := Set.Finite.mem_toFinset _

theorem mem_face_iff {x : Realization V S} {s : Finset V} :
    x ∈ face support s ↔ ∀ i, x.val i ≠ 0 → i ∈ s :=
  ⟨fun h _ hi ↦ h (mem_support.mpr hi), fun h _ hi ↦ h _ (mem_support.mp hi)⟩

theorem sum_support (x : Realization V S) : ∑ i ∈ support x, x.val i = 1 := by
  obtain ⟨s, _, hs, he⟩ := x.property.2
  exact (Finset.sum_subset (mem_face_iff.mpr hs : support x ⊆ s)
    (fun i _ hi ↦ not_not.mp (mt mem_support.mpr hi))).trans he

theorem sum_face {x : Realization V S} {s : Finset V} (hx : x ∈ face support s) :
    ∑ i ∈ s, x.val i = 1 :=
  (Finset.sum_subset hx (fun _ _ hi ↦ not_not.mp (mt mem_support.mpr hi))).symm.trans
    (sum_support x)

theorem support_nonempty (x : Realization V S) : (support x).Nonempty := by
  by_contra! hx
  simpa [hx] using sum_support x

theorem support_mem (h : ∀ s ∈ S, ∀ t : Finset V, t.Nonempty → t ⊆ s → t ∈ S)
    (x : Realization V S) : support x ∈ S := by
  obtain ⟨s, hs, hsub, _⟩ := x.property.2
  exact h s hs _ (support_nonempty x) (mem_face_iff.mpr hsub)

/-- Each face is compact in the product topology. -/
theorem isCompact_face {s : Finset V} (hs : s ∈ S) :
    IsCompact (face (support (S := S)) s) := by
  rw [Subtype.isCompact_iff]
  let B := {t : V → ℝ | ∀ i, t i ∈ Icc (0 : ℝ) 1}
  let A := {t : V → ℝ | ∀ i ∉ s, t i = 0}
  let D := {t : V → ℝ | ∑ i ∈ s, t i = 1}
  have hB : IsCompact B := isCompact_pi_infinite fun _ ↦ isCompact_Icc
  have hA : IsClosed A := by
    simp only [A, ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply i) continuous_const
  have hD : IsClosed D := isClosed_eq
    (continuous_finsetSum _ fun i _ ↦ continuous_apply i) continuous_const
  have he : Subtype.val '' (face (support (S := S)) s) = B ∩ A ∩ D := by
    ext t
    constructor
    · rintro ⟨x, hx, rfl⟩
      have hz (i) (hi : i ∉ s) : x.val i = 0 :=
        not_not.mp (mt (mem_face_iff.mp hx i) hi)
      refine ⟨⟨fun i ↦ ⟨x.property.1 i, ?_⟩, hz⟩, sum_face hx⟩
      by_cases hi : i ∈ s
      · exact (Finset.single_le_sum (f := x.val) (fun i _ ↦ x.property.1 i) hi).trans_eq
          (sum_face hx)
      rw [hz i hi]
      exact zero_le_one
    · rintro ⟨⟨hb, ha⟩, hd⟩
      have h (i) (hi : t i ≠ 0) : i ∈ s := by_contra fun h ↦ hi (ha _ h)
      exact ⟨⟨t, fun i ↦ (hb i).1, s, hs, h, hd⟩, mem_face_iff.mpr h, rfl⟩
  rw [he]
  exact (hB.inter_right hA).inter_right hD

theorem continuous_face_inclusion {s : Finset V} (hs : s ∈ S) :
    @Continuous (face (support (S := S)) s) (Realization V S) _
      (weakTopology V S) Subtype.val := by
  have he : face (support (S := S)) s =
      {x : Realization V S | ∀ i, x.val i ≠ 0 → i ∈ s} := Set.ext (fun _ ↦ mem_face_iff)
  rw [he]
  exact continuous_generateFrom_iff.mpr fun U h ↦ h s hs

/-- A map out of the weak realization is continuous if its
restrictions to the faces are continuous. -/
theorem continuous_of_faces {E : Type*} [TopologicalSpace E] {f : Realization V S → E}
    (h : ∀ s ∈ S, ContinuousOn f (face support s)) :
    @Continuous (Realization V S) E (weakTopology V S) _ f := by
  refine continuous_def.mpr fun U hu ↦ TopologicalSpace.GenerateOpen.basic _ ?_
  intro s hs
  have he : {x : Realization V S | ∀ i, x.val i ≠ 0 → i ∈ s} =
      face support s := Set.ext (fun _ ↦ mem_face_iff.symm)
  rw [he]
  exact hu.preimage (continuousOn_iff_continuous_domRestrict.mp (h s hs))

end TopologyByExample.Banach.FaceExtension
