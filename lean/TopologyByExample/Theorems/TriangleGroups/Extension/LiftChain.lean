/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Extension.Square
public import TopologyByExample.Theorems.TriangleGroups.Extension.Braid

/-!
# Consistent choices of lifts along the chain

Start with any lift and choose each successor so that the cube
of the product equals the central sign. This guarantees the
braid relations without any further change of sign.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv

namespace TopologyByExample.TriangleGroups.Extension

open Letters

variable {E : Type*} [Group E] {p : E →* Perm (Fin 17)} {z : E}

private theorem fold {x : E} (hc : Commute x z) (hz : z ^ 2 = 1) (hx : x ^ 2 = z) :
    x * z * x = 1 := by
  rw [hc.eq, mul_assoc, ← sq, hx, ← sq, hz]

private theorem distant {x y : E} (hc : Commute x z) (hz : z ^ 2 = 1)
    (hx : x ^ 2 = z) (hy : y ^ 2 = z) (he : (x * y) ^ 2 = z) :
    x * y = z * (y * x) := by
  calc
    _ = x * y * (x * z * x) := by rw [fold hc hz hx, mul_one]
    _ = (x * y) ^ 2 * (y * x) := by rw [← hy]; simp only [sq, mul_assoc]
    _ = _ := by rw [he]

private theorem adjacent {x y : E} (hc : Commute x z) (hz : z ^ 2 = 1)
    (hx : x ^ 2 = z) (hy : y ^ 2 = z) (he : (x * y) ^ 3 = z) :
    x * y * x = y * x * y := by
  suffices h : x * y * x * (y * x * y) = y * x * y * (y * x * y) from mul_right_cancel h
  calc
    _ = (x * y) ^ 3 := by simp only [pow_succ, pow_zero, one_mul, mul_assoc]
    _ = y * y := he.trans (by rw [← sq, hy])
    _ = y * (x * z * x) * y := by rw [fold hc hz hx, mul_one]
    _ = _ := by rw [← hy]; simp only [sq, mul_assoc]

variable (h : Binary p)

include h

theorem Binary.lift_chain (hz : p z = 1) (m : ℕ → Perm (Fin 17)) (n : ℕ)
    (hm : ∀ i, i < n → m i ∈ G)
    (ht : ∀ i, i + 1 < n → (m i * m (i + 1)) ^ 3 = 1) :
    ∃ s : ℕ → E, (∀ i, i < n → p (s i) = m i) ∧
      ∀ i, i + 1 < n → (s i * s (i + 1)) ^ 3 = z := by
  induction n with
  | zero => exact ⟨fun _ ↦ 1, fun _ hi ↦ (by omega), fun _ hi ↦ (by omega)⟩
  | succ n ih =>
    obtain ⟨s, hs, he⟩ := ih (fun i hi ↦ hm i (by omega)) (fun i hi ↦ ht i (by omega))
    cases n with
    | zero =>
      obtain ⟨v, hv⟩ := h.lift (hm 0 (by decide))
      refine ⟨fun _ ↦ v, fun i hi ↦ ?_, fun _ hi ↦ (by omega)⟩
      rwa [show i = 0 by omega]
    | succ n =>
      obtain ⟨v, hv, hv'⟩ := h.next_lift hz (s n) (hm (n + 1) (by omega))
        (by rw [hs n (by omega)]; exact ht n (by omega))
      refine ⟨fun i ↦ if i = n + 1 then v else s i, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
      · dsimp only
        split
        · subst i
          exact hv
        exact hs i (by omega)
      dsimp only
      rw [ite_eq_right (show i ≠ n + 1 by omega)]
      by_cases h' : i = n
      · subst i
        rwa [ite_eq_left rfl]
      rw [ite_eq_right (show i + 1 ≠ n + 1 by omega)]
      exact he i (by omega)

theorem Binary.signed {u} (hu : p u = a) (m : ℕ → Perm (Fin 17)) (n : ℕ)
    (hm : ∀ i, i < n → m i ∈ G)
    (hsq : ∀ i, i < n → (m i).cycleType = {2, 2})
    (hd : ∀ i j, i < n → j < n → i + 1 < j ∨ j + 1 < i → (m i * m j).cycleType = {2, 2})
    (ht : ∀ i, i + 1 < n → (m i * m (i + 1)) ^ 3 = 1) :
    ∃ s : ℕ → E, (∀ i, i < n → p (s i) = m i) ∧ SignedChain (u ^ 2) s n := by
  have hz : p (u ^ 2) = 1 := by rw [map_pow, hu, ← order_a, pow_orderOf_eq_one]
  obtain ⟨s, hs, hc⟩ := h.lift_chain hz m n hm ht
  have sq (i) (hi : i < n) : s i ^ 2 = u ^ 2 := by
    apply h.double_square hu
    rw [hs i hi]
    exact hsq i hi
  refine ⟨s, hs, fun x ↦ (h.shift hz x).symm, sq, ?_, ?_⟩
  · intro i j hi hj hij
    apply distant (h.shift hz _) (h.square hz) (sq i hi) (sq j hj)
    apply h.double_square hu
    rw [map_mul, hs i hi, hs j hj]
    exact hd i j hi hj hij
  intro i hi
  exact adjacent (h.shift hz _) (h.square hz) (sq i (by omega)) (sq _ hi) (hc _ hi)

end TopologyByExample.TriangleGroups.Extension
