/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BooleanGrid.TreeLayers
import Mathlib.Data.Finset.Max

/-!
# Separation for the tree of Boolean grids

At a deepest nonzero coordinate of a vector a sufficiently cheap
representing word must have a nonzero local flag. A nonzero flag gives
a nonzero child contribution. This must be cancelled by a further
nonzero flag. A finite word cannot have flags at arbitrarily large depths.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Banach.BooleanGrid.Tree

/-- The cost of a possible incoming contribution at a vertex. -/
def incomingCost : Node → ℝ
  | [] => 1
  | p :: _ => ((p.1 + 1 : ℕ) : ℝ)⁻¹

theorem incomingCost_pos (t : Node) : 0 < incomingCost t := by
  cases t with
  | nil => exact one_pos
  | cons p t => rw [incomingCost]; positivity

/-- An inexpensive representation cannot reach the vertex from its parent. -/
theorem coords_eq_flag {l : List (Node × Pattern)} {t : Node}
    (hl : (l.map price).sum < incomingCost t) :
    coords (l.map term).sum t = flag (subtotal t l) := by
  cases t with
  | nil => exact coords_nil _
  | cons p t =>
    have he : coordinate p (subtotal t l) = 0 :=
      coordinate_eq_zero_of_cost_lt p ((cost_layer_le t l).trans_lt hl)
    rw [coords_cons, he, add_zero]

/-- In a word of cost below one, a vertex with a nonzero flag contributes
nontrivially on at least one child. -/
theorem exists_child {l : List (Node × Pattern)} (hl : (l.map price).sum < 1)
    {t : Node} (ht : flag (subtotal t l) ≠ 0) :
    ∃ p, coordinate p (subtotal t l) ≠ 0 := by
  by_contra! h
  have he : subtotal t l = 0 :=
    sum_eq_zero_of_cost_lt_one ((cost_layer_le t l).trans_lt hl) h
  exact ht (by rw [he, map_zero])

/-- Every nonzero flag in a cheap word forces the sum of that word to
have a nonzero coordinate at strictly greater depth. -/
theorem exists_deeper {l : List (Node × Pattern)} (hl : (l.map price).sum < 1)
    {t : Node} (ht : flag (subtotal t l) ≠ 0) :
    ∃ u ∈ (coords (l.map term).sum).support, t.length < u.length := by
  let S := (l.map Prod.fst).toFinset.filter (fun u ↦ flag (subtotal u l) ≠ 0)
  have hS (u : Node) : u ∈ S ↔ flag (subtotal u l) ≠ 0 := by
    unfold S
    rw [Finset.mem_filter, List.mem_toFinset, and_iff_right_of_imp]
    intro hu
    by_contra hn
    exact hu (by rw [subtotal_eq_zero_of_notMem hn, map_zero])
  have htS := (hS t).mpr ht
  obtain ⟨u, hu, hmax⟩ := S.exists_max_image List.length ⟨t, htS⟩
  obtain ⟨p, hp⟩ := exists_child hl ((hS u).mp hu)
  have hzero : flag (subtotal (p :: u) l) = 0 := by
    by_contra hn
    exact (Nat.lt_succ_self u.length).not_ge (hmax _ ((hS _).mpr hn))
  refine ⟨p :: u, Finsupp.mem_support_iff.mpr ?_, Nat.lt_succ_of_le (hmax t htS)⟩
  rwa [coords_cons, hzero, zero_add]

/-- Weighted word length is positive on each nonzero finitely supported family. -/
theorem eq_zero_of_length_zero (x : GroupSpace) (hx : weightedLength term price x = 0) :
    x = 0 := by
  by_contra hn
  obtain ⟨t, ht, hmax⟩ := (coords x).support.exists_max_image List.length
    (Finsupp.support_nonempty_iff.mpr hn)
  let δ := min 1 (incomingCost t)
  have hδ : 0 < δ := lt_min one_pos (incomingCost_pos _)
  have he : ∃ l : List (Node × Pattern), (l.map term).sum = x ∧ (l.map price).sum < δ := by
    by_contra! h
    exact hδ.not_ge ((weightedLength.lower term price (min_le_left _ _) h).trans_eq hx)
  obtain ⟨l, rfl, hl⟩ := he
  have ht' := Finsupp.mem_support_iff.mp ht
  rw [coords_eq_flag (lt_min_iff.mp hl).2] at ht'
  obtain ⟨u, hu, hu'⟩ := exists_deeper (lt_min_iff.mp hl).1 ht'
  exact hu'.not_ge (hmax u hu)

instance : NormedAddCommGroup GroupSpace :=
  (weightedLength.addGroupNorm term (fun a ↦ (price_pos a).le)
    (fun _ ↦ Finsupp.ext fun _ ↦ ZMod.neg_eq_self_mod_two _)
    eq_zero_of_length_zero).toNormedAddCommGroup

end TopologyByExample.Banach.BooleanGrid.Tree
