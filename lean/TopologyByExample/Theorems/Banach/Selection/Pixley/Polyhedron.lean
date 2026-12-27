/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Pixley.Carrier
public import TopologyByExample.Theorems.Banach.Selection.Pixley.Simplex
public import Mathlib.Analysis.Convex.Topology

/-!
# Extension preserving facewise closed convex hulls

On a subcomplex containing all vertices, prescribe a continuous
map into a Banach space. Extend over the whole complex so that
on each face all values lie in the closed convex hull of those
already prescribed on that face.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.Banach.FaceExtension

variable {V E : Type*} {S K : Set (Finset V)} [NormedAddCommGroup E]
  [NormedSpace ℝ E] [CompleteSpace E]

/-- The topology of the subcomplex induced from the weak topology. -/
abbrev subcomplexTopology (S K : Set (Finset V)) : TopologicalSpace (subcomplex S K) :=
  @instTopologicalSpaceSubtype _ (· ∈ subcomplex S K) (weakTopology V S)

/-- Partial values occurring on one face. -/
def faceValues (g : subcomplex S K → E) (s : Finset V) : Set E :=
  g '' {x | x.val ∈ face support s}

omit [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] in
theorem faceValues_nonempty (hS : ∀ s ∈ S, s.Nonempty ∧
    ∀ t : Finset V, t.Nonempty → t ⊆ s → t ∈ S)
    (hv : ∀ i, {i} ∈ S → {i} ∈ K)
    (g : subcomplex S K → E) {s : Finset V} (hs : s ∈ S) : (faceValues g s).Nonempty := by
  classical
  obtain ⟨i, hi⟩ := (hS s hs).1
  have hm : ({i} : Finset V) ∈ S :=
    (hS s hs).2 _ (Finset.singleton_nonempty _) (Finset.singleton_subset_iff.mpr hi)
  let t (j : V) : ℝ := if j = i then 1 else 0
  have ht (j) (hj : t j ≠ 0) : j ∈ ({i} : Finset V) :=
    Finset.mem_singleton.mpr (by_contra fun h ↦ hj (ite_eq_right h))
  have he : ∑ j ∈ ({i} : Finset V), t j = 1 := by simp [t]
  let x : Realization V S := ⟨t, fun j ↦ by unfold t; split <;> simp, _, hm, ht, he⟩
  have hx : x ∈ subcomplex S K := ⟨_, hv i hm, ht, he⟩
  exact ⟨g ⟨x, hx⟩, ⟨x, hx⟩, face_mono _ (Finset.singleton_subset_iff.mpr hi)
    (mem_face_iff.mpr ht), rfl⟩

omit [NormedSpace ℝ E] [CompleteSpace E] in
private theorem continuousOn_of_partial
    {g : subcomplex S K → E}
    (hg : @Continuous _ _ (subcomplexTopology S K) _ g)
    {f : Realization V S → E} (he : ∀ x : subcomplex S K, f x.val = g x)
    {s : Finset V} (hs : s ∈ S) (hsub : face support s ⊆ subcomplex S K) :
    ContinuousOn f (face support s) := by
  let a : face (support (S := S)) s → subcomplex S K :=
    fun x ↦ ⟨x.val, hsub x.property⟩
  have ha : @Continuous _ _ _ (subcomplexTopology S K) a :=
    @Continuous.subtype_mk _ _ (weakTopology V S) _ _ _ (continuous_face_inclusion hs) _
  have hga := @Continuous.comp _ _ _ _ (subcomplexTopology S K) _ _ _ hg ha
  exact continuousOn_iff_continuous_domRestrict.mpr (hga.congr fun x ↦ (he (a x)).symm)

/-- A Banach-valued extension preserving the closed convex hull of
the prescribed values separately on every face. -/
theorem exists_hull_extension (hS : ∀ s ∈ S, s.Nonempty ∧
    ∀ t : Finset V, t.Nonempty → t ⊆ s → t ∈ S)
    (hk : ∀ s ∈ K, ∀ t : Finset V, t.Nonempty → t ⊆ s → t ∈ K)
    (hv : ∀ i, {i} ∈ S → {i} ∈ K)
    {g : subcomplex S K → E}
    (hg : @Continuous _ _ (subcomplexTopology S K) _ g) :
    ∃ f : Realization V S → E, @Continuous _ _ (weakTopology V S) _ f ∧
      (∀ x : subcomplex S K, f x.val = g x) ∧
      ∀ s ∈ S, MapsTo f (face support s) (closedConvexHull ℝ (faceValues g s)) := by
  classical
  let z (x : Realization V S) := if h : x ∈ subcomplex S K then g ⟨x, h⟩ else 0
  have he (x : subcomplex S K) : z x.val = g x := dite_eq_left x.property
  let C (s : Finset V) := closedConvexHull ℝ (faceValues g s)
  have hn (s) (hs : s ∈ S) : (C s).Nonempty ∧ Convex ℝ (C s) ∧ IsClosed (C s) :=
    ⟨(faceValues_nonempty hS hv g hs).mono subset_closedConvexHull,
      convex_closedConvexHull, isClosed_closedConvexHull⟩
  have hmono (s t) (h : s ⊆ t) : C s ⊆ C t :=
    (closedConvexHull ℝ).monotone (image_mono fun _ hx ↦ face_mono _ h hx)
  have hz (s) (hs : s ∈ S) (hs' : s ∈ K) :
      ContinuousOn z (face support s) ∧ MapsTo z (face support s) (C s) := by
    have hsub : face support s ⊆ subcomplex S K :=
      fun _ hx ↦ ⟨s, hs', mem_face_iff.mp hx, sum_face hx⟩
    refine ⟨continuousOn_of_partial hg he hs hsub, fun x hx ↦ subset_closedConvexHull ?_⟩
    exact ⟨⟨x, hsub hx⟩, hx, (he ⟨x, hsub hx⟩).symm⟩
  obtain ⟨f, hf, hfg⟩ := exists_extension
    (support_mem fun s hs ↦ (hS s hs).2)
    (fun s h t ht ↦ hk s h t (hS t ht).1)
    (fun _ hs ↦ isCompact_face hs) hn (fun s _ t _ ↦ hmono s t) hz
  refine ⟨f, continuous_of_faces (fun s hs ↦ (hf _ hs).1), fun x ↦ ?_,
    fun s hs ↦ (hf s hs).2⟩
  obtain ⟨s, hs, h, _⟩ := x.property
  exact (hfg x.val (hk s hs _ (support_nonempty x.val) (mem_face_iff.mpr h))).trans (he x)

end TopologyByExample.Banach.FaceExtension
