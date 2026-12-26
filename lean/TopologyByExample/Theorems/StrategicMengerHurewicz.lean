/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HurewiczSelection
import all TopologyByExample.Theorems.CoverGames

/-!
# Strategic Menger selection gives eventual coverage

Include all responses the strategy could give to the current cover after
a subsequence of earlier covers. If a target is missed infinitely often,
playing only the corresponding subsequence defeats the strategy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- A winning finite-selection strategy yields finite selections covering
each target in every sufficiently late round. -/
theorem CoverGames.Wins.eventual_fin {k : Kind} (h : Wins k .fin .history X)
    {U : ℕ → Set (Set X)} (hu : ∀ n, Legal k (U n)) :
    ∃ V : ℕ → Set (Set X), (∀ n, V n ⊆ U n ∧ (V n).Finite) ∧
      ∀ S, k.target S → ∀ᶠ n in atTop, ∃ A ∈ V n, S ⊆ A := by
  classical
  obtain ⟨F, hF, hw⟩ := h.out
  let I (n : ℕ) := Fin (n + 1) × (Fin (n + 1) → Fin (n + 1))
  let play (n : ℕ) (p : I n) (j : ℕ) :=
    U (if hj : j < p.1.val then (p.2 ⟨j, hj.trans p.1.isLt⟩).val else n)
  let R (n : ℕ) (p : I n) := F (play n p) p.1.val
  have hr (n) (p : I n) : R n p ⊆ U n ∧ (R n p).Finite := by
    have hp (j) : Legal k (play n p j) := hu _
    have he := (hw _ hp).1 p.1.val
    exact ⟨by simpa only [play, lt_self_iff_false, dite_false] using he.1, he.2⟩
  refine ⟨fun n ↦ ⋃ p, R n p, fun n ↦ ⟨iUnion_subset fun p ↦ (hr n p).1,
    finite_iUnion fun p ↦ (hr n p).2⟩, fun S hs ↦ ?_⟩
  by_contra hn
  obtain ⟨a, ha, hm⟩ := extraction_of_frequently_atTop (not_eventually.mp hn)
  obtain ⟨A, hA, ht⟩ := (hw (U ∘ a) fun _ ↦ hu _).2 S hs
  obtain ⟨i, hi⟩ := mem_iUnion.mp hA
  let p : I (a i) := (⟨i, Nat.lt_succ_of_le (ha.id_le i)⟩,
    fun j ↦ ⟨min (a j.val) (a i), Nat.lt_succ_of_le (min_le_right _ _)⟩)
  have he : F (U ∘ a) i = R (a i) p := by
    refine hF _ _ _ fun j hj ↦ ?_
    change j ≤ i at hj
    change U (a j) = play (a i) p j
    by_cases hji : j < i
    · simp only [play, p, dite_eq_left hji, min_eq_left (ha.monotone hj)]
    have heq := le_antisymm hj (not_lt.mp hji)
    subst j
    simp [play, p]
  exact hm i ⟨A, mem_iUnion.mpr ⟨p, he ▸ hi⟩, ht⟩

/-- Every strategically Menger space is Hurewicz, without any separation hypothesis. -/
theorem SelectionPrinciples.Hurewicz.of_strategicallyMenger (h : Wins .point .fin .history X) :
    SelectionPrinciples.Hurewicz X := by
  classical
  apply SelectionPrinciples.Hurewicz.of_select
  intro U hu
  have hl (n) : Legal .point (U n) := by
    refine ⟨(hu n).nonempty, (hu n).isOpen, by simp, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨A, ha, hx⟩ := (hu n).covers x
    exact ⟨A, ha, singleton_subset_iff.mpr hx⟩
  obtain ⟨V, hv, he⟩ := h.eventual_fin hl
  let F (n) := (hv n).2.toFinset.attach.image fun A ↦
    (⟨A.val, (hv n).1 ((hv n).2.mem_toFinset.mp A.property)⟩ : U n)
  refine ⟨F, fun x ↦ ?_⟩
  filter_upwards [he {x} ⟨x, rfl⟩] with n ⟨A, ha, hx⟩
  exact ⟨⟨A, (hv n).1 ha⟩, Finset.mem_image.mpr
    ⟨⟨A, (hv n).2.mem_toFinset.mpr ha⟩, Finset.mem_attach _ _, rfl⟩, hx rfl⟩

end TopologyByExample
