/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericIsometry.Means
public import TopologyByExample.Theorems.GenericIsometry.Periods
import Mathlib.Data.Fintype.Pi

/-!
# Cyclic approximants to an isometry

Arrange each of the first few orbit points of a given isometry in a row of an array,
allowing rows of different lengths. Translate all the rows by one place, wrapping the
last entry around to the first. The resulting permutation of the array space is an
isometry. Extending it by ultrahomogeneity realises all the prescribed power distances at
once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Finset
open scoped BigOperators

namespace TopologyByExample.GenericIsometry

variable {U G : Type} [MetricSpace U] [Group G] [TopologicalSpace G]

/-- Power distances for `h` on `B` agree with those obtained by rotating the initial orbit
segments of `g`, truncating distances at `D` and averaging. -/
def Model.CycleDistances (P : Model U G) (g h : G) (B : Finset U) (D : ℝ)
    {n : ℕ} (m : Fin n → ℕ) [∀ i, NeZero (m i)] : Prop :=
  ∀ (k l : ℕ) (x y : B),
    dist (P.act (h ^ k) x) (P.act (h ^ l) y) =
      𝔼 i, 𝔼 j : ZMod (m i), min D
        (dist (P.act (g ^ (j + k).val) x) (P.act (g ^ (j + l).val) y))

/-- Prescribe the distances on a finite union of cyclic orbits using means of truncated
distances on the corresponding orbit segments of `g`. -/
theorem Model.exists_cycle (P : Model U G) (g : G) (B : Finset U) {D : ℝ} (hD : 0 < D)
    (hb : ∀ x y : B, dist x.val y.val ≤ D) {n : ℕ} (hn : 0 < n)
    (m : Fin n → ℕ) [∀ i, NeZero (m i)] :
    ∃ h : G, P.CycleDistances g h B D m := by
  have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
  let W := ∀ i, ZMod (m i)
  let T (p : W × B) (i : Fin n) (j : ZMod (m i)) :=
    P.act (g ^ (j + p.1 i).val) p.2
  obtain ⟨e, he⟩ := P.exists_mean_embedding hD T
  obtain ⟨a, ha⟩ := P.match_tuple (fun x : B ↦ e (0, x)) (fun x ↦ x.val) (by
    intro x y
    rw [he]
    simp only [T, (P.iso _).dist_eq,
      min_eq_right (hb x y), Fintype.expect_const])
  let u (p : W × B) := P.act a (e p)
  have hu (p q : W × B) :
      dist (u p) (u q) = 𝔼 i, 𝔼 j, min D (dist (T p i j) (T q i j)) :=
    ((P.iso a).dist_eq (e p) (e q)).trans (he p q)
  let shift (p : W × B) : W × B := (p.1 + 1, p.2)
  obtain ⟨h, hh⟩ := P.match_tuple u (u ∘ shift) (by
    intro p q
    simp only [Function.comp_apply, hu]
    apply Eq.symm
    refine expect_congr rfl fun i _ ↦ ?_
    refine Fintype.expect_equiv (Equiv.addRight (1 : ZMod (m i))) _ _ fun j ↦ ?_
    have hs (w : W) : j + (w + 1) i = Equiv.addRight (1 : ZMod (m i)) j + w i := by
      change j + (w i + 1) = j + 1 + w i
      rw [add_assoc, add_comm 1 (w i)]
    simp only [T, shift, hs])
  have hpow (k : ℕ) (x : B) : P.act (h ^ k) x = u (k, x) := by
    induction k with
    | zero => simpa only [pow_zero, P.one, Nat.cast_zero, u] using (ha x).symm
    | succ k ih =>
      rw [pow_succ', P.mul, ih, Nat.cast_succ]
      exact hh (k, x)
  refine ⟨h, fun k l x y ↦ ?_⟩
  rw [hpow, hpow]
  exact hu (k, x) (l, y)

end TopologyByExample.GenericIsometry
