/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Topology.Homotopy.Basic
import Mathlib.Tactic

/-!
# Nonvanishing homotopies and the quaternion product

Keep all the homotopies in the punctured space of pairs of complex
numbers. This lets us work with polynomials until a single normalization
at the end. The product on pairs used here is quaternion multiplication
in complex coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace Topology
open scoped ComplexConjugate

namespace TopologyByExample.OpenProblems.Resolved.Periodic

/-- The two complex coordinates of a quaternion. -/
abbrev Pair := ℂ × ℂ

/-- Quaternion product. -/
def mul (x y : Pair) : Pair :=
  (x.1 * y.1 - x.2 * conj y.2, x.1 * y.2 + x.2 * conj y.1)

/-- Quaternion conjugation. -/
def adj (x : Pair) : Pair := (conj x.1, -x.2)

/-- The positive real factor in the product with the conjugate. -/
def weight (x : Pair) := Complex.normSq x.1 + Complex.normSq x.2

theorem weight_pos {x : Pair} (hx : x ≠ 0) : 0 < weight x := by
  have h : x.1 ≠ 0 ∨ x.2 ≠ 0 := not_and_or.mp (fun h ↦ hx (Prod.ext h.1 h.2))
  rcases h with h | h
  · exact add_pos_of_pos_of_nonneg (Complex.normSq_pos.mpr h) (Complex.normSq_nonneg _)
  exact add_pos_of_nonneg_of_pos (Complex.normSq_nonneg _) (Complex.normSq_pos.mpr h)

theorem mul_assoc (x y z : Pair) : mul (mul x y) z = mul x (mul y z) := by
  ext <;> simp [mul] <;> ring

theorem mul_adj (x : Pair) : mul x (adj x) = ((weight x : ℂ), 0) := by
  apply Prod.ext
  · simp [mul, adj, weight, Complex.mul_conj]
  simp [mul, adj, mul_comm]

theorem adj_mul (x : Pair) : mul (adj x) x = ((weight x : ℂ), 0) := by
  apply Prod.ext
  · simp [mul, adj, weight, Complex.mul_conj, mul_comm]
  simp [mul, adj, mul_comm]

theorem mul_ne {x y : Pair} (hx : x ≠ 0) (hy : y ≠ 0) : mul x y ≠ 0 := by
  intro h
  have e := congrArg (mul (adj x)) h
  rw [← mul_assoc, adj_mul] at e
  have hw : (weight x : ℂ) ≠ 0 := by exact_mod_cast (weight_pos hx).ne'
  apply hy
  simpa [mul, Prod.ext_iff, hw] using e

theorem adj_ne {x : Pair} (hx : x ≠ 0) : adj x ≠ 0 := by
  simpa [adj, Prod.ext_iff] using hx

variable {X : Type} [TopologicalSpace X]

@[fun_prop]
theorem continuous_mul_pair {f g : X → Pair} (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x ↦ mul (f x) (g x)) := by unfold mul; fun_prop

@[fun_prop]
theorem continuous_adj {f : X → Pair} (hf : Continuous f) :
    Continuous (fun x ↦ adj (f x)) := by unfold adj; fun_prop

/-- Homotopy of maps through nonzero pairs. -/
def Moves (f g : X → Pair) : Prop :=
  ∃ H : unitInterval × X → Pair, Continuous H ∧ (∀ t x, H (t, x) ≠ 0) ∧
    (∀ x, H (0, x) = f x) ∧ ∀ x, H (1, x) = g x

namespace Moves

variable {f g h f' g' : X → Pair}

theorem refl (hf : Continuous f) (hne : ∀ x, f x ≠ 0) : Moves f f :=
  ⟨fun v ↦ f v.2, hf.comp continuous_snd, fun _ ↦ hne, fun _ ↦ rfl, fun _ ↦ rfl⟩

theorem symm (h : Moves f g) : Moves g f := by
  obtain ⟨H, hc, hn, ha, hb⟩ := h
  exact ⟨fun v ↦ H (unitInterval.symm v.1, v.2), by fun_prop, fun t ↦ hn (unitInterval.symm t),
    fun x ↦ by simpa using hb x, fun x ↦ by simpa using ha x⟩

theorem trans (h₁ : Moves f g) (h₂ : Moves g h) : Moves f h := by
  obtain ⟨F, hf, nf, fa, fb⟩ := h₁
  obtain ⟨G, hg, ng, ga, gb⟩ := h₂
  let a : C(X, Pair) := ⟨fun x ↦ F (0, x), by fun_prop⟩
  let b : C(X, Pair) := ⟨fun x ↦ F (1, x), by fun_prop⟩
  let c : C(X, Pair) := ⟨fun x ↦ G (1, x), by fun_prop⟩
  let u : a.Homotopy b := ⟨⟨F, hf⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  let v : b.Homotopy c := ⟨⟨G, hg⟩, fun x ↦ (ga x).trans (fb x).symm, fun _ ↦ rfl⟩
  refine ⟨u.trans v, (u.trans v).continuous, ?_, fun x ↦ ((u.trans v).map_zero_left x).trans
    (fa x), fun x ↦ ((u.trans v).map_one_left x).trans (gb x)⟩
  intro t x
  rw [ContinuousMap.Homotopy.trans_apply]
  split
  · exact nf _ _
  exact ng _ _

theorem product (u : Moves f g) (v : Moves f' g') :
    Moves (fun x ↦ mul (f x) (f' x)) (fun x ↦ mul (g x) (g' x)) := by
  obtain ⟨F, hf, nf, fa, fb⟩ := u
  obtain ⟨G, hg, ng, ga, gb⟩ := v
  exact ⟨fun p ↦ mul (F p) (G p), by fun_prop, fun t x ↦ mul_ne (nf t x) (ng t x),
    fun x ↦ congrArg₂ mul (fa x) (ga x), fun x ↦ congrArg₂ mul (fb x) (gb x)⟩

theorem left_ne (u : Moves f g) (x : X) : f x ≠ 0 := by
  obtain ⟨_, _, hn, h₀, _⟩ := u
  rw [← h₀ x]
  exact hn _ _

end Moves

end TopologyByExample.OpenProblems.Resolved.Periodic
