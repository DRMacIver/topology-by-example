/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphHomology
public import TopologyByExample.Theorems.DispersionCosets
import all TopologyByExample.Theorems.GraphHomology
import all TopologyByExample.Theorems.DispersionCosets
import all TopologyByExample.Theorems.DendriteDetection
import TopologyByExample.Theorems.SingularHomologyBase

/-!
# Rigidity of homotopic circles

The marked circle argument separates different images by their homology
classes. In a group, circles move by translations along any path, so their
images fill path components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CurveRank

open PolishSpaces CWComplexes

universe u

variable {X : Type u} [TopologicalSpace X] {e f : C(Circle, X)}

private theorem subset_of_class_eq (ht : Test X) (R : Type) [CommRing R] [Nontrivial R]
    (he : Injective e) (hf : Injective f) (h : circleClass R e = circleClass R f) :
    range e ⊆ range f := by
  rintro _ ⟨z, rfl⟩
  by_contra hn
  let c : Bool → C(Circle, X) := fun i ↦ if i then f else e
  have hi (i : Bool) : Injective (c i) := by cases i <;> assumption
  have hs (i j : Bool) (hij : i < j) : c i z ∉ range (c j) := by
    cases i <;> cases j <;> first | exact hn | contradiction
  exact Bool.false_ne_true ((independent_circles ht R c (fun _ ↦ z) hi hs).injective
    (a₁ := false) (a₂ := true) h)

/-- Equality of first homology classes over any nonzero commutative ring
forces two injective circle maps to have the same image. -/
theorem range_eq_of_class_eq (ht : Test X) (R : Type) [CommRing R] [Nontrivial R]
    (he : Injective e) (hf : Injective f) (h : circleClass R e = circleClass R f) :
    range e = range f :=
  Subset.antisymm (subset_of_class_eq ht R he hf h) (subset_of_class_eq ht R hf he h.symm)

/-- Free homotopy preserves the image of an injective circle map provided
the other end of the homotopy is also injective. -/
theorem range_eq_of_homotopic (ht : Test X) (he : Injective e) (hf : Injective f)
    (h : e.Homotopic f) : range e = range f := by
  apply range_eq_of_class_eq ht ℤ he hf
  let b : ULift.{u} Circle ≃ₜ Circle := Homeomorph.ulift
  unfold circleClass cycleClass
  rw [singularHomologyMap_congr_homotopic ℤ (h.comp (.refl b.toContinuousMap))]

/-- A self-map homotopic to the identity preserves each circle on which
its restriction is injective. -/
theorem image_circle_of_homotopic_id (ht : Test X) (he : Injective e) {g : C(X, X)}
    (hg : g.Homotopic (ContinuousMap.id X)) (hi : InjOn g (range e)) :
    g '' range e = range e := by
  rw [← range_comp]
  exact range_eq_of_homotopic (e := g.comp e) (f := e) ht (fun a b hab ↦
    he (hi (mem_range_self a) (mem_range_self b) hab)) he
    (hg.comp (.refl e))

variable [Group X] [IsTopologicalGroup X]

/-- Each translate of an injective circle in a group satisfying either
compact test fills the path component of its marked point. -/
theorem pathComponent_translate (ht : Test X) (he : Injective e) (x : X) :
    pathComponent x = range (fun t ↦ x / e 1 * e t) := by
  let d (y : X) : C(Circle, X) := ⟨fun t ↦ y / e 1 * e t, continuous_const.mul e.continuous⟩
  have h1 (y : X) : d y 1 = y := div_mul_cancel _ _
  have hdi (y : X) : Injective (d y) := fun _ _ h ↦ he (mul_left_cancel h)
  change pathComponent x = range (d x)
  apply Subset.antisymm
  · intro y hy
    obtain ⟨p⟩ := (show Joined x y from hy)
    have hom : (d x).Homotopic (d y) := by
      refine ⟨⟨⟨fun a ↦ p a.1 / e 1 * e a.2,
        ((p.continuous.comp continuous_fst).div' continuous_const).mul
          (e.continuous.comp continuous_snd)⟩, ?_, ?_⟩⟩
      · intro t
        exact congrArg (fun z ↦ z / e 1 * e t) p.source
      · intro t
        exact congrArg (fun z ↦ z / e 1 * e t) p.target
    rw [range_eq_of_homotopic ht (hdi x) (hdi y) hom]
    exact ⟨1, h1 _⟩
  · rintro _ ⟨t, rfl⟩
    have hj := (PathConnectedSpace.joined 1 t).map (d x).continuous
    rw [h1] at hj
    exact hj

/-- Under either compact test an essential loop in a Hausdorff topological
group forces every path component to be a circle. -/
theorem group_component_circle [T2Space X] (ht : Test X) (h : DispersionCosets.HasLoop X)
    (x : X) : Nonempty (pathComponent x ≃ₜ Circle) := by
  obtain ⟨z, hz⟩ := h
  obtain ⟨e, he, -⟩ := exists_circle ht z hz
  rw [pathComponent_translate ht he]
  have hinj : Injective (fun t ↦ x / e 1 * e t) := fun _ _ hxy ↦ he (mul_left_cancel hxy)
  exact ⟨((continuous_const.mul e.continuous).isClosedEmbedding hinj).isEmbedding.toHomeomorph.symm⟩

end TopologyByExample.CurveRank
