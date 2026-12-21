/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle037
import all TopologyByExample.Theorems.TinyBundle037

/-!
# Fixed points on connected spaces with abelian periodic homeomorphism group

In the infinite compact case each orbit is dense. A fixed point of a homeomorphism
then forces the homeomorphism to be the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.HomeoGroups.AbelianOrbit

variable {X : Type*} [TopologicalSpace X] [AbelianHomeomorphismGroup X]
  [TorsionHomeomorphismGroup X]

/-- In a connected compact Hausdorff space with finitely many orbits of a periodic
abelian homeomorphism group, fixed points for every homeomorphism force finiteness.
This uses Deklan Webster's dense-orbit argument for TBE-OP-6083 and TBE-OP-6085. -/
public theorem finite_of_connected_hfpp [CompactSpace X] [T2Space X] [PreconnectedSpace X]
    [FinitelyManyOrbitsSpace X] [HomeomorphismFixedPointProperty X] : Finite X := by
  by_contra h
  have : Infinite X := ⟨h⟩
  obtain ⟨x, hinf, hopen, hd⟩ := exists_clopen_hull (X := X)
  have hx := (preconnectedSpace_iff_clopen.mp ‹PreconnectedSpace X› _ hopen).resolve_left
    hinf.nonempty.ne_empty
  have trivial (f : X ≃ₜ X) : f x = x := by
    obtain ⟨y, hy⟩ := HomeomorphismFixedPointProperty.out f
    have dense : DenseRange (fun g : X ≃ₜ X ↦ g y) := by
      intro z
      change z ∈ hull y
      rw [hd y (hx.symm ▸ mem_univ y), hx]
      exact mem_univ _
    have agree : (f : X → X) = id := dense.equalizer f.continuous continuous_id (by
      funext g
      change f (g y) = g y
      have hfg : f (g y) = g (f y) := DFunLike.congr_fun (AbelianHomeomorphismGroup.out g f) y
      rwa [hy] at hfg)
    exact congrFun agree x
  exact hinf ((finite_singleton x).subset
    (closure_minimal (range_subset_iff.mpr trivial) isClosed_singleton))

end TopologyByExample.HomeoGroups.AbelianOrbit
