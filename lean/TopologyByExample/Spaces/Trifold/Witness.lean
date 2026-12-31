/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Conditions
public import TopologyByExample.Spaces.Trifold.Fixed
public import TopologyByExample.Spaces.Trifold.Homology
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A six-manifold from three triangle planes

A diagonal retraction onto a four-manifold produces a self-map
without fixed points. Every homeomorphism is homotopic to the
identity and fixes a point. Integral homology is torsion-free
with trivial first group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Trifold

open Signature Letters TriangleGroups.Dual.Twisted

attribute [local instance] Signature.infinite

theorem labels : Letters.Realizes second A B ∧ μ.range = G ∧
    (∀ a ∈ G, ∀ b ∈ G, ∃ x, μ x = a ∧ Reflected.σ x = b) :=
  ⟨realizes, range_label, fun _ ha _ hb ↦ independent ha hb⟩

theorem retract_motion : (∀ x, projection (diagonal x) = x) ∧
    ∃ f : Reflected.Base ≃ₜ Reflected.Base, ∀ x, f x ≠ x :=
  ⟨projection_diagonal, Reflected.reflected_motion⟩

theorem lattice : Module.Finite ℤ fibreSurface.V ∧ Module.Free ℤ fibreSurface.V ∧
    Conditions fibreSurface.action :=
  ⟨fibreSurface.finite_lattice, fibreSurface.free_lattice, surface_conditions⟩

theorem projected (n) : Down model (n + 1) := by
  have := Reflected.base_path
  have := Reflected.base_aspherical
  obtain ⟨x⟩ := Reflected.base_path.nonempty
  obtain ⟨e⟩ := LabelCover.group_of_cover Reflected.base_cover PairedPlanes.contractible x
  have hf := finite_row
  exact down_total row surface_monodromy no_corner finite_row
    (fun i ↦ plain_saturated row i
      (down_of_free row x e Reflected.base_homology.torsionFree i)) surface_saturated n

theorem witness :
    CWComplexSpace Space ∧ ConnectedSpace Space ∧ CompactSpace Space ∧
    HomogeneousSpace Space ∧ AsphericalSpace Space ∧ TrivialFirstHomologySpace Space ∧
    TorsionFreeHomologySpace Space ∧ ¬EulerCharacteristicZeroSpace Space ∧
    ¬FixedPointProperty Space ∧ HomeomorphismFixedPointProperty Space :=
  ⟨cw, connected, compact, homogeneous, aspherical, trivial_first, torsion_free,
    not_eulerZero, not_fpp, homeomorphism_fixed⟩

assert_standard_axioms labels
assert_standard_axioms retract_motion
assert_standard_axioms lattice
assert_standard_axioms projected
assert_standard_axioms witness

end TopologyByExample.TriangleGroups.Trifold
