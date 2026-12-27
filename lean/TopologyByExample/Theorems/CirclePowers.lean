/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExpandingInjections
public import Mathlib.Analysis.Complex.Basic
import TopologyByExample.Theorems.LocalExpansion
import TopologyByExample.Theorems.ExpandingDerivatives
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Dynamics.PeriodicPts.Lemmas
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Closed invariant sets for powers on the circle

On a compact subset of the unit circle a power map of degree at
least two can act injectively only by permuting finitely many points.
The power need only map the set into itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Metric Set Topology

namespace TopologyByExample

/-- Every point of a finite invariant set on which the map is
injective is periodic. -/
theorem mem_periodicPts_of_finite_invariant {X : Type*} {K : Set X} {G : X → X}
    (hk : K.Finite) (hm : MapsTo G K K) (hi : InjOn G K) {z : X} (hz : z ∈ K) :
    z ∈ periodicPts G := by
  have : Finite K := hk
  have hinj : Injective (hm.restrict G K K) :=
    fun _ _ h ↦ Subtype.ext (hi (Subtype.property _) (Subtype.property _) (congrArg Subtype.val h))
  obtain ⟨m, hm', h⟩ := hinj.mem_periodicPts ⟨z, hz⟩
  rw [IsPeriodicPt, hm.iterate_restrict] at h
  exact ⟨m, hm', congrArg Subtype.val h⟩

variable {d : ℕ} {A : Set ℂ}

/-- The restriction of a power map of degree greater than one to any
compact subset of the circle strictly increases short distances. -/
theorem exists_expandsShortDistances_pow (hd : 1 < d) (ha : IsCompact A)
    (hs : A ⊆ sphere 0 1) :
    ∃ r > 0, ExpandsShortDistances (fun z : ℂ ↦ z ^ d) A r := by
  refine exists_expandsShortDistances_of_local ha fun z hz ↦ ?_
  have h : 1 < ‖(d : ℂ) * z ^ (d - 1)‖ := by
    rw [norm_mul, norm_pow, mem_sphere_zero_iff_norm.mp (hs hz), one_pow, mul_one,
      Complex.norm_natCast]
    exact_mod_cast hd
  obtain ⟨U, ho, hu, hU⟩ := exists_dist_mul_lt_of_hasStrictDerivAt (hasStrictDerivAt_pow d z) h
  refine ⟨U, mem_nhdsWithin_of_mem_nhds (ho.mem_nhds hu), fun x hx y hy hp ↦ ?_⟩
  simpa using hU x hx y hy (dist_pos.mp hp)

/-- A compact part of the circle mapped injectively into itself by a
power of degree at least two is finite. -/
theorem finite_of_injOn_circle_pow (hd : 1 < d) (ha : IsCompact A)
    (hs : A ⊆ sphere 0 1) (hm : MapsTo (fun z ↦ z ^ d) A A)
    (hi : InjOn (fun z ↦ z ^ d) A) : A.Finite := by
  obtain ⟨r, hr, he⟩ := exists_expandsShortDistances_pow hd ha hs
  exact he.finite hr ha (continuous_id.pow d) hm hi

/-- A periodic point of a power map is fixed by a positive iterate
written as a single power. -/
theorem exists_pow_eq_self_of_mem_periodicPts {z : ℂ}
    (hz : z ∈ periodicPts (fun w : ℂ ↦ w ^ d)) :
    ∃ m : ℕ, 0 < m ∧ z ^ (d ^ m) = z := by
  obtain ⟨m, hm, he⟩ := hz
  have h (n : ℕ) : (fun w : ℂ ↦ w ^ d)^[n] z = z ^ (d ^ n) := by
    induction n with
    | zero => simp
    | succ n ih => rw [iterate_succ_apply', ih, pow_succ, pow_mul]
  exact ⟨m, hm, (h m).symm.trans he⟩

end TopologyByExample
