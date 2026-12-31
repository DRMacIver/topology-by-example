/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Cancellation
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Factor
public import TopologyByExample.Theorems.OrbitLefschetz.Resolution

/-!
# Twisted differentials on a free resolution

Transfer the given differential to orbit chains with coefficients
in any representation. In degree zero all vertex values agree
modulo boundaries, so only the coinvariants remain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open OrbitLefschetz

variable {G A : Type} [Group G] [AddCommGroup A] (R : Resolution G)

theorem compatible (n) : Compatible G (R.d n) := by
  intro g x
  have h := R.equiv n g x
  rw [translate_eq_push, translate_eq_push] at h
  exact h

theorem boundary_aug (z) : aug _ (R.d 0 z) = 0 := by
  rw [← augmentation_eq]
  exact (R.exact₀ _).mp ⟨z, rfl⟩

theorem connected (x y : R.B 0) : ∃ z, R.d 0 z = atom x - atom y := by
  change atom x - atom y ∈ LinearMap.range (R.d 0)
  rw [R.exact₀, augmentation_eq, map_sub, aug_atom, aug_atom, sub_self]

/-- Horizontal boundary on orbit chains with coefficients. -/
abbrev differential (a : Rep G A) (n) := transfer a (R.d n)

theorem differential_squared (a : Rep G A) (n)
    [Finite (Orbits G (R.B (n + 2)))] [Finite (Orbits G (R.B (n + 1)))] (x) :
    differential R a n (differential R a (n + 1) x) = 0 := by
  suffices (differential R a n).comp (differential R a (n + 1)) = 0 from
    DFunLike.congr_fun this x
  apply ext_single a
  intro s u
  unfold differential
  rw [LinearMap.comp_apply, (compatible R _).transfer_single,
    (compatible R _).transfer_put, R.dd, put_zero, LinearMap.zero_apply]

theorem vertex_surjective [Finite (Orbits G (R.B 0))] [Finite (Orbits G (R.B 1))]
    {a : Rep G A} (h : NoCoinvariants a) : Function.Surjective (differential R a 0) := by
  let d := differential R a 0
  let q := (LinearMap.range d).mkQ
  have he (s t : R.B 0) (x) : q (single a s x) = q (single a t x) := by
    obtain ⟨z, hz⟩ := connected R s t
    rw [← sub_eq_zero, ← map_sub]
    apply (Submodule.Quotient.mk_eq_zero _).mpr
    refine ⟨put a z x, ?_⟩
    change transfer a (R.d 0) _ = _
    rw [(compatible R _).transfer_put, hz, put_sub, put_atom, put_atom]
  have zero : q = 0 := by
    apply ext_single a
    intro s x
    apply h (q.comp (single a s)) _ x
    intro g y
    rw [LinearMap.comp_apply, LinearMap.comp_apply, ← he (g • s) s,
      single_smul, act_inv]
  intro x
  change x ∈ LinearMap.range d
  exact (Submodule.Quotient.mk_eq_zero _).mp (DFunLike.congr_fun zero x)

end TopologyByExample.TriangleGroups.Dual.Twisted
