/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Polyhedron

/-!
# Vertices and geometric monotone maps

Realizing a monotone map takes the positive vertices onto
the new support. In particular it preserves all skeleta.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

/-- A vertex with unit mass. -/
abbrev pt (i : P) : Poly P := Realization.vertex i

theorem pt_pos {i j : P} : 0 < (pt i).weight j ↔ j = i := by
  classical
  by_cases h : j = i <;> simp [pt, h]

theorem pt_mem (i : P) : i ∈ support (pt i) := mem_support.mpr (pt_pos.mpr rfl)

theorem pt_support (i : P) : support (pt i) = {i} := by
  ext j
  rw [mem_support, pt_pos, Finset.mem_singleton]

theorem pt_skel {k : ℕ} (hk : 1 ≤ k) (i : P) : pt i ∈ skel P k := by
  change (support (pt i)).card ≤ k
  rwa [pt_support, Finset.card_singleton]

theorem sum_pt (i : P) (f : P → ℝ) : ∑ j, (pt i).weight j * f j = f i := by
  classical
  simp [pt, ite_mul]

theorem order_pt (f : P →o Q) (i : P) : Realization.map f (pt i) = pt (f i) := by
  classical
  apply ext
  intro j
  rw [Realization.map_weight, Finset.sum_eq_single i]
  · simp [pt, eq_comm]
  · intro l _ hl
    simp [pt, hl]
  · simp

theorem mem_order {f : P →o Q} {x : Poly P} {j : Q} :
    j ∈ support (Realization.map f x) ↔ ∃ i ∈ support x, f i = j := by
  rw [mem_support, Realization.map_weight_pos]
  simp only [mem_support]

theorem support_order [DecidableEq Q] (f : P →o Q) (x : Poly P) :
    support (Realization.map f x) = (support x).image f :=
  Finset.ext fun _ ↦ mem_order.trans Finset.mem_image.symm

theorem order_skel (f : P →o Q) {k : ℕ} {x : Poly P} (hx : x ∈ skel P k) :
    Realization.map f x ∈ skel Q k := by
  classical
  change (support (Realization.map f x)).card ≤ k
  rw [support_order]
  exact Finset.card_image_le.trans hx

theorem support_order_mono (f : P →o Q) {x y : Poly P} (h : support x ⊆ support y) :
    support (Realization.map f x) ⊆ support (Realization.map f y) := by
  classical
  rw [support_order, support_order]
  exact Finset.image_mono _ h

end Poly

end TopologyByExample.CellLike
