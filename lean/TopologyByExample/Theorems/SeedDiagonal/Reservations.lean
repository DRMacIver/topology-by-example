/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeedDiagonal.Recursion

/-!
# Preserving exclusions through all later stages

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SeedDiagonal

open Cardinal BernsteinRecursion BooleanLipham

variable {G : Type} [AddCommGroup G]

variable {d : ℕ → G} {p : Index → Entry G} {a : Index}
  {A : Index → Set G} {R : Index → AddSubgroup G → Set G} {t : Index → Job}

/-- The earliest stage generating a new point writes it in a fresh coset. -/
theorem fresh_coset (hG : ∀ x : G, x + x = 0)
    {x : G} (hx : x ∈ total d p) (hn : x ∉ prior d p a) :
    ∃ j ≥ a, (p j).1 ≠ 0 ∧ ∃ b ∈ prior d p j, x = (p j).1 + b := by
  have h0 : x ∉ AddSubgroup.closure (range d) :=
    fun h ↦ hn (AddSubgroup.closure_mono subset_union_left h)
  obtain ⟨k, _, hk⟩ := (rows_bound hx).resolve_left h0
  obtain ⟨j, hj, hmin⟩ := wellFounded_lt.has_min {i | x ∈ spanAt d p (Iic i)} ⟨k, hk⟩
  have hja : a ≤ j := le_of_not_gt fun h ↦ hn (rows_mono (Iic_subset_Iio.mpr h) hj)
  have he : x ∉ prior d p j := by
    intro h
    obtain ⟨i, hi, hi'⟩ := (rows_bound h).resolve_left h0
    exact hmin i hi' hi
  change x ∈ spanAt d p (Iic j) at hj
  unfold spanAt rows at hj
  rw [← insert_Iio, image_insert_eq, union_insert] at hj
  obtain ⟨b, hb, hf⟩ := (one_more (hG _) hj).resolve_left he
  refine ⟨j, hja, ?_, b, hb, hf⟩
  intro hz
  exact he (hf.symm ▸ (show (p j).1 + b ∈ prior d p j by rwa [hz, zero_add]))

variable [TopologicalSpace G]

theorem Run.reserved (h : Run d A R t p) (hG : ∀ x : G, x + x = 0)
    {y : G} (hy : (p a).2 = some y) : y ∉ total d p := by
  intro hm
  obtain ⟨hn, hn'⟩ := (h a).avoid y hy
  obtain ⟨j, haj, hj, b, hb, he⟩ := fresh_coset hG hm hn
  rcases haj.eq_or_lt with rfl | hl
  · apply hn'
    rwa [he, add_right_comm, hG, zero_add]
  · have ha := (h j).move.resolve_left hj
    exact (ha.2 b hb).1 ⟨a, hl, by rw [← he]; exact hy⟩

/-- Monotone admissibility holds for all future points of the final group. -/
theorem Run.allowed (h : Run d A R t p) (hG : ∀ x : G, x + x = 0)
    {x : G} (hx : x ∈ total d p) (hn : x ∉ prior d p a) :
    Allowed A a (prior d p a) (bans p a) x := by
  obtain ⟨j, haj, hj, b, hb, he⟩ := fresh_coset hG hx hn
  have ha := (h j).move.resolve_left hj
  refine ⟨hn, fun c hc ↦ ⟨?_, fun i hi ↦ ?_⟩⟩
  · rintro ⟨k, _, hk⟩
    exact h.reserved hG hk ((total d p).add_mem hx (prior_le d p a hc))
  · rw [he, add_assoc]
    have hc' : c ∈ prior d p j := rows_mono (Iio_subset_Iio haj) hc
    exact (ha.2 _ ((prior d p j).add_mem hb hc')).2 i (hi.trans haj)

end TopologyByExample.SeedDiagonal
