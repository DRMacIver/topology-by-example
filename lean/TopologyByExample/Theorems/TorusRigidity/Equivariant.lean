/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusRigidity.CoordinateAction
public import TopologyByExample.Theorems.TorusRigidity.Orbit

/-!
# Equivariant representatives of homotopy classes into a torus

Given a compact group acting continuously on a connected compact space, every map into
a finite torus is homotopic to an equivariant map for some open subgroup, where the action
on the torus is by translations. The subgroup still acts transitively whenever the
original group did and the space is Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set

namespace TopologyByExample.TorusRigidity

variable (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    {X : Type*} [TopologicalSpace X] [ConnectedSpace X] [CompactSpace X]
    [MulAction G X] [ContinuousSMul G X] {ι : Type*} [Finite ι]

/-- Every torus-valued map can be made equivariant for an open subgroup by a homotopy. -/
theorem exists_equivariant (f : C(X, ι → Circle)) :
    ∃ K : Subgroup G, IsOpen (K : Set G) ∧ ∃ (b : C(X, ι → Circle)) (χ : K →ₜ* (ι → Circle)),
      b.Homotopic f ∧ ∀ g : K, ∀ x, b (g • x) = χ g * b x := by
  let a (i : ι) : C(X, Circle) := ⟨fun x ↦ f x i, (continuous_apply i).comp f.continuous⟩
  obtain ⟨K, hK, ha⟩ := exists_open_preserving G a
  let : CompactSpace K := isCompact_iff_compactSpace.mp (K.isClosed_of_isOpen hK).isCompact
  obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
  choose F χ hχ using fun i ↦ exists_equivariant_coordinate x₀ (a i) (ha i)
  let b : C(X, ι → Circle) := ⟨fun x i ↦ Circle.exp (F i x) * a i x, by fun_prop⟩
  let p : K →ₜ* (ι → Circle) := {
    toFun g i := χ i g
    map_one' := funext fun i ↦ map_one (χ i)
    map_mul' g h := funext fun i ↦ map_mul (χ i) g h
    continuous_toFun := continuous_pi fun i ↦ (χ i).continuous }
  refine ⟨K, hK, b, p, ?_, fun g x ↦ funext fun i ↦ hχ i g x⟩
  refine ⟨⟨⟨fun p i ↦ Circle.exp ((1 - p.1.val) * F i p.2) * a i p.2, ?_⟩, ?_, ?_⟩⟩
  · fun_prop
  · intro x
    funext i
    change Circle.exp ((1 - 0) * F i x) * a i x = _
    simp [b]
  · intro x
    funext i
    change Circle.exp ((1 - 1) * F i x) * a i x = _
    simp [a]

end TopologyByExample.TorusRigidity
