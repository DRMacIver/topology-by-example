/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Homology.Product

/-!
# Vanishing on the overlaps of the three tori

Two distinct tori meet in a product of a circle and an interval.
Contracting the interval shows directly that a class inserted from
one torus projects to zero on the other.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover.Core

open CubeManifold (Cubes cut incl cut_val hm)

private theorem retract {i : V} (hi : i ∈ B) (h : A ⊆ A ∪ {i}) :
    ((incl (adj := graph) h).comp (cut h)).Homotopic (ContinuousMap.id _) := by
  apply CubeManifold.homotopic_of_clique
  intro x
  refine ⟨insert i {v | |x.val v| ≠ 1}, ?_, ?_⟩
  · have sub (v : V) (hv : |x.val v| ≠ 1) (ne : v ≠ i) : v ∈ A := by
      by_contra hc
      exact hv (by rw [x.property.2.1 v (by simp [hc, ne]), abs_one])
    intro u hu v hv ne
    rcases hu with rfl | hu <;> rcases hv with rfl | hv
    · contradiction
    · exact (adjacent v (sub v hv ne.symm) _ hi).2
    · exact (adjacent u (sub u hu ne) _ hi).1
    · exact x.property.2.2 u v ne hu hv
  · intro v hv
    have ne : v ≠ i := fun e ↦ hv (Or.inl e)
    have he : |x.val v| = 1 := of_not_not fun hn ↦ hv (Or.inr hn)
    have e : (cut h x).val v = x.val v := by
      by_cases hA : v ∈ A
      · exact cut_val h _ hA
      · exact ((cut h x).property.2.1 v hA).trans (x.property.2.1 v (by simp [hA, ne])).symm
    exact ⟨e, e.symm ▸ he⟩

theorem overlap {i : V} (hi : i ∈ B) : Subsingleton (H (A ∪ {i}) 2) := by
  have := CubeManifold.circle_high (adj := graph) (u := (0 : V)) (v := 2)
    (by decide) (by decide) (by decide) (n := 2) le_rfl
  let h : A ⊆ A ∪ {i} := Set.subset_union_left
  have he (z : H (A ∪ {i}) 2) : z = hm (incl h) 2 (hm (cut h) 2 z) := by
    rw [← CubeManifold.hm_comp, CubeManifold.hm_homotopic (retract hi h),
      CubeManifold.hm_id]
  exact ⟨fun x y ↦ (he x).trans ((congrArg (hm (incl h) 2) (Subsingleton.elim _ _)).trans
    (he y).symm)⟩

private theorem factor {U W : Set V} (h : U ⊆ T) (k : W ⊆ T) :
    (cut (adj := graph) h).comp (incl k) =
      (incl (Set.inter_subset_left (s := U) (t := W))).comp (cut Set.inter_subset_right) := by
  apply ContinuousMap.ext
  intro x
  apply Subtype.ext
  funext i
  change (cut h (incl k x)).val i = (cut (Set.inter_subset_right (s := U) (t := W)) x).val i
  by_cases hi : i ∈ U
  · rw [cut_val h _ hi]
    by_cases hj : i ∈ W
    · exact (cut_val _ x (show i ∈ U ∩ W from ⟨hi, hj⟩)).symm
    · exact (x.property.2.1 i hj).trans
        ((cut (Set.inter_subset_right (s := U) (t := W)) x).property.2.1 i (fun e ↦ hj e.2)).symm
  · exact ((cut h _).property.2.1 i hi).trans
      ((cut (Set.inter_subset_right (s := U) (t := W)) x).property.2.1 i (fun e ↦ hi e.1)).symm

theorem project_other {U W : Set V} (h : U ⊆ T) (k : W ⊆ T)
    {i : V} (hi : i ∈ B) (e : U ∩ W = A ∪ {i}) (z : H W 2) :
    projectH h 2 (insertH k 2 z) = 0 := by
  have hs : Subsingleton (H (U ∩ W) 2) := by rw [e]; exact overlap hi
  rw [projectH, insertH, ← CubeManifold.hm_comp, factor, CubeManifold.hm_comp,
    Subsingleton.elim (hm _ 2 z) 0, map_zero]

end TopologyByExample.PolygonCover.Core
