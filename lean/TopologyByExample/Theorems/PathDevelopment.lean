/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathDevelopmentCore
import Mathlib.Tactic.Group

/-!
# Development from local increments

Along a given path suppose that two charts give the same increment on
each interval where both are defined. A subdivision then gives an
unambiguous product of increments from the start to any point of the path.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.FreeCharts

variable {X G ι : Type*} [Group G] {U : ι → Set X} {k : ι → X → G} {p : I → X}

/-- On subintervals carried into two charts, the two prescriptions must agree. -/
@[expose] def Agree (U : ι → Set X) (k : ι → X → G) (p : I → X) : Prop :=
  ∀ (i j : ι) (a b : I), a ≤ b → (∀ t ∈ Icc a b, p t ∈ U i) →
    (∀ t ∈ Icc a b, p t ∈ U j) →
    (k i (p b))⁻¹ * k i (p a) = (k j (p b))⁻¹ * k j (p a)

private def Until (U : ι → Set X) (k : ι → X → G) (p : I → X) (c : I) (D : I → G) : Prop :=
  ∀ (i : ι) (a b : I), a ≤ b → b ≤ c → (∀ t ∈ Icc a b, p t ∈ U i) →
    D b = (k i (p b))⁻¹ * k i (p a) * D a

private theorem extend (h : Agree U k p) {D : I → G} {c d : I}
    (hc : Until U k p c D) (hz : D 0 = 1) (i : ι) (hi : ∀ t ∈ Icc c d, p t ∈ U i) :
    ∃ E : I → G, E 0 = 1 ∧ Until U k p d E := by
  let E (t : I) := if t ≤ c then D t else (k i (p t))⁻¹ * k i (p c) * D c
  have left (t) (ht : t ≤ c) : E t = D t := ite_eq_left ht
  have right (t) (ht : c ≤ t) : E t = (k i (p t))⁻¹ * k i (p c) * D c := by
    rcases ht.eq_or_lt with rfl | h'
    · simp [E]
    exact ite_eq_right h'.not_ge
  refine ⟨E, (left 0 bot_le).trans hz, ?_⟩
  intro j a b hab hbd hj
  rcases le_total b c with hbc | hcb
  · rw [left b hbc, left a (hab.trans hbc)]
    exact hc j a b hab hbc hj
  rw [right b hcb]
  rcases le_total c a with hca | hac
  · rw [right a hca, h j i a b hab hj (fun t ht ↦ hi t ⟨hca.trans ht.1, ht.2.trans hbd⟩)]
    group
  have h₁ := hc j a c hac le_rfl (fun t ht ↦ hj t ⟨ht.1, ht.2.trans hcb⟩)
  have h₂ := h i j c b hcb (fun t ht ↦ hi t ⟨ht.1, ht.2.trans hbd⟩)
    (fun t ht ↦ hj t ⟨hac.trans ht.1, ht.2⟩)
  rw [left a hac, h₂, h₁]
  group

variable [TopologicalSpace X] (ho : ∀ i, IsOpen (U i)) (hp : Continuous p)
  (hu : ∀ t, ∃ i, p t ∈ U i)

include ho hp hu

private theorem partition :
    ∃ t : ℕ → I, t 0 = 0 ∧ Monotone t ∧ (∃ n, t n = 1) ∧
      ∀ n, ∃ i, ∀ u ∈ Icc (t n) (t (n + 1)), p u ∈ U i := by
  obtain ⟨t, hz, hm, ⟨n, hn⟩, h⟩ :=
    exists_monotone_Icc_subset_open_cover_unitInterval (c := fun i ↦ p ⁻¹' U i)
      (fun i ↦ (ho i).preimage hp) (fun s _ ↦ mem_iUnion.mpr (hu s))
  refine ⟨t, hz, hm, ⟨n, hn n le_rfl⟩, fun j ↦ ?_⟩
  obtain ⟨i, hi⟩ := h j
  exact ⟨i, fun _ h ↦ hi h⟩

/-- Extend an initial development along the finitely many intervals of
a partition subordinate to the charts. -/
theorem exists_development (h : Agree U k p) : ∃ D : I → G, D 0 = 1 ∧ Develops U k p D := by
  obtain ⟨t, ht, -, ⟨n, hn⟩, hi⟩ := partition ho hp hu
  have aux (j : ℕ) : ∃ D : I → G, D 0 = 1 ∧ Until U k p (t j) D := by
    induction j with
    | zero =>
      refine ⟨fun _ ↦ 1, rfl, fun i a b hab hb _ ↦ ?_⟩
      rw [ht] at hb
      have h₀ : b = 0 := le_antisymm hb bot_le
      have h₁ : a = 0 := le_antisymm (hab.trans hb) bot_le
      simp [h₀, h₁]
    | succ j ih =>
      obtain ⟨D, hD, hD'⟩ := ih
      obtain ⟨i, hU⟩ := hi j
      exact extend h hD' hD i hU
  obtain ⟨D, hD, hD'⟩ := aux n
  rw [hn] at hD'
  exact ⟨D, hD, fun i a b hab ↦ hD' i a b hab le_top⟩

/-- The endpoint only depends on the initial value and the prescribed increments. -/
theorem endpoint {D E : I → G} (hd : Develops U k p D) (he : Develops U k p E)
    (h : D 0 = E 0) : D 1 = E 1 := by
  obtain ⟨t, ht, hm, ⟨n, hn⟩, hi⟩ := partition ho hp hu
  have aux (j : ℕ) : D (t j) = E (t j) := by
    induction j with
    | zero => rwa [ht]
    | succ j ih =>
      obtain ⟨i, hU⟩ := hi j
      have hj := hm (Nat.le_succ j)
      rw [hd i _ _ hj hU, he i _ _ hj hU, ih]
  exact hn ▸ aux n

end TopologyByExample.FreeCharts
