/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundedOrbits
public import Mathlib.Analysis.Complex.Schwarz
public import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Analysis.Calculus.Deriv.Comp

/-!
# Repelling cycles in bounded invariant sets

No neighbourhood of a repelling point is contained in a bounded
invariant set of a map holomorphic on that set.
On any disc in that interior, Schwarz's lemma would
give a common derivative bound for every iterate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Metric Bornology

namespace TopologyByExample

/-- Periodic points have bounded orbit for any bornology. -/
theorem mem_boundedOrbitSet_of_periodic {X : Type*} [Bornology X] {f : X → X}
    {x : X} {p : ℕ} (hp : 0 < p) (hx : IsPeriodicPt f p x) : x ∈ boundedOrbitSet f := by
  refine ((finite_lt_nat p).image (fun k : ℕ ↦ f^[k] x)).isBounded.subset ?_
  rintro _ ⟨n, rfl⟩
  exact ⟨n % p, Nat.mod_lt _ hp, hx.iterate_mod_apply n⟩

variable {f : ℂ → ℂ} {z : ℂ} {p : ℕ} {K : Set ℂ}

/-- A repelling fixed point in a bounded invariant set lies on its frontier. -/
theorem mem_frontier_of_repelling_fixed (hk : IsBounded K) (hf : DifferentiableOn ℂ f K)
    (hm : MapsTo f K K) (hz : z ∈ K) (hfix : f z = z) (hd : 1 < ‖deriv f z‖) :
    z ∈ frontier K := by
  refine ⟨subset_closure hz, fun hi ↦ ?_⟩
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hi)
  obtain ⟨R, hR⟩ := hk.subset_closedBall z
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (R / r) hd
  have h := (hf.differentiableAt (mem_interior_iff_mem_nhds.mp hi)).hasDerivAt
  have he := HasDerivAt.iterate z h hfix n
  have hmaps : MapsTo (f^[n]) (ball z r) (closedBall (f^[n] z) R) := by
    rw [iterate_fixed hfix]
    exact fun _ hx ↦ hR (hm.iterate n (hsub hx))
  have hle := Complex.norm_deriv_le_div_of_mapsTo_ball
    ((hf.iterate hm n).mono hsub) hmaps hr
  rw [he.deriv, norm_pow] at hle
  exact hn.not_ge hle

/-- For an entire map whose bounded orbits all lie in a common bounded
set, every repelling periodic point is on the frontier of that locus. -/
theorem mem_frontier_boundedOrbitSet_of_repelling (hf : Differentiable ℂ f)
    (hk : IsBounded (boundedOrbitSet f)) (hp : 0 < p) (hz : IsPeriodicPt f p z)
    (hd : 1 < ‖deriv (f^[p]) z‖) : z ∈ frontier (boundedOrbitSet f) :=
  mem_frontier_of_repelling_fixed hk (hf.iterate p).differentiableOn
    (fun _ hx ↦ (iterate_mem_boundedOrbitSet_iff p).mpr hx)
    (mem_boundedOrbitSet_of_periodic hp hz) hz hd

end TopologyByExample
