/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.Offers
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Arbitrary rules for the set of answered innings

Against a prescribed sequence of offers, require a convergent choice
on a set of innings satisfying P. This is precisely the requirement
that the hit ideal of each disjoint array contain a member satisfying P.
Taking every inning gives α₂ and taking infinitely many gives α₄.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Choice

variable {X : Type*} [TopologicalSpace X] {x : X} {P : Set ℕ → Prop}

/-- Each prescribed offer sequence has a convergent reply on a set of
innings satisfying P. Outside it one may fill in x. -/
def Static (x : X) (P : Set ℕ → Prop) : Prop :=
  ∀ a : ℕ → Offer x, ∃ I, P I ∧ ∃ u : ℕ → X, Tendsto u atTop (𝓝 x) ∧ ∀ n ∈ I, u n ∈ (a n).val

private theorem tendsto_hits {s : ℕ → Set X} {A : Set X} {u : ℕ → X}
    (hd : Pairwise (Disjoint on s)) (ha : Converges x A)
    (hu : ∀ n, u n ⤳ x ∨ u n ∈ s n ∩ A) : Tendsto u atTop (𝓝 x) := by
  refine tendsto_def.mpr fun U hU ↦ ?_
  rw [← Nat.cofinite_eq_atTop]
  apply mem_cofinite.mpr
  have hs (i) (hi : i ∈ (u ⁻¹' U)ᶜ) : u i ∈ s i ∩ A :=
    (hu i).resolve_left fun h ↦ hi (h.pure_le_nhds hU)
  apply Set.Finite.of_finite_image (f := u)
  · refine (ha U hU).subset ?_
    rintro _ ⟨i, hi, rfl⟩
    exact ⟨(hs i hi).2, hi⟩
  intro i hi j hj he
  exact by_contra fun hn ↦ disjoint_left.mp (hd hn) (hs i hi).1
    (he.symm ▸ (hs j hj).1)

/-- A single test on disjoint arrays works for every timing rule
allowing the full play. -/
theorem static_iff (hp : P univ) :
    Static x P ↔ ∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) →
      ∃ I ∈ rowIdeal .hit x s, P I := by
  constructor
  · intro h s hs _
    obtain ⟨I, hi, u, ht, hu⟩ := h fun i ↦
      ⟨s i, offer_of_converges (hs i).2.2 (hs i).2.1⟩
    exact ⟨I, ⟨range u, converges_range_of_tendsto ht, fun i hm ↦
      ⟨_, hu i hm, mem_range_self i⟩⟩, hi⟩
  intro h a
  let K (n : ℕ) := ∃ z ∈ (a n).val, z ⤳ x
  by_cases hk : ∀ n, K n
  · choose u hu ht using hk
    exact ⟨univ, hp, u, tendsto_def.mpr fun _ hU ↦
      Eventually.of_forall fun n ↦ (ht n).pure_le_nhds hU, fun n _ ↦ hu n⟩
  obtain ⟨k, hk⟩ := not_forall.mp hk
  have hr (n) : ∃ S : Set X, (¬ K n → S ⊆ (a n).val) ∧ S.Countable ∧
      S.Infinite ∧ Converges x S := by
    by_cases hn : K n
    · obtain ⟨S, -, ht⟩ := (a k).row hk
      exact ⟨S, fun he ↦ (he hn).elim, ht⟩
    obtain ⟨S, hs, ht⟩ := (a n).row hn
    exact ⟨S, fun _ ↦ hs, ht⟩
  choose s hsub hs using hr
  obtain ⟨t, ht, hd, he⟩ := Rows.split hs
  obtain ⟨I, ⟨A, ha, hit⟩, hi⟩ := h _ ht hd
  have hex (i) : ∃ z : X, (i ∈ I → z ∈ (a i).val) ∧ (z ⤳ x ∨ z ∈ t i ∩ A) := by
    by_cases hm : i ∈ I
    · by_cases hK : K i
      · obtain ⟨z, hz, hp⟩ := hK
        exact ⟨z, fun _ ↦ hz, .inl hp⟩
      obtain ⟨z, hz⟩ := hit i hm
      exact ⟨z, fun _ ↦ hsub i hK (he i hz.1), .inr hz⟩
    exact ⟨x, fun h ↦ (hm h).elim, .inl specializes_rfl⟩
  choose u hu hw using hex
  exact ⟨I, hi, u, tendsto_hits hd ha hw, hu⟩

/-- Without passes the fixed-offer principle is α₂. -/
theorem static_all : Static x (· = univ) ↔ Selects .two x := by
  simp only [static_iff (P := (· = univ)) rfl, two_iff_hit_full, rowIdeal.full_iff,
    exists_eq_right]

/-- An ordinary convergent choice in each of countably many offers. -/
theorem every_iff :
    (∀ a : ℕ → Offer x, ∃ u : ℕ → X, Tendsto u atTop (𝓝 x) ∧ ∀ i, u i ∈ (a i).val) ↔
      Selects .two x := by
  rw [← static_all]
  simp only [Static, exists_eq_left, mem_univ, forall_const]

/-- With any infinite set of replies allowed, the fixed-offer principle
is α₄. -/
theorem static_infinite : Static x Set.Infinite ↔ Selects .four x := by
  rw [static_iff (P := Set.Infinite) infinite_univ, selects_iff_disjoint]
  refine forall_congr' fun s ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦ ?_
  constructor
  · rintro ⟨I, ⟨A, ha, ht⟩, hi⟩
    exact ⟨A, ha, hi.mono fun i hm ↦ ht i hm⟩
  rintro ⟨A, ha, hi⟩
  exact ⟨_, ⟨A, ha, fun _ h ↦ h⟩, hi⟩

end TopologyByExample.Alpha.Choice
