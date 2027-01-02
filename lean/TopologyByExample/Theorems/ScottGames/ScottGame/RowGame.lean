/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.RowsT1

/-!
# The point game on the rows

After an ordinary reply we may exclude its whole row, retaining the
target, unless the target is the limit point of that row. In the
exceptional row exclusion of individual replies suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScottGame.RowsT1

open X

/-- The cofinite test transfers to an arbitrary filter. -/
theorem except {ι : Type} {f : Filter X} (P : ι → Prop) (h : ∀ᶠ i in cofinite, P i)
    (Q : ι → X → Prop) (hq : ∀ i, ∀ᶠ z in f, Q i z) :
    ∀ᶠ z in f, ∀ i, ¬P i → Q i z :=
  (eventually_cofinite.mp h).eventually_all.mpr fun i _ ↦ hq i

theorem converges (x : X) (f : Filter X)
    (h : x ∈ ordinary → ∀ᶠ z in f, z ∈ ordinary)
    (hp : ∀ y, ∀ᶠ z in f, z = y → z = x)
    (hr : ∀ i, x ≠ tip i → ∀ᶠ z in f, row z = i → z = x) : f ≤ 𝓝 x := by
  apply le_nhds_iff.mpr
  intro U hx ho
  have ht : ∀ᶠ z in f, ∀ i, z = tip i → z ∈ U := by
    cases x with
    | pt i n =>
      filter_upwards [h ⟨i, n, rfl⟩] with z hz
      obtain ⟨j, m, rfl⟩ := hz
      intro _ e
      cases e
    | tip i =>
      filter_upwards [except _ (ho.2.1 ⟨i, hx⟩) _ (fun j ↦ hp (tip j))] with z hz
      intro j e
      by_cases he : tip j ∈ U
      · exact e.symm ▸ he
      exact (hz _ he e).symm ▸ hx
  have hr' (i) : ∀ᶠ z in f, ∀ n, z = pt i n → z ∈ U := by
    by_cases he : x = tip i
    · filter_upwards [except _ (ho.2.2 i (he ▸ hx)) _ (fun n ↦ hp (pt i n))] with z hz
      intro n e
      by_cases ha : pt i n ∈ U
      · exact e.symm ▸ ha
      exact (hz _ ha e).symm ▸ hx
    filter_upwards [hr i he] with z hz
    intro _ e
    exact (hz (congrArg row e)).symm ▸ hx
  filter_upwards [ht, except _ (ho.1 ⟨x, hx⟩) _ hr'] with z hz he
  cases z with
  | tip i => exact hz _ rfl
  | pt i n =>
    by_cases hi : ∀ m, pt i m ∈ U
    · exact hi n
    exact he i hi n rfl

open scoped Classical in
/-- After a reply, exclude the reply or its entire row while retaining the target. -/
def guard (x y : X) : Set X :=
  if x = tip (row y) then {z | z = x ∨ z ≠ y} else cut (row y) x

theorem guard_ok (x y : X) : IsOpen (guard x y) ∧ x ∈ guard x y := by
  unfold guard
  split
  · refine ⟨?_, Or.inl rfl⟩
    by_cases h : x = y
    · rw [h, show {z | z = y ∨ z ≠ y} = univ from eq_univ_of_forall fun _ ↦ em _]
      exact isOpen_univ
    rw [show {z | z = x ∨ z ≠ y} = {y}ᶜ by
      ext z
      exact ⟨fun he ↦ he.elim (fun he ↦ he.symm ▸ h) id, Or.inr⟩]
    exact isClosed_singleton.isOpen_compl
  next h => exact ⟨open_cut _ _ h, Or.inl rfl⟩

instance : WSpace X := by
  classical
  apply wSpace_iff.mpr
  intro x
  let S := if x ∈ ordinary then ordinary else univ
  have hs : IsOpen S ∧ x ∈ S := by
    unfold S
    split
    next h => exact ⟨open_ordinary, h⟩
    exact ⟨isOpen_univ, trivial⟩
  apply local_game hs.1 hs.2 (fun y _ ↦ guard x y) (fun y _ ↦ guard_ok x y)
  intro z hz hg
  apply converges x (map z atTop)
  · intro h
    exact eventually_map.mpr (Eventually.of_forall fun n ↦ by simpa [S, h] using hz n)
  · intro y
    apply eventually_map.mpr
    by_cases h : ∃ n, z n = y
    · obtain ⟨n, rfl⟩ := h
      filter_upwards [hg n 0] with m he
      intro eq
      unfold guard at he
      split at he
      · exact Or.resolve_right he (not_not.mpr eq)
      exact Or.resolve_right he (not_not.mpr (congrArg row eq))
    exact Eventually.of_forall fun n e ↦ (h ⟨n, e⟩).elim
  intro i hi
  apply eventually_map.mpr
  by_cases h : ∃ n, row (z n) = i
  · obtain ⟨n, rfl⟩ := h
    filter_upwards [hg n 0] with m he
    rw [guard, ite_eq_right hi] at he
    exact fun e ↦ Or.resolve_right he (not_not.mpr e)
  exact Eventually.of_forall fun n e ↦ (h ⟨n, e⟩).elim

end TopologyByExample.ScottGame.RowsT1
