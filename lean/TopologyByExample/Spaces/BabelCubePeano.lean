/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BabelCube
public import TopologyByExample.Theorems.HahnMazurkiewicz

/-!
# The connected Babel cube is a Peano space

The connected Babel cube is a continuous image of the unit interval. Each finite path connected
space is the image of a path through all of its points; a product of countably many such images
is an image of the Hilbert cube, which is itself an image of the interval by the
Hahn–Mazurkiewicz theorem.

## Results

* `TopologyByExample.ConnectedBabelCube.exists_surjective_path`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample

/-- A finite nonempty path connected space is a continuous image of the unit interval. -/
theorem exists_surjective_path_of_finite {X : Type*} [TopologicalSpace X] [Finite X]
    [PathConnectedSpace X] : ∃ f : C(unitInterval, X), Function.Surjective f := by
  classical
  have := Fintype.ofFinite X
  obtain ⟨a⟩ := (inferInstance : Nonempty X)
  have key : ∀ s : Finset X, ∃ γ : Path a a, (s : Set X) ⊆ range γ := by
    intro s
    induction s using Finset.induction_on with
    | empty => exact ⟨Path.refl a, by simp⟩
    | insert z s _ ih =>
      obtain ⟨γ, hγ⟩ := ih
      let p : Path a z := PathConnectedSpace.somePath a z
      refine ⟨(p.trans p.symm).trans γ, ?_⟩
      rw [Finset.coe_insert, Path.trans_range, Path.trans_range, Set.insert_subset_iff]
      exact ⟨Or.inl (Or.inl ⟨1, p.target⟩), hγ.trans (Set.subset_union_right)⟩
  obtain ⟨γ, hγ⟩ := key Finset.univ
  refine ⟨⟨γ, γ.continuous⟩, fun x ↦ ?_⟩
  exact hγ (by simp)

namespace ConnectedBabelCube

open BabelCube

/-- The connected Babel cube is a continuous image of the unit interval. -/
theorem exists_surjective_path :
    ∃ f : C(unitInterval, ConnectedBabelCube), Function.Surjective f := by
  have hf : ∀ i : ConnectedIndex, ∃ f : C(unitInterval, Factor i.val), Function.Surjective f :=
    fun i ↦ exists_surjective_path_of_finite
  choose f hf using hf
  let H := ConnectedIndex → unitInterval
  have : Nonempty H := ⟨fun _ ↦ 0⟩
  have : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : LocallyConnectedSpace unitInterval := inferInstance
  have hlc : LocallyConnectedSpace H := inferInstance
  obtain ⟨g, hg⟩ := (Peano.hahn_mazurkiewicz (X := H)).2
    ⟨inferInstance, inferInstance, inferInstance, inferInstance, hlc⟩
  let F : C(H, ConnectedBabelCube) :=
    ⟨fun t i ↦ f i (t i), continuous_pi fun i ↦ (f i).continuous.comp (continuous_apply i)⟩
  refine ⟨F.comp g, fun y ↦ ?_⟩
  choose t ht using fun i ↦ hf i (y i)
  obtain ⟨s, hs⟩ := hg t
  exact ⟨s, by funext i; subst hs; exact ht i⟩

end ConnectedBabelCube

end TopologyByExample
