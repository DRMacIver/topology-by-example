/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Topology.Piecewise

/-!
# Weak contractibility in degree zero

The two signs of the only coordinate give a clopen partition of the
zero-sphere. Nullhomotopy of maps from this sphere joins any two points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Metric
open TopologyByExample.LocalHomotopy

namespace TopologyByExample.ForbiddenTriples

universe u

private theorem zeroSphereCut :
    ∃ U : Set (sphere (0 : EuclideanSpace ℝ (Fin 1)) 1),
      IsClopen U ∧ U.Nonempty ∧ Uᶜ.Nonempty := by
  let S := sphere (0 : EuclideanSpace ℝ (Fin 1)) 1
  let c (p : S) := p.val 0
  have hc : Continuous c := by unfold c; fun_prop
  have hn (p : S) : c p ≠ 0 := by
    intro h
    have he : p.val = 0 := by
      ext i
      rw [Subsingleton.elim i (0 : Fin 1)]
      exact h
    have hp := mem_sphere_zero_iff_norm.mp p.property
    simp [he] at hp
  have hcl : IsClopen {p : S | 0 < c p} := by
    refine ⟨?_, isOpen_lt continuous_const hc⟩
    rw [show {p : S | 0 < c p} = {p | 0 ≤ c p} by
      ext p
      exact (lt_iff_le_and_ne.trans (and_iff_left (Ne.symm (hn p))))]
    exact isClosed_le continuous_const hc
  let p : S := ⟨EuclideanSpace.single 0 (1 : ℝ), by
    rw [mem_sphere_zero_iff_norm, EuclideanSpace.norm_eq]
    simp [EuclideanSpace.single]⟩
  let q : S := ⟨-p.val, by
    rw [mem_sphere_zero_iff_norm, norm_neg]
    exact mem_sphere_zero_iff_norm.mp p.property⟩
  exact ⟨_, hcl, ⟨p, by change 0 < c p; simp [c, p, EuclideanSpace.single]⟩,
    ⟨q, by change ¬0 < c q; simp [c, q, p, EuclideanSpace.single]⟩⟩

/-- Maps from the zero-sphere test path connectedness. -/
theorem a12_1 (X : Type u) [TopologicalSpace X] (h : WeakContractible X)
    (hn : ¬PathPreconnectedSpace X) : False := by
  classical
  apply hn
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨U, hu, ⟨p, hp⟩, ⟨q, hq⟩⟩ := zeroSphereCut
  let f := U.piecewise (fun _ ↦ x) (fun _ ↦ y)
  have hf : Continuous f := by
    refine Continuous.piecewise ?_ continuous_const continuous_const
    simp [hu.frontier_eq]
  obtain ⟨z, ⟨H⟩⟩ := h.2 0 ⟨f, hf⟩
  have hxy : Joined (f p) (f q) := ⟨(H.evalAt p).trans (H.evalAt q).symm⟩
  simpa [f, hp, show q ∉ U from hq] using hxy

/-- A weakly contractible space has a point. -/
theorem a12_2 (X : Type u) [TopologicalSpace X] (h : WeakContractible X)
    (he : IsEmpty X) : False :=
  h.1.elim he.false

end TopologyByExample.ForbiddenTriples
