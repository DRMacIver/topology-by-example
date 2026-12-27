/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Pixley.Polyhedron
public import TopologyByExample.Theorems.Banach.Selection.Pixley.Control

/-!
# Uniform extension on arbitrary simplicial complexes

For a retract of a closed convex set with a uniform displacement
estimate, small partial maps on subcomplexes containing all vertices
admit extensions with prescribed diameter bound on each face.
Neither the dimension nor the number of faces occurs in the estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set
open TopologyByExample.Banach.FaceExtension

namespace TopologyByExample.Banach.ControlledRetraction

variable {V E : Type*} {S K : Set (Finset V)} [NormedAddCommGroup E]
  [NormedSpace ℝ E] [CompleteSpace E] {A : Set E} (R : ControlledRetraction A)

include R in
/-- Extend a small partial map to the whole weak realization
with a simultaneous diameter bound on all faces. -/
theorem exists_polyhedral_extension {ε : ℝ} (hp : 0 < ε)
    (hS : ∀ s ∈ S, s.Nonempty ∧ ∀ t : Finset V, t.Nonempty → t ⊆ s → t ∈ S)
    (hk : ∀ s ∈ K, ∀ t : Finset V, t.Nonempty → t ⊆ s → t ∈ K)
    (hv : ∀ i, {i} ∈ S → {i} ∈ K)
    {g : subcomplex S K → E}
    (hg : @Continuous _ _ (subcomplexTopology S K) _ g) (hm : ∀ x, g x ∈ A)
    (hd : ∀ s ∈ S, ∀ x y : subcomplex S K,
      (∀ i, x.val.val i ≠ 0 → i ∈ s) → (∀ i, y.val.val i ≠ 0 → i ∈ s) →
      dist (g x) (g y) < tolerance ε) :
    ∃ f : Realization V S → E, @Continuous _ _ (weakTopology V S) _ f ∧
      (∀ x, f x ∈ A) ∧ (∀ x : subcomplex S K, f x.val = g x) ∧
      ∀ s ∈ S, ∀ x y : Realization V S, (∀ i, x.val i ≠ 0 → i ∈ s) →
        (∀ i, y.val i ≠ 0 → i ∈ s) → dist (f x) (f y) < ε := by
  obtain ⟨u, hu, he, hface⟩ := exists_hull_extension hS hk hv hg
  have hsub (s : Finset V) : faceValues g s ⊆ A :=
    image_subset_iff.mpr fun x _ ↦ hm x
  refine ⟨R.r ∘ u, @Continuous.comp _ _ _ (weakTopology V S) _ _ _ _ R.continuous hu,
    fun x ↦ ?_, fun x ↦ (congrArg R.r (he x)).trans (R.fixes (hm x)),
    fun s hs x y hx hy ↦ ?_⟩
  · have hs := support_mem (fun s hs ↦ (hS s hs).2) x
    exact R.mapsTo (R.hull_subset (hsub _) (hface _ hs (Finset.Subset.refl _)))
  · refine R.dist_lt_of_mem_hull hp (faceValues_nonempty hS hv g hs) (hsub s) ?_
      (hface _ hs (mem_face_iff.mpr hx)) (hface _ hs (mem_face_iff.mpr hy))
    rintro _ ⟨z, hz, rfl⟩ _ ⟨w, hw, rfl⟩
    exact hd _ hs z w (mem_face_iff.mp hz) (mem_face_iff.mp hw)

end TopologyByExample.Banach.ControlledRetraction
