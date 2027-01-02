/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Threshold
public import Mathlib.Data.Nat.Pairing

/-!
# Using the given point strategy without changing it

Suppose the starting piece is generated from below by countably many
of its points. Cycle through them, replying with the scheduled point
when it is still present. Every point of the compact intersection
keeps at least one generator present forever. This gives the desired
comparison using the original winning strategy itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.ScottGame.Batches

open FirstCountableScott

variable {X : Type*} [TopologicalSpace X] {x : X} {K : Set X}

/-- The reply uses the time and the current set. The initial set is fixed
before the play. It works for every winning strategy at the target. -/
theorem scheduled_replies (hk : K.Nonempty) (hg : Generated K) :
    ∃ r : ℕ → Set X → X,
      (∀ n D, D.Nonempty → r n D ∈ D) ∧
      ∀ (A : ℕ → Set X), (∀ n, Restricts (A n) K) →
        ∀ (x : X), Tendsto (fun n ↦ r n (A n)) atTop (𝓝 x) →
          ∀ z, (∀ n, z ∈ A n) → SpecLE x z := by
  classical
  obtain ⟨a, ha⟩ := hk
  obtain ⟨D, hd, hc, hs⟩ := hg
  obtain ⟨e, he⟩ := (hc.insert a).exists_eq_range (insert_nonempty _ _)
  let r (n : ℕ) (B : Set X) :=
    if e n.unpair.1 ∈ B then e n.unpair.1 else if h : B.Nonempty then h.some else a
  have hr (n B) (hb : Set.Nonempty B) : r n B ∈ B := by
    by_cases h : e n.unpair.1 ∈ B
    · simpa only [r, ite_eq_left h] using h
    simpa only [r, ite_eq_right h, dite_eq_left hb] using hb.some_mem
  refine ⟨r, hr, ?_⟩
  intro A hA x hx z hz
  obtain ⟨d, hdm, hdz⟩ := mem_saturation_iff.mp (hs ((hA 0).subset (hz 0)))
  obtain ⟨i, rfl⟩ := (he ▸ mem_insert_of_mem a hdm : d ∈ range e)
  have hm (n : ℕ) : e i ∈ A n := by
    obtain ⟨C, hC, h⟩ := hA n
    have hzc : z ∈ C := (show z ∈ K ∩ C from h ▸ hz n).2
    exact h ▸ ⟨hd hdm, closure_minimal (singleton_subset_iff.mpr hzc) hC hdz⟩
  refine SpecLE.trans ?_ hdz
  refine specLE_iff_forall_isOpen.mpr fun U ho hu ↦ ?_
  obtain ⟨n, hn⟩ := eventually_atTop.mp (hx.eventually (ho.mem_nhds hu))
  have h := hn _ (Nat.right_le_pair i n)
  change r (Nat.pair i n) (A (Nat.pair i n)) ∈ U at h
  simpa only [r, Nat.unpair_pair, ite_eq_left (hm (Nat.pair i n))] using h

/-- An actual point-game substitution for relative restrictions.
The order conclusion holds for *every* point of the intersection. -/
theorem play_restrictions (hk : K.Nonempty) (hg : Generated K)
    {u : Moves X} (hw : ∀ z : ℕ → X, (∀ n, z n ∈ u n (fun i ↦ z i)) →
      Tendsto z atTop (𝓝 x)) :
    ∃ r : ℕ → Set X → X,
      (∀ n D, D.Nonempty → r n D ∈ D) ∧
      ∀ A : ℕ → Set X, (∀ n, Restricts (A n) K ∧ (A n).Nonempty) →
        (∀ n, A n ⊆ u n (fun i ↦ r i (A i))) →
        ∀ z, (∀ n, z ∈ A n) → SpecLE x z := by
  obtain ⟨r, hr, he⟩ := scheduled_replies hk hg
  exact ⟨r, hr, fun A hA hm ↦ he A (fun n ↦ (hA n).1) x
    (hw _ fun n ↦ hm n (hr n _ (hA n).2))⟩

end TopologyByExample.ScottGame.Batches
