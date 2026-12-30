/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Cells

/-!
# Routes along a half block

Each of the short routes stays on the first circle up to its endpoint. The
endpoint may be a centre or a junction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Circles

variable {X D : Type} [Countable D]

/-- Travel in a single half block, assigning the final parameter separately. -/
def stub (e : D × Bool) (k : ℝ ≃ₜ ℝ) (z : Carrier X D) (hz : ∀ t, ray e t ≠ z) :
    Route (Carrier X D) where
  run t := if t < 1 then ray e (k t) else z
  inj := by
    intro s hs t ht he
    dsimp only at he
    rcases hs.2.eq_or_lt with rfl | h <;> rcases ht.2.eq_or_lt with rfl | h'
    · rfl
    · rw [ite_eq_right (lt_irrefl _), ite_eq_left h'] at he
      exact (hz _ he.symm).elim
    · rw [ite_eq_left h, ite_eq_right (lt_irrefl _)] at he
      exact (hz _ he).elim
    rw [ite_eq_left h, ite_eq_left h'] at he
    exact k.injective ((block_embedding _).injective (north_injective he))

variable {e : D × Bool} {k : ℝ ≃ₜ ℝ} {z : Carrier X D} {hz : ∀ t, ray e t ≠ z}

theorem stub_run {t : ℝ} (ht : t < 1) : (stub e k z hz).run t = ray e (k t) :=
  ite_eq_left ht

@[simp] theorem stub_first : (stub e k z hz).first = ray e (k 0) := stub_run zero_lt_one

@[simp] theorem stub_last : (stub e k z hz).last = z := ite_eq_right (lt_irrefl _)

theorem stub_track {y : Carrier X D} :
    y ∈ (stub e k z hz).track ↔ y = z ∨ ∃ t ∈ Ico (0 : ℝ) 1, y = ray e (k t) := by
  constructor
  · rintro ⟨t, ht, rfl⟩
    rcases ht.2.eq_or_lt with rfl | h
    · exact Or.inl stub_last
    exact Or.inr ⟨_, ⟨ht.1, h⟩, stub_run h⟩
  rintro (rfl | ⟨t, ht, rfl⟩)
  · exact ⟨1, right_mem_Icc.mpr zero_le_one, stub_last⟩
  exact ⟨t, Ico_subset_Icc_self ht, stub_run ht.2⟩

theorem stub_from : (stub e k z hz).fromFirst = map (ray e) (map k (𝓝[≥] 0)) := by
  rw [map_map]
  exact map_congr (mem_of_superset (mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds zero_lt_one))
    (fun _ ht ↦ stub_run ht))

theorem stub_follows (G : X → Filter (Carrier X D)) :
    (stub e k z hz).Follows (atlas G) := by
  intro t ht
  have h : (stub e k z hz).run =ᶠ[𝓝 t] ray e ∘ k :=
    mem_of_superset (Iio_mem_nhds ht.2) (fun _ hu ↦ stub_run hu)
  rw [map_congr h, ← map_map, k.map_nhds_eq, stub_run ht.2, ray_chart G]

end Circles

end TopologyByExample.HalfLineBridges
