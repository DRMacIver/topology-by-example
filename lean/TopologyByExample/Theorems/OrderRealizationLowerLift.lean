/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderRealizationMap

/-!
# Lifting a chain by its greatest vertex

A monotone map that is bijective on each principal lower set has a useful
lifting property on order complexes. A preimage of the greatest supported
vertex determines a unique lift. All barycentric weights are unchanged on
the chosen lower set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.McCord.Realization

variable {P Q : Type*} [PartialOrder P] [PartialOrder Q]

/-- Every lower interval beneath a vertex maps bijectively onto the one beneath its image. -/
@[expose] def LowerLifts (f : P →o Q) : Prop :=
  ∀ p q, q ≤ f p → ∃! i, i ≤ p ∧ f i = q

namespace LowerLifts

variable {f : P →o Q} (h : LowerLifts f)

include h

theorem inj {p i j : P} (hi : i ≤ p) (hj : j ≤ p) (e : f i = f j) : i = j :=
  (h p _ (f.monotone hi)).unique ⟨hi, rfl⟩ ⟨hj, e.symm⟩

theorem reflect {p i j : P} (hi : i ≤ p) (hj : j ≤ p) (e : f i ≤ f j) : i ≤ j := by
  obtain ⟨k, ⟨hk, he⟩, -⟩ := h _ _ e
  exact (h.inj hi (hk.trans hj) he.symm).trans_le hk

variable [Fintype P] [Fintype Q]

/-- The weight at a vertex of the image can be read off in any lower interval
containing the support. -/
theorem weight_map (w : Realization P) {p i : P} (hw : w.greatestVertex ≤ p) (hi : i ≤ p) :
    (map f w).weight (f i) = w.weight i := by
  classical
  rw [map_weight, Finset.sum_eq_single_of_mem i (Finset.mem_univ _), ite_eq_left rfl]
  intro j _ hj
  split
  · refine le_antisymm (le_of_not_gt fun hp ↦ ?_) (w.weight_nonneg _)
    exact hj (h.inj ((w.le_greatestVertex hp).trans hw) hi ‹_›)
  · rfl

/-- A lift is unique once its greatest vertex has been fixed. -/
theorem unique {w z : Realization P} (e : map f w = map f z)
    (eg : w.greatestVertex = z.greatestVertex) : w = z := by
  refine Subtype.ext (funext fun i ↦ ?_)
  change w.weight i = z.weight i
  by_cases hi : i ≤ w.greatestVertex
  · rw [← h.weight_map w le_rfl hi, ← h.weight_map z eg.ge hi, e]
  · have hw : w.weight i = 0 := le_antisymm
      (le_of_not_gt fun hp ↦ hi (w.le_greatestVertex hp)) (w.weight_nonneg _)
    have hz : z.weight i = 0 := le_antisymm
      (le_of_not_gt fun hp ↦ hi ((z.le_greatestVertex hp).trans eg.ge)) (z.weight_nonneg _)
    exact hw.trans hz.symm

/-- Lift a realization point to any prescribed preimage of the greatest vertex. -/
theorem lift (w : Realization Q) (p : P) (hp : f p = w.greatestVertex) :
    ∃ z, map f z = w ∧ z.greatestVertex = p := by
  classical
  let u (i : P) := if i ≤ p then w.weight (f i) else 0
  have below (i) (hi : 0 < u i) : i ≤ p := by
    by_contra hn
    simp [u, hn] at hi
  have pos (i) (hi : 0 < u i) : 0 < w.weight (f i) := by
    simpa only [u, ite_eq_left (below i hi)] using hi
  have eq (q : Q) : (∑ i, if f i = q then u i else 0) = w.weight q := by
    by_cases hq : q ≤ f p
    · obtain ⟨i, ⟨hi, he⟩, hu⟩ := h _ _ hq
      rw [Finset.sum_eq_single_of_mem i (Finset.mem_univ _)]
      · simp [u, he, hi]
      intro j _ hj
      by_cases hjp : j ≤ p
      · exact ite_eq_right (fun e ↦ hj (hu _ ⟨hjp, e⟩))
      · simp [u, hjp]
    · have hz : w.weight q = 0 := le_antisymm
        (le_of_not_gt fun h' ↦ hq ((w.le_greatestVertex h').trans hp.ge)) (w.weight_nonneg _)
      rw [hz]
      exact Finset.sum_eq_zero fun i _ ↦ by
        split
        · unfold u
          split
          · exact False.elim (hq ((show f i = q from ‹_›).symm.trans_le (f.monotone ‹_›)))
          · rfl
        · rfl
  let z : Realization P :=
    ⟨u, fun i ↦ by unfold u; split <;> first | exact w.weight_nonneg _ | exact le_rfl,
      by
        have he := w.sum_weight
        simp_rw [← eq] at he
        rw [Finset.sum_comm] at he
        simpa using he,
      fun i j hi hj ↦ (w.weight_comparable (pos i hi) (pos j hj)).imp
        (h.reflect (below _ hi) (below _ hj)) (h.reflect (below _ hj) (below _ hi))⟩
  refine ⟨z, Subtype.ext (funext eq), le_antisymm (below _ z.weight_greatestVertex_pos) ?_⟩
  apply z.le_greatestVertex
  change 0 < u p
  simpa only [u, le_refl, ↓reduceIte, hp] using w.weight_greatestVertex_pos

/-- Such a surjection induces a surjection of realizations. -/
theorem surjective (hs : Function.Surjective f) : Function.Surjective (map f) := by
  intro w
  obtain ⟨p, hp⟩ := hs w.greatestVertex
  obtain ⟨z, hz, -⟩ := h.lift w p hp
  exact ⟨z, hz⟩

end LowerLifts

end TopologyByExample.McCord.Realization
