/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SingleFusion
public import TopologyByExample.Spaces.ColouredGuess
public import TopologyByExample.Spaces.ColouredStage

/-!
# Recursion preserving single selections

Each ladder guess supplies an almost disjoint set when possible, and
each cover guess records a good admissible selection when possible.
Later ladder stages preserve all earlier recorded selections by thinning.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Coloured.Single

/-- At each stage we add one support and record a sequence of omissions. -/
structure Row where
  /-- The support. -/
  a : Set I
  /-- Its colour. -/
  t : ℕ
  /-- One omission per inning. -/
  sel : ℕ → Set I

private theorem add_empty {S : ℕ → Set I} {H : Set (Set I)} (h : Good S H) :
    Good S (insert ∅ H) := by
  classical
  intro F hf N
  obtain ⟨m, hm, hw⟩ := h (F.erase ∅) (by
    intro x hx
    obtain ⟨he, hmem⟩ := Finset.mem_erase.mp hx
    exact (hf hmem).resolve_left he) N
  refine ⟨m, hm, hw.mono_left ?_⟩
  rintro x ⟨t, ht, hx⟩
  exact ⟨t, Finset.mem_erase.mpr ⟨ne_empty_iff_nonempty.mpr ⟨x, hx⟩, ht⟩, hx⟩

/-- A selection meeting all the requirements at the current stage. -/
def Fits (V : ℕ → Set (Set I)) (H : Set (Set I)) (S : ℕ → Set I) : Prop :=
  (∀ m, S m ∈ V m) ∧ Admissible S H ∧ Good S H

/-- The properties required of each stage of the recursion. -/
structure Step (a : I) (A : Iio a → Set I) (P : Iio a → ℕ → Set I)
    (g : Guess) (r : Row) : Prop where
  /-- Each support is formed from earlier ordinals. -/
  below : r.a ⊆ Iio a
  /-- The new support is almost disjoint from all earlier ones. -/
  almost : ∀ i, (r.a ∩ A i).Finite
  /-- Admissible earlier selections remain good. -/
  keep : ∀ S ∈ range P, Admissible S (range A) → Good S (range A) →
    Good S (insert r.a (range A))
  /-- An infinite support of the requested colour when the given set admits one. -/
  hit : ∀ n B, g = Guess.ladder n B → B ⊆ Iio a →
    (∀ F, (B \ parts A F).Infinite) → r.t = n ∧ r.a ⊆ B ∧ r.a.Infinite
  /-- Record a good admissible selection whenever there is one. -/
  pick : ∀ V, g = Guess.covers V → (∃ S, Fits V (range A) S) →
    Fits V (insert r.a (range A)) r.sel

/-- A row extending the previous supports and preserving their selections. -/
theorem extension (a : I) (A : Iio a → Set I) (P : Iio a → ℕ → Set I) (g : Guess) :
    ∃ r, Step a A P g r := by
  classical
  let z : ℕ → Set I := fun _ ↦ ∅
  cases g with
  | covers V =>
    by_cases hv : ∃ S, Fits V (range A) S
    · obtain ⟨S, hs, ha, hg⟩ := hv
      refine ⟨⟨∅, 0, S⟩, empty_subset _, by simp, fun _ _ _ h ↦ add_empty h,
        by simp, ?_⟩
      rintro U he _
      cases he
      exact ⟨hs, ha.mono (subset_insert _ _), add_empty hg⟩
    refine ⟨⟨∅, 0, z⟩, empty_subset _, by simp, fun _ _ _ h ↦ add_empty h, by simp, ?_⟩
    rintro U he hU
    cases he
    exact (hv hU).elim
  | ladder n B =>
    by_cases hb : B ⊆ Iio a ∧ ∀ F, (B \ parts A F).Infinite
    · obtain ⟨C, hc, hi, hd⟩ := diagonal hb.2
      let T := {S ∈ range P | Admissible S (range A) ∧ Good S (range A)}
      obtain ⟨D, hdc, hdi, hk⟩ := thin (P := T) ((countable_range P).mono
        (fun _ h ↦ h.1)) (countable_range A) (fun _ h ↦ h.2) hi
        (by rintro _ ⟨i, rfl⟩; exact hd i)
      refine ⟨⟨D, n, z⟩, hdc.trans (hc.trans hb.1),
        fun i ↦ (hd i).subset (inter_subset_inter hdc Subset.rfl),
        fun S hS ha hg ↦ hk S ⟨hS, ha, hg⟩, ?_, by simp⟩
      rintro m E he _ _
      cases he
      exact ⟨rfl, hdc.trans hc, hdi⟩
    refine ⟨⟨∅, n, z⟩, empty_subset _, by simp, fun _ _ _ h ↦ add_empty h, ?_, by simp⟩
    rintro m E he hE hi
    cases he
    exact (hb ⟨hE, hi⟩).elim

/-- The chosen supports and selections at all countable ordinals. -/
def rows (o : Oracle) : I → Row :=
  wellFounded_lt.fix fun a f ↦ (extension a (fun i ↦ (f i i.property).a)
    (fun i ↦ (f i i.property).sel) (o.g a)).choose

/-- All requirements hold at each stage. -/
theorem valid (o : Oracle) (a : I) : Step a (fun i ↦ (rows o i).a)
    (fun i ↦ (rows o i).sel) (o.g a) (rows o a) := by
  have he : rows o a = (extension a (fun i ↦ (rows o i).a)
      (fun i ↦ (rows o i).sel) (o.g a)).choose := WellFounded.fix_eq _ _ _
  rw [he]
  exact (extension _ _ _ _).choose_spec

end TopologyByExample.Coloured.Single
