/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Free

/-!
# Meeting sign requests on the new coset

Adapted from Deklan Webster's prescription argument in `BiconnectedGroups`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}
  {H : AddSubgroup (Coordinate → X)} {B : Set X}

variable [IsTopologicalAddGroup X] [PolishSpace X]

omit [PolishSpace X] in
private theorem request (w : Wall f) (i : Coordinate) (a : Stage) (e : H ↪ ℝ) :
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ ∀ x ∈ U, ∀ y : H, ∀ b,
      wish i a = some (e y, b) → Sign b (f (x + y.val i)) := by
  by_cases h : ∃ y : H, ∃ b, wish i a = some (e y, b)
  · obtain ⟨y,b,he⟩ := h
    obtain ⟨ho,z,hz⟩ := w.side b
    refine ⟨_, ho.preimage (continuous_id.add (continuous_const (y := y.val i))),
      ⟨z + y.val i, ?_⟩, ?_⟩
    · change Sign b (f (z + y.val i + y.val i))
      rwa [w.cancel]
    · intro x hx y' b' h'
      obtain ⟨hyy, rfl⟩ := Prod.mk.inj (Option.some.inj (he.symm.trans h'))
      obtain rfl := e.injective hyy
      exact hx
  exact ⟨univ, isOpen_univ, univ_nonempty, fun _ _ y b hw ↦ (h ⟨y, b, hw⟩).elim⟩

/-- Extend a countable prescription to a new generator, assigning a
different real parameter to every member of the new coset. -/
theorem fill_signs (w : Wall f) (hm : meagreCoveringNumber = 𝔠)
    (hH : #H < 𝔠) (hB : #B < 𝔠) (a : Stage)
    {J : Set Coordinate} (hJ : J.Countable) {z : Coordinate → X}
    (hz : ∀ i ∈ J, Fresh f H B i (z i)) :
    ∃ x : Coordinate → X, EqOn x z J ∧ (∀ i, Fresh f H B i (x i)) ∧
      ∀ y ∈ H, ∃ r, Honours f (x + y) a r := by
  classical
  have : Nonempty (H ↪ ℝ) := (hH.le.trans_eq mk_real.symm : #H ≤ #ℝ)
  obtain ⟨e⟩ := this
  choose U ho hn hu using fun i ↦ request w i a e
  choose p hp hpf using fun i ↦ w.fresh_free hm hH hB i _ (ho i) (hn i)
  let x (i : Coordinate) := if i ∈ J then z i else p i
  refine ⟨x, fun _ hi ↦ ite_eq_left hi, ?_, ?_⟩
  · intro i
    by_cases hi : i ∈ J
    · simpa [x, hi] using hz i hi
    · simpa [x, hi] using hpf i
  · intro y hy
    refine ⟨e ⟨y,hy⟩, J, hJ, fun i hi b hb ↦ ?_⟩
    rw [Pi.add_apply, show x i = p i from ite_eq_right hi]
    exact hu i _ (hp i) ⟨y,hy⟩ b hb

end TopologyByExample.BooleanLipham
