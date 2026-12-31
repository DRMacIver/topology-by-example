/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Edges

/-!
# The sign of the thirteen-cycle

The two changed seven-cycles fit into the chain of twelve adjacent
transpositions. Their lifts of order seven are unique. Thus the
product has thirteenth power equal to the common square of lifts
of double transpositions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv

namespace TopologyByExample.TriangleGroups.Trifold

open Letters Extension Extension.SignedChain

variable {E : Type*} [Group E] {p : E →* Perm (Fin 17)}

private theorem map_front {s : ℕ → E} {m : ℕ → Perm (Fin 17)} (k : ℕ)
    (hs : ∀ i, i < k → p (s i) = m i) : p (front s k) = front m k := by
  induction k with
  | zero => simp [front]
  | succ k ih =>
    rw [front, map_mul, ih (fun i hi ↦ hs i (by omega)), hs k (by omega), front]

theorem joined (h : Binary p) {u v w : E} (hu : p u = a)
    (hv : p v = t₁ * b₁ * t₁⁻¹) (hw : p w = t₂ * b₂ * t₂⁻¹)
    (hv' : v ^ 7 = 1) (hw' : w ^ 7 = 1) : (v * w) ^ 13 = u ^ 2 := by
  have hz : p (u ^ 2) = 1 := by rw [map_pow, hu, ← order_a, pow_orderOf_eq_one]
  obtain ⟨s, hs, hc⟩ :=
    h.signed hu edge 12 edge_mem edge_type edge_pair edge_adjacent
  obtain ⟨hl, hr, he⟩ := hc.pair (h.square hz)
  have he₁ : p (front s 6) = p v := by
    rw [hv, ← initial]
    exact map_front 6 (fun i hi ↦ hs i (by omega))
  have he₂ : p (front (drop s 6) 6) = p w := by
    rw [hw, ← final]
    exact map_front 6 (fun i hi ↦ hs (6 + i) (by omega))
  rw [h.odd_unique (by decide) he₁ (hl.trans hv'.symm),
    h.odd_unique (by decide) he₂ (hr.trans hw'.symm)] at he
  exact he

end TopologyByExample.TriangleGroups.Trifold
