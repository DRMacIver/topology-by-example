/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Algebra.Group.CompactOpen
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic

/-!
# Extending characters from a dense subgroup

A continuous character `ψ` of a dense subgroup `D` of an abelian topological group `G` extends
uniquely to a continuous character of `G`. For the group uniformity of `G` (left and right
uniformities agree since `G` is commutative) the character `ψ` is uniformly continuous, being a
homomorphism continuous at `1`; the circle is compact, hence complete; so `ψ` extends
continuously along the dense uniform inclusion `D → G`. The extension is multiplicative because
the set of pairs on which it is multiplicative is closed and contains the dense set `D × D`.

This is a standard fact; the proof is written for this project.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Filter Topology

/-- A continuous character of a dense subgroup of an abelian topological group extends to a
continuous character of the whole group. -/
theorem exists_extend_of_dense {G : Type*} [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] {D : Subgroup G} (hD : Dense (D : Set G))
    (ψ : ContinuousMonoidHom D Circle) :
    ∃ χ : ContinuousMonoidHom G Circle, ∀ d : D, χ d = ψ d := by
  let : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have : IsUniformGroup G := isUniformGroup_of_commGroup
  have hψ : UniformContinuous ψ := uniformContinuous_of_continuousAt_one ψ
    ψ.continuous.continuousAt
  have he : IsUniformInducing (Subtype.val : D → G) := isUniformInducing_val _
  have hdense : DenseRange (Subtype.val : D → G) := hD.denseRange_subtypeVal
  set f := (he.isDenseInducing hdense).extend ψ with hf
  have hfc : Continuous f := (uniformContinuous_uniformly_extend he hdense hψ).continuous
  have hfd : ∀ d : D, f d = ψ d := uniformly_extend_of_ind he hdense hψ
  have hmul : ∀ x y : G, f (x * y) = f x * f y := by
    intro x y
    refine hdense.induction_on₂ (p := fun x y => f (x * y) = f x * f y) ?_ ?_ x y
    · exact isClosed_eq (hfc.comp continuous_mul)
        ((hfc.comp continuous_fst).mul (hfc.comp continuous_snd))
    · intro a b
      change f ((a * b : D) : G) = f a * f b
      rw [hfd, hfd, hfd, map_mul]
  have hone : f 1 = 1 := by
    have := hfd 1
    rwa [map_one] at this
  exact ⟨{ toFun := f, map_one' := hone, map_mul' := hmul, continuous_toFun := hfc }, hfd⟩

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
