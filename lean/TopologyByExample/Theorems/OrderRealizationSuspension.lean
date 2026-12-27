/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SuspensionOrder
public import TopologyByExample.Theorems.SparseTwin034
import Mathlib.Topology.Homeomorph.Quotient

/-!
# Realizing a suspension order

For a nonempty order complex the cylinder projection onto the enlargement
is surjective. Read off the parameter from the difference of the pole
weights and renormalize the base coordinates if they have positive mass.
The fibre relation then identifies the realization as the unreduced
suspension of the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Topology
open scoped unitInterval

namespace TopologyByExample.McCord.Suspend

variable {P : Type*} [PartialOrder P] [Fintype P]

private theorem parameter (w : Realization (Suspend P)) :
    ∃ t : I, south t = w.weight (pole false) ∧ north t = w.weight (pole true) ∧
      equator t = ∑ i, w.weight (base i) := by
  have hs := w.weight_nonneg (pole false)
  have hn := w.weight_nonneg (pole true)
  have he := w.sum_weight
  rw [sum_vertices] at he
  have hv : 0 ≤ ∑ i, w.weight (base i) := Finset.sum_nonneg fun i _ ↦ w.weight_nonneg _
  let t : I := ⟨(1 - w.weight (pole false) + w.weight (pole true)) / 2,
    by constructor <;> linarith⟩
  have ht : 2 * t.val = 1 - w.weight (pole false) + w.weight (pole true) := by
    dsimp only [t]
    ring
  have hz : w.weight (pole false) = 0 ∨ w.weight (pole true) = 0 := by
    by_contra! h
    have hc := w.weight_comparable (hs.lt_of_ne h.1.symm) (hn.lt_of_ne h.2.symm)
    change false = true ∨ true = false at hc
    simp at hc
  have h : south t = w.weight (pole false) ∧ north t = w.weight (pole true) := by
    unfold south north
    rw [ht]
    rcases hz with hz | hz
    · rw [max_eq_right (by linarith), max_eq_left (by linarith)]
      constructor <;> linarith
    · rw [max_eq_left (by linarith), max_eq_right (by linarith)]
      constructor <;> linarith
  exact ⟨t, h.1, h.2, by rw [equator, h.1, h.2]; linarith⟩

private theorem base_point [Nonempty (Realization P)] (w : Realization (Suspend P)) (t : I)
    (he : equator t = ∑ i, w.weight (base i)) :
    ∃ x : Realization P, ∀ i, equator t * x.weight i = w.weight (base i) := by
  rcases (equator_nonneg t).eq_or_lt with h | h
  · refine ⟨Classical.arbitrary _, fun i ↦ ?_⟩
    rw [← h, zero_mul]
    exact le_antisymm (w.weight_nonneg _) ((Finset.single_le_sum
      (f := fun i ↦ w.weight (base i)) (fun j _ ↦ w.weight_nonneg _)
      (Finset.mem_univ i)).trans (h.trans he).ge)
  · let x : Realization P :=
      ⟨fun i ↦ w.weight (base i) / equator t,
        fun _ ↦ div_nonneg (w.weight_nonneg _) h.le,
        by rw [← Finset.sum_div, ← he, div_self h.ne'],
        fun _ _ hi hj ↦ w.weight_comparable ((div_pos_iff_of_pos_right h).mp hi)
          ((div_pos_iff_of_pos_right h).mp hj)⟩
    exact ⟨x, fun i ↦ mul_div_cancel₀ _ h.ne'⟩

/-- Both poles are reached since the equator is nonempty. -/
theorem cylinder_surjective [Nonempty (Realization P)] :
    Function.Surjective (cylinder (P := P)) := by
  intro w
  obtain ⟨t, hs, hn, he⟩ := parameter w
  obtain ⟨x, hx⟩ := base_point w t he
  refine ⟨(x, t), Subtype.ext (funext fun v ↦ ?_)⟩
  rcases v with p | (_ | _)
  · exact hx p
  · exact hs
  · exact hn

/-- An order triangulation of a nonempty space induces a triangulation of
its unreduced suspension by adjoining two incomparable maxima. -/
def homeomorph {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X] [Nonempty X]
    (e : Realization P ≃ₜ X) : Realization (Suspend P) ≃ₜ CWSuspension X := by
  have : Nonempty (Realization P) := Nonempty.map e.symm inferInstance
  have : CompactSpace (Realization P) := compactSpace_realization
  have : T2Space (Realization (Suspend P)) := Realization.t2Space
  have hc : IsQuotientMap (cylinder (P := P)) :=
    cylinder.continuous.isClosedMap.isQuotientMap cylinder.continuous cylinder_surjective
  let q : C(X × I, CWSuspension X) := ⟨CWSuspension.q, CWSuspension.continuous_q⟩
  have hq : IsQuotientMap q := CWSuspension.quotient
  let f := e.prodCongr (Homeomorph.refl I)
  have he (x y : Realization P × I) :
      Setoid.ker cylinder x y ↔ Setoid.ker q (f x) (f y) := by
    change cylinder (x.1, x.2) = cylinder (y.1, y.2) ↔
      CWSuspension.q (e x.1, x.2) = CWSuspension.q (e y.1, y.2)
    rw [cylinder_eq, CWSuspension.eq_iff, e.injective.eq_iff]
  let d := Homeomorph.Quotient.congr (rX := Setoid.ker cylinder) (rY := Setoid.ker q) f he
  exact hc.homeomorph.symm.trans (d.trans hq.homeomorph)

end TopologyByExample.McCord.Suspend
