/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TenSphere.Triangulation
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Spaces.CWManifoldBase

/-!
# A ten-point fixed-point model of the two-sphere

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.TenSphere

open Set Topology McCord McCord.Realization

local notation "S²" => Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1

/-- McCord's comparison transfers simple connectivity from the triangulation. -/
theorem simplyConnected : SimplyConnectedSpace order.Space := by
  have h := sphere.toHomotopyEquiv.simplyConnectedSpace_iff.mpr
    (CWManifolds.euclSphere_simplyConnected 0)
  exact (Topology.IsUpperSet.WithUpperSetHomeomorph
    (α := order.Space)).toHomotopyEquiv.simplyConnectedSpace_iff.mp
    (weakComparison.simplyConnectedSpace_iff.mp h)

/-- A ten-point fixed-point model with realization homeomorphic to the two-sphere. -/
theorem fixed_sphere :
    Fintype.card order.Space = 10 ∧ FixedPointProperty order.Space ∧
    SimplyConnectedSpace order.Space ∧ Nonempty (Realization order.Space ≃ₜ S²) ∧
    Nonempty (WeakComparison (Realization order.Space) (WithUpperSet order.Space)) := by
  refine ⟨?_, fpp, simplyConnected, ⟨sphere⟩, ⟨weakComparison⟩⟩
  rw [Code.card_space]
  rfl

variable (R : Type) [CommRing R]

/-- The ten-point order and the ordinary two-sphere have isomorphic homology. -/
def homology (n : ℕ) : SingularHomology R order.Space n ≃ₗ[R] SingularHomology R S² n := by
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := order.Space)
  exact (Homeomorph.singularHomologyEquiv R e.symm n).trans
    (((weakComparison (α := order.Space)).homologyEquiv R n).symm.trans
      (Homeomorph.singularHomologyEquiv R sphere n))

/-- The zeroth and second homology are each a copy of the coefficient ring. -/
theorem free (n : ℕ) (hn : n = 0 ∨ n = 2) :
    Nonempty (SingularHomology R order.Space n ≃ₗ[R] R) := by
  rcases hn with rfl | rfl
  · exact ⟨(homology R 0).trans (singularHomologySphereEquiv R).1⟩
  · exact ⟨(homology R 2).trans (singularHomologySphereEquiv R).2.2.1⟩

/-- All other homology groups vanish. -/
theorem vanish (n : ℕ) (h : n ≠ 0) (k : n ≠ 2) :
    Subsingleton (SingularHomology R order.Space n) := by
  have : Subsingleton (SingularHomology R S² n) := by
    rcases eq_or_ne n 1 with rfl | hn
    · exact (singularHomologySphereEquiv R).2.1
    · exact (singularHomologySphereEquiv R).2.2.2 n (by omega)
  exact (homology R n).toEquiv.subsingleton

end TopologyByExample.FinitePoset.TenSphere
