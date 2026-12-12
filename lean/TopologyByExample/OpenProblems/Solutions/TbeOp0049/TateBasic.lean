/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Tate
public import Mathlib.Algebra.CharP.Two

/-!
# The mod-two coboundary on pairs

Here are the square-zero and product identities for the sum of the usual
coboundary with the norm of the transposition.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder.Tate.Complex

variable {I : Type} (C : Complex I)


/-- Evaluation of a cochain on a chain. -/
abbrev ev (f : I → F) := Finsupp.linearCombination F f

theorem ev_add (f g : I → F) (x : I →₀ F) :
    ev (fun i ↦ f i + g i) x = ev f x + ev g x := by
  simp only [ev, Finsupp.linearCombination_apply, smul_add,
    Finsupp.sum_add]

theorem ev_congr {f g : I → F} {x : I →₀ F} (h : ∀ i, x i ≠ 0 → f i = g i) :
    ev f x = ev g x := by
  simp only [ev, Finsupp.linearCombination_apply]
  exact Finsupp.sum_congr fun i hi ↦ by rw [h i (Finsupp.mem_support_iff.mp hi)]

theorem ev_zero {f : I → F} {x : I →₀ F} (h : ∀ i, x i ≠ 0 → f i = 0) :
    ev f x = 0 :=
  (ev_congr (g := 0) h).trans (Finsupp.linearCombination_zero_apply F x)

theorem ev_mul (f : I → F) (a : F) (x : I →₀ F) :
    ev (fun i ↦ f i * a) x = ev f x * a := by
  simp only [ev, Finsupp.linearCombination_apply, smul_eq_mul, Finsupp.sum_mul, mul_assoc]

theorem mul_ev (a : F) (f : I → F) (x : I →₀ F) :
    ev (fun i ↦ a * f i) x = a * ev f x := by
  simp_rw [mul_comm a, ev_mul]

theorem ev_comm (K : I → I → F) (x y : I →₀ F) :
    ev (fun i ↦ ev (K i) y) x = ev (fun j ↦ ev (fun i ↦ K i j) x) y := by
  simp only [ev, Finsupp.linearCombination_apply, smul_eq_mul, Finsupp.mul_sum]
  rw [Finsupp.sum_comm]
  exact Finsupp.sum_congr fun j _ ↦ Finsupp.sum_congr fun i _ ↦ mul_left_comm _ _ _

theorem d_add (f g : I → F) (i : I) :
    C.d (fun x ↦ f x + g x) i = C.d f i + C.d g i :=
  ev_add f g _

theorem d_congr {f g : I → F} {i : I} (h : ∀ j, C.bd i j ≠ 0 → f j = g j) :
    C.d f i = C.d g i :=
  ev_congr h

theorem d_zero {f : I → F} {i : I} (h : ∀ j, C.bd i j ≠ 0 → f j = 0) :
    C.d f i = 0 :=
  ev_zero h

theorem d_d (f : I → F) (i : I) : C.d (C.d f) i = 0 := by
  unfold d
  rw [← Finsupp.linearCombination_linearCombination, C.sq, map_zero]

theorem delta_add (K L : I → I → F) (i j : I) :
    C.delta (fun x y ↦ K x y + L x y) i j = C.delta K i j + C.delta L i j := by
  simp only [delta, d_add]
  ac_rfl

theorem delta_mul (f g : I → F) (i j : I) :
    C.delta (fun x y ↦ f x * g y) i j =
      C.d f i * g j + f i * C.d g j + f i * g j + f j * g i := by
  unfold delta d
  rw [ev_mul, mul_ev]

open CharTwo in
theorem delta_primitive (t : I → F) (i j : I) :
    C.delta (fun x y ↦ t x * t y + C.d t x * t y) i j = C.d t i * C.d t j := by
  rw [C.delta_add (fun x y ↦ t x * t y) (fun x y ↦ C.d t x * t y),
    C.delta_mul, C.delta_mul, d_d, zero_mul, zero_add, mul_comm (t j) (t i),
    mul_comm (t i) (C.d t j)]
  simp [add_assoc, add_comm, add_left_comm]

theorem d_comm (K : I → I → F) (i j : I) :
    C.d (fun x ↦ C.d (K x) j) i = C.d (fun y ↦ C.d (fun x ↦ K x y) i) j :=
  ev_comm K _ _

open CharTwo in
theorem delta_delta (K : I → I → F) (i j : I) : C.delta (C.delta K) i j = 0 := by
  unfold delta
  simp only [d_add, d_d]
  rw [C.d_comm K i j]
  simp [add_assoc, add_comm, add_left_comm]

theorem delta_congr {K L : I → I → F} {s : Set I} (h : C.Closed s)
    (he : ∀ i ∈ s, ∀ j ∈ s, K i j = L i j) {i j : I} (hi : i ∈ s) (hj : j ∈ s) :
    C.delta K i j = C.delta L i j := by
  unfold delta
  rw [C.d_congr (g := fun x ↦ L x j) (fun x hx ↦ he x (h _ hi x hx) j hj),
    C.d_congr (f := K i) (g := L i) (fun x hx ↦ he i hi x (h _ hj x hx)),
    he i hi j hj, he j hj i hi]

end TopologyByExample.OpenProblems.Schauder.Tate.Complex
