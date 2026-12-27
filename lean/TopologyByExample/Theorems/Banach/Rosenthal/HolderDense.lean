/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.HolderRepresentation
public import TopologyByExample.Theorems.Banach.Rosenthal.DifferenceSpan
import TopologyByExample.Theorems.Banach.Reflexivity.Separable
import Mathlib.Tactic.Linarith

/-!
# Density of the span of differences

An invariant continuous linear functional takes a bounded cocycle to a
bounded homomorphism into the additive reals, hence to zero. The cocycles
of evaluation differences span a dense subspace. Hahn–Banach now shows
that the representation has dense difference span.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Banach

/-- A bounded homomorphism into the real line must vanish. -/
theorem eq_zero_of_bounded_additive {G : Type*} [Group G] (f : G → ℝ)
    (hm : ∀ x y, f (x * y) = f x + f y) (C : ℝ) (hb : ∀ x, |f x| ≤ C) (x : G) :
    f x = 0 := by
  have he (n : ℕ) : f (x ^ n) = n * f x := by
    induction n with
    | zero => simpa using (show f 1 = 0 by simpa using hm 1 1)
    | succ n ih => rw [pow_succ, hm, ih, Nat.cast_succ, add_mul, one_mul]
  by_contra hn
  obtain ⟨n, h⟩ := exists_nat_gt (C / |f x|)
  have hh := hb (x ^ n)
  rw [he, abs_mul, Nat.abs_cast] at hh
  exact hh.not_gt ((div_lt_iff₀ (abs_pos.mpr hn)).mp h)

namespace HolderAtoms

variable {G : Type*} [Group G] [MetricSpace G]

/-- A continuous functional on the closed span is determined by the generators. -/
theorem functional_eq_zero (f : StrongDual ℝ (space G)) (h : ∀ i x, f (point i x) = 0) :
    f = 0 := by
  obtain ⟨L, hl, _⟩ := exists_extension_norm_eq (space G) f
  have hs : space G ≤ LinearMap.ker L.toLinearMap := by
    refine Submodule.topologicalClosure_minimal _ (Submodule.span_le.mpr ?_) L.isClosed_ker
    rintro _ ⟨⟨i, x⟩, rfl⟩
    exact (hl (point i x)).trans (h i x)
  exact ContinuousLinearMap.ext fun x ↦ (hl x).symm.trans (hs x.property)

variable [IsTopologicalGroup G]
  (hd : ∀ x y z : G, dist (x * z) (y * z) = dist x y) (hb : ∀ x y : G, dist x y ≤ 1)

/-- The span of the displacements of the action is dense. -/
theorem dense_differenceSpan : Dense ((action hd hb).differenceSpan : Set (space G)) := by
  refine dense_span_of_forall_dual_eq_zero (fun f hf ↦ functional_eq_zero f fun i x ↦ ?_)
  refine eq_zero_of_bounded_additive (fun g ↦ f (point i g)) ?_ ‖f‖ ?_ x
  · intro a b
    have h := hf _ ⟨(b⁻¹, point i a), rfl⟩
    change f ((action hd hb).act b⁻¹ (point i a) - point i a) = 0 at h
    rw [action_point, inv_inv, map_sub, map_sub] at h
    linarith
  · intro g
    exact (f.le_opNorm (point i g)).trans
      (mul_le_of_le_one_right (norm_nonneg f) (norm_atom_le i g))

end HolderAtoms

end TopologyByExample.Banach
