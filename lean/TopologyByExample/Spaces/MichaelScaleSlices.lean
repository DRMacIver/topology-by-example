/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScalePreservation
import all TopologyByExample.Theorems.FreeSelectionWords
import all TopologyByExample.Theorems.CoverGames

/-!
# One-choice selections along countably many slices

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.MichaelScale

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countably many slices of a product can be covered by one choice per inning
when the second factor is Rothberger. -/
theorem choose_slices [Nonempty X] (h : Wins .point .one .sequence Y)
    {D : Set X} (hd : D.Countable) (U : ℕ → Set (Set (X × Y))) (hu : ∀ n, Legal .point (U n)) :
    ∃ g : ℕ → Set (X × Y), (∀ n, g n ∈ U n) ∧ ∀ x ∈ D, ∀ y, ∃ n, (x, y) ∈ g n := by
  obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp hd
  choose V hv hc using fun i ↦ select_range
    (f := fun y ↦ (e i, y)) (continuous_const.prodMk continuous_id) h
    (fun n ↦ U (Nat.pair i n)) (fun _ ↦ hu _)
  choose g hg using fun i n ↦ (hv i n).2
  refine ⟨fun n ↦ g n.unpair.1 n.unpair.2, fun n ↦ ?_, fun x hx y ↦ ?_⟩
  · have hm : ∀ i n, g i n ∈ U (Nat.pair i n) :=
      fun i n ↦ (hv i n).1 (by rw [hg]; exact mem_singleton _)
    simpa only [Nat.pair_unpair] using hm n.unpair.1 n.unpair.2
  obtain ⟨i, rfl⟩ := he hx
  obtain ⟨n, W, hw, hy⟩ := hc i y
  rw [hg, mem_singleton_iff] at hw
  exact ⟨Nat.pair i n, by simpa only [Nat.unpair_pair, hw] using hy⟩

open CardinalCharacteristics SelectionPrinciples

/-- A Michael scale at 𝔟 = ℵ₁ preserves Rothberger selection when the second
factor is also Hurewicz. -/
theorem Scale.preserves_one (s : Scale) (hb : boundingNumber = ℵ₁)
    (h : Hurewicz Y) (hr : Wins .point .one .sequence Y) :
    Wins .point .one .sequence (s.Space × Y) := by
  have := s.nonempty
  refine of_choices (fun U hu ↦ ?_)
  obtain ⟨g, hg, hc⟩ := choose_slices hr s.countable_core (fun n ↦ U (2 * n)) (fun _ ↦ hu _)
  obtain ⟨a, ha⟩ := s.tail_of_open h (W := ⋃ n, g n)
    (isOpen_iUnion fun n ↦ (hu _).2.1 _ (hg n)) (fun p hp y ↦ mem_iUnion.mpr (hc p hp y))
  obtain ⟨f, hf, hm⟩ := choose_slices hr (s.countable_initial hb a)
    (fun n ↦ U (2 * n + 1)) fun _ ↦ hu _
  refine ⟨fun n ↦ if n % 2 = 0 then g (n / 2) else f (n / 2), fun n ↦ ?_, ?_⟩
  · dsimp only
    split_ifs
    · convert hg (n / 2) using 2; omega
    · convert hf (n / 2) using 2; omega
  rintro ⟨p, y⟩
  rcases s.split a p with hp | ⟨b, hba, rfl⟩
  · obtain ⟨n, hn⟩ := hm p hp y
    exact ⟨2 * n + 1, by simpa [show (2 * n + 1) / 2 = n by omega] using hn⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (ha b hba y)
  exact ⟨2 * n, by simpa using hn⟩

end TopologyByExample.MichaelScale
