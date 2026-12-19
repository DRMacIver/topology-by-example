/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathDevelopmentCore
import Mathlib.Tactic.TypeStar

/-!
# Comparing developments across a homotopy square

On a rectangle contained in one chart the two routes across the rectangle have
the same increment. Apply this on a finite grid and use the two constant edges
to identify the final values of the developments along opposite sides.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.FreeCharts

/-- Developments starting at the identity have equal final values on opposite edges
of a square with the other two edges constant, provided all rows and columns develop. -/
theorem square {X G ι : Type*} [TopologicalSpace X] [Group G] {U : ι → Set X}
    {k : ι → X → G} (ho : ∀ i, IsOpen (U i)) (H : I × I → X) (hc : Continuous H)
    (hu : ∀ s t, ∃ i, H (s, t) ∈ U i)
    (h0 : ∀ s, H (s, 0) = H (0, 0)) (h1 : ∀ s, H (s, 1) = H (0, 1))
    (D : I → I → G) (hd : ∀ s, Develops U k (fun t ↦ H (s, t)) (D s))
    (hz : ∀ s, D s 0 = 1) (V : I → I → G)
    (hv : ∀ t, Develops U k (fun s ↦ H (s, t)) (V t)) :
    D 0 1 = D 1 1 := by
  obtain ⟨f, hf, hm, ⟨N, hN⟩, hgrid⟩ :=
    exists_monotone_Icc_subset_open_cover_unitInterval_prod_self
      (c := fun i ↦ H ⁻¹' U i) (fun i ↦ (ho i).preimage hc)
      (fun p _ ↦ mem_iUnion.mpr (hu p.1 p.2))
  have edge (t : I) (h : ∀ s, H (s, t) = H (0, t)) (a b : I) (hab : a ≤ b) :
      V t b = V t a := by
    obtain ⟨i, hi⟩ := hu 0 t
    have he := hv t i a b hab fun s _ ↦ by simpa only [h] using hi
    simpa only [h, inv_mul_cancel, one_mul] using he
  have row (n : ℕ) : D (f (n + 1)) 1 = D (f n) 1 := by
    have hs := hm (Nat.le_succ n)
    have col (m : ℕ) : D (f (n + 1)) (f m) =
        V (f m) (f (n + 1)) * (V (f m) (f n))⁻¹ * D (f n) (f m) := by
      induction m with
      | zero => rw [hf, hz, hz, edge 0 h0 _ _ hs, mul_inv_cancel, one_mul]
      | succ m ih =>
        have ht := hm (Nat.le_succ m)
        obtain ⟨i, hi⟩ := hgrid n m
        have left := hv (f m) i _ _ hs fun s h ↦ hi (a := (s, f m)) ⟨h, left_mem_Icc.mpr ht⟩
        have right := hv (f (m + 1)) i _ _ hs fun s h ↦
          hi (a := (s, f (m + 1))) ⟨h, right_mem_Icc.mpr ht⟩
        have bottom := hd (f n) i _ _ ht fun t h ↦
          hi (a := (f n, t)) ⟨left_mem_Icc.mpr hs, h⟩
        have top := hd (f (n + 1)) i _ _ ht fun t h ↦
          hi (a := (f (n + 1), t)) ⟨right_mem_Icc.mpr hs, h⟩
        rw [top, bottom, ih, left, right]
        simp [mul_assoc]
    have he := col N
    rwa [hN N le_rfl, edge 1 h1 _ _ hs, mul_inv_cancel, one_mul] at he
  have rows (n : ℕ) : D 0 1 = D (f n) 1 := by
    induction n with
    | zero => rw [hf]
    | succ n ih => rw [row n, ih]
  simpa only [hN N le_rfl] using rows N

end TopologyByExample.FreeCharts
