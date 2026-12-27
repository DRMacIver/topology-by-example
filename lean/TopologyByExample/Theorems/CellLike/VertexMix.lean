/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LabeledEdge

/-!
# Straight contraction of the edges toward an apex

The segment from a point of an edge to a chosen vertex
stays within the union of triangles, even when the vertex
does not belong to the edge.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace Weights

variable {P : Type*} {x : Weights P} {o : P}

/-- Interpolate toward a vertex in barycentric coordinates. -/
def toward (o : P) (x : Weights P) (t : I) : Weights P :=
  fun i ↦ (1 - (t : ℝ)) * x i + t * vertex o i

@[simp] theorem toward_zero (o : P) (x : Weights P) : toward o x 0 = x := by
  funext i
  simp [toward]

@[simp] theorem toward_one (o : P) (x : Weights P) : toward o x 1 = vertex o := by
  funext i
  simp [toward]

@[fun_prop]
theorem continuous_toward {Y : Type*} [TopologicalSpace Y]
    {f : Y → Weights P} {t : Y → I} (hf : Continuous f) (ht : Continuous t) (o : P) :
    Continuous (fun y ↦ toward o (f y) (t y)) := by
  refine continuous_pi fun i ↦ ?_
  unfold toward
  fun_prop

variable [Fintype P] {s : Finset P}

theorem On.toward (hx : On s x) (ho : o ∈ s) (t : I) : On s (Weights.toward o x t) := by
  have h := Skel.on (vertex_mem ho)
  refine ⟨fun i ↦ add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) (hx.nonneg i))
    (mul_nonneg t.property.1 (h.nonneg i)), ?_, ?_⟩
  · unfold Weights.toward
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
      hx.mass, h.mass, mul_one, mul_one, sub_add_cancel]
  · intro i hi
    by_contra hn
    exact hi (by rw [Weights.toward, hx.zero hn, h.zero hn, mul_zero, mul_zero, add_zero])

theorem toward_mem {k : ℕ} (ho : o ∈ s) (hx : x ∈ Skel k s) (t : I) :
    toward o x t ∈ Skel (k + 1) s := by
  classical
  obtain ⟨u, hu, hc, he⟩ := hx
  refine ⟨insert o u, Finset.insert_subset ho hu, (Finset.card_insert_le _ _).trans
    (Nat.add_le_add_right hc 1), ?_⟩
  exact (he.mono (Finset.subset_insert _ _)).toward (Finset.mem_insert_self _ _) t

end Weights

end TopologyByExample.CellLike
