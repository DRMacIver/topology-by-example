/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Cover
public import TopologyByExample.Spaces.ReflectedPower.Complex
public import TopologyByExample.Spaces.ReflectedPower.Motion
public import TopologyByExample.Spaces.ReflectedPower.Automorphism
public import TopologyByExample.Theorems.FlatBundle.Projection
public import TopologyByExample.Spaces.MarkedTriangle.HomeoLift
public import TopologyByExample.Theorems.AsphericalMaps.Equivariance
public import TopologyByExample.Theorems.AsphericalMaps.Lefschetz
public import TopologyByExample.Theorems.Consolidated.LefschetzPart02
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed points of the reflected-base bundle

The motion of the base yields a fixed-point-free self-map by
a diagonal section. Every homeomorphism lifts equivariantly for
an inner automorphism of the covering group. A deck translation
gives a lift of the identity for the same automorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Reflected

open CWComplexes
open PermutedPower (Universal)

/-- Projection of the bundle onto the reflected base. -/
def projection : C(Space, Base) := FlatBundle.projection base_cover

/-- A section defined by a constant tuple in the fibre. -/
def diagonal (m : PairedPlanes.Space) : C(Base, Space) :=
  FlatBundle.constantSection base_cover (fun _ : Fin 17 ↦ m) (fun _ ↦ rfl)

theorem projection_diagonal (m : PairedPlanes.Space) (x : Base) :
    projection (diagonal m x) = x :=
  FlatBundle.projection_constantSection base_cover _ _ x

theorem not_fpp : ¬FixedPointProperty Space := by
  intro h
  obtain ⟨m⟩ := PairedPlanes.nonempty
  obtain ⟨f, hf⟩ := reflected_motion
  let g := (diagonal m).comp (f.toContinuousMap.comp projection)
  obtain ⟨x, hx⟩ := h.out g g.continuous
  exact hf (projection x) ((projection_diagonal m _).symm.trans (congrArg projection hx))

theorem nontrivial : Nontrivial Space := by
  rw [← not_subsingleton_iff_nontrivial]
  intro h
  obtain ⟨x⟩ := nonempty
  exact not_fpp ⟨fun f _ ↦ ⟨x, Subsingleton.elim (f x) x⟩⟩

attribute [local instance] compact cw t2 PermutedPower.contractible
  PermutedPower.locallyPathConnected

theorem self (f : Space ≃ₜ Space) : f.toContinuousMap.Homotopic (ContinuousMap.id Space) := by
  obtain ⟨A, a, ha, he⟩ := lift_with_automorphism covering f
  obtain ⟨u, hu⟩ := automorphism_inner a
  let B : C(Universal, Universal) := ⟨fun x ↦ u • x, continuous_const_smul u⟩
  refine CoverComparison.homotopic_of_lifts covering covering a.toMonoidHom _ _
    A B he ?_ ha (fun _ ↦ covering.map_smul u)
  intro g x
  change u • g • x = a g • u • x
  rw [hu, ← mul_smul, ← mul_smul, inv_mul_cancel_right]

theorem homeomorphism_fixed : HomeomorphismFixedPointProperty Space := by
  constructor
  intro f
  apply Lefschetz.lefschetz f.toContinuousMap
  rw [Lefschetz.number_homotopic (self f), Lefschetz.number_id_of_euler euler]
  exact_mod_cast (zero_lt_one.trans large).ne'

assert_standard_axioms not_fpp
assert_standard_axioms nontrivial
assert_standard_axioms self
assert_standard_axioms homeomorphism_fixed

end TopologyByExample.TriangleGroups.Reflected
