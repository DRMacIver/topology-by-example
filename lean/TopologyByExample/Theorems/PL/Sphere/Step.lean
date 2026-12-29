/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Sphere.Equator
public import TopologyByExample.Theorems.PL.Sphere.Simplicial
public import Mathlib.Topology.MetricSpace.Isometry

/-!
# The sphere criterion from a single vertex link

If one vertex link is a sphere and the deletion is a cone on that link,
the realization is a sphere in one more coordinate. The chosen
identification of the link with the equator extends over the realization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Metric Set

/-- Append the real component as the last coordinate, preserving the maximum norm. -/
def appendReal (n : ℕ) : ((Fin n → ℝ) × ℝ) ≃ᵢ (Fin (n + 1) → ℝ) :=
  let e := (IsometryEquiv.funUnique (Fin 1) ℝ).symm
  { toEquiv := ((Equiv.refl _).prodCongr e.toEquiv).trans (Fin.appendIsometry n 1).toEquiv
    isometry_toFun := (Fin.appendIsometry n 1).isometry.comp (isometry_id.prodMap e.isometry) }

@[simp] theorem appendReal_zero (n : ℕ) : appendReal n 0 = 0 :=
  Fin.append_castAdd_natAdd (m := n) (n := 1) (f := (0 : Fin (n + 1) → ℝ))

/-- View the sphere of the product as the sphere in one more coordinate. -/
def appendSphere (n : ℕ) :
    sphere (0 : (Fin n → ℝ) × ℝ) 1 ≃ₜ sphere (0 : Fin (n + 1) → ℝ) 1 :=
  (appendReal n).toHomeomorph.subtype fun x ↦ by
    change dist x 0 = 1 ↔ dist (appendReal n x) 0 = 1
    rw [← appendReal_zero n, (appendReal n).isometry.dist_eq]

variable {V : Type*} [Fintype V] [DecidableEq V] {K : PreAbstractSimplicialComplex V}
  {v : V} {n : ℕ}

/-- A homeomorphism from the link to the equatorial sphere extends over the
realization if the deletion is a cone on the link. -/
theorem extend_link_sphere (hv : {v} ∈ K)
    (hc : IsCone (range (incl (link_singleton_le_deletion K v))))
    (e : Realization (link K {v}) ≃ₜ sphere (0 : Fin n → ℝ) 1) :
    ∃ k : Realization K ≃ₜ sphere (0 : Fin (n + 1) → ℝ) 1, ∀ x,
      (k (incl (link_le K {v}) x)).val = Fin.append (e x).val (0 : Fin 1 → ℝ) := by
  obtain ⟨k, hk⟩ := (DoubleCone.of_deletion hv hc).sphere e
  exact ⟨k.trans (appendSphere n), fun x ↦ congrArg (appendReal n) (hk x)⟩

/-- A spherical link and a conical deletion exhibit a sphere. -/
theorem sphere_of_link (hv : {v} ∈ K)
    (hc : IsCone (range (incl (link_singleton_le_deletion K v))))
    (hl : Nonempty (Realization (link K {v}) ≃ₜ sphere (0 : Fin n → ℝ) 1)) :
    Nonempty (Realization K ≃ₜ sphere (0 : Fin (n + 1) → ℝ) 1) := by
  obtain ⟨e⟩ := hl
  exact (extend_link_sphere hv hc e).nonempty

end TopologyByExample.PL
