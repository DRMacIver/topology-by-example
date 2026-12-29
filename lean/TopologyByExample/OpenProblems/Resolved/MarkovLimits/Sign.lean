/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Perm.Sign
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Basic
public import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic

/-!
# A sign character invisible on any fixed list of coordinates

Index a product of copies of the symmetric group on three letters by the
small sets for a free ultrafilter. The nth element is a transposition in
the coordinates containing n. It tends to the identity along the ultrafilter,
yet an abstract sign character is negative on all these elements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.MarkovLimits

/-- The free ultrafilter used for both limits. -/
abbrev p := hyperfilter ℕ

/-- The sets negligible for the fixed ultrafilter. -/
abbrev Index := {S : Set ℕ // S ∉ p}

/-- The finite noncommutative coordinate group. -/
abbrev K := Equiv.Perm (Fin 3)

/-- The product group with a central sign coordinate. -/
abbrev G := (Index → K) × ℤˣ

/-- The transposition used to define the sequence. -/
def a : K := Equiv.swap 0 1

/-- The transposition used to test convergence. -/
def b : K := Equiv.swap 1 2

open Classical in
/-- Use the same transposition in every active coordinate. -/
def point (n : ℕ) : G := (fun s ↦ if n ∈ s.val then a else 1, 1)

/-- Two central points will be forced into incompatible closures. -/
def centre (u : ℤˣ) : G := (1, u)

/-- Evaluate the sign in a finite initial segment coordinate. -/
def signAt (n : ℕ) (g : G) : ℤˣ :=
  Equiv.Perm.sign (g.1 ⟨Iio n, notMem_hyperfilter_of_finite (finite_Iio _)⟩)

theorem stable (g : G) :
    ∃ u : ℤˣ, ∀ᶠ n in (p : Filter ℕ), signAt n g = u := by
  obtain ⟨u, hu⟩ := Ultrafilter.eq_pure_of_finite (p.map (fun n ↦ signAt n g))
  refine ⟨u, ?_⟩
  change {u} ∈ p.map (fun n ↦ signAt n g)
  rw [hu]
  exact rfl

/-- The limiting sign on the finite initial segments. -/
def sign : G →* ℤˣ where
  toFun g := (stable g).choose
  map_one' := by
    obtain ⟨n, hn⟩ := (stable 1).choose_spec.exists
    rw [← hn]
    exact map_one Equiv.Perm.sign
  map_mul' g h := by
    obtain ⟨n, hgh, hg, hh⟩ := ((stable (g * h)).choose_spec.and
      ((stable g).choose_spec.and (stable h).choose_spec)).exists
    rw [← hgh, ← hg, ← hh]
    exact map_mul Equiv.Perm.sign _ _

theorem sign_point (i : ℕ) : sign (point i) = -1 := by
  obtain ⟨n, h, hn⟩ := ((stable (point i)).choose_spec.and
    ((eventually_gt_atTop i).filter_mono Nat.hyperfilter_le_atTop)).exists
  change (stable (point i)).choose = -1
  rw [← h]
  simp [signAt, point, hn, a, Equiv.Perm.sign_swap (show (0 : Fin 3) ≠ 1 by decide)]

theorem sign_centre (u : ℤˣ) : sign (centre u) = 1 := by
  obtain ⟨n, hn⟩ := (stable (centre u)).choose_spec.exists
  change (stable (centre u)).choose = 1
  rw [← hn]
  exact map_one Equiv.Perm.sign

/-- Shear the central factor by the limiting sign. -/
def twist : G ≃* G where
  toFun g := (g.1, g.2 * sign g)
  invFun g := (g.1, g.2 * (sign g)⁻¹)
  left_inv g := by
    change (g.1, g.2 * sign g * (sign (g * centre (sign g)))⁻¹) = g
    rw [map_mul, sign_centre, mul_one, mul_inv_cancel_right]
  right_inv g := by
    change (g.1, g.2 * (sign g)⁻¹ * sign (g * centre (sign g)⁻¹)) = g
    rw [map_mul, sign_centre, mul_one, inv_mul_cancel_right]
  map_mul' x y := by
    apply Prod.ext
    · rfl
    change x.2 * y.2 * sign (x * y) = x.2 * sign x * (y.2 * sign y)
    rw [map_mul]
    ac_rfl

end TopologyByExample.OpenProblems.Resolved.MarkovLimits
