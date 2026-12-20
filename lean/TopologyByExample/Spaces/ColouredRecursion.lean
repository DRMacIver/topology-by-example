/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColouredGuess
public import TopologyByExample.Spaces.ColouredFusion
public import TopologyByExample.Spaces.ColouredStage

/-!
# Recursion preserving the earlier finite selections

A ladder request contributes a new support when its points escape the
finite unions of previous supports. At a covering request we record finite
choices which can avoid those unions. Thinning ensures that every recorded
choice continues to work at all subsequent stages.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.Coloured

open OrdinalCombinatorics

private theorem add_empty {S : ℕ → Options} {H : Set (Set I)} (h : Good S H) :
    Good S (insert ∅ H) := by
  classical
  intro F hf k N
  obtain ⟨m, hm, hw⟩ := h (F.erase ∅) (by
    intro x hx
    obtain ⟨he, hmem⟩ := Finset.mem_erase.mp hx
    exact (hf hmem).resolve_left he) k N
  refine ⟨m, hm, fun B hb ↦ ?_⟩
  obtain ⟨s, hs, hd⟩ := hw B hb
  refine ⟨s, hs, hd.mono_left (union_subset_union_left _ ?_)⟩
  rintro x ⟨t, ht, hx⟩
  exact ⟨t, Finset.mem_erase.mpr ⟨ne_empty_iff_nonempty.mpr ⟨x, hx⟩, ht⟩, hx⟩

/-- A sequence of choices available for a request. -/
def Fits (V : ℕ → Set (Set I)) (H : Set (Set I)) (S : ℕ → Options) : Prop :=
  (∀ m, (↑(S m) : Set (Set I)) ⊆ V m) ∧ Good S H

/-- Requirements for a row extending the earlier rows at a given stage. -/
structure Step (a : I) (A : Iio a → Set I) (P : Iio a → ℕ → Options)
    (g : Guess) (r : Row) : Prop where
  /-- The new support uses earlier ordinals only. -/
  below : r.a ⊆ Iio a
  /-- The new support avoids all earlier supports modulo finite sets. -/
  almost : ∀ i, (r.a ∩ A i).Finite
  /-- Each earlier selection still works after this extension. -/
  keep : ∀ S ∈ range P, Good S (range A) → Good S (insert r.a (range A))
  /-- Fulfil a ladder request whenever its trace escapes all finite unions. -/
  hit : ∀ n B, g = Guess.ladder n B → B ⊆ Iio a →
    (∀ F, (B \ parts A F).Infinite) → r.t = n ∧ r.a ⊆ B ∧ r.a.Infinite
  /-- Record a valid covering choice whenever possible. -/
  pick : ∀ V, g = Guess.covers V → (∃ S, Fits V (range A) S) →
    (∀ m, (↑(r.sel m) : Set (Set I)) ⊆ V m) ∧ Good r.sel (insert r.a (range A))

/-- A choice extending all earlier supports and selections. -/
theorem extension (a : I) (A : Iio a → Set I) (P : Iio a → ℕ → Options) (g : Guess) :
    ∃ r, Step a A P g r := by
  classical
  let z : ℕ → Options := fun _ ↦ ∅
  cases g with
  | covers V =>
    by_cases hv : ∃ S, Fits V (range A) S
    · obtain ⟨S, hs, hg⟩ := hv
      refine ⟨⟨∅, 0, S⟩, empty_subset _, by simp, fun _ _ h ↦ add_empty h,
        by simp, ?_⟩
      rintro U he _
      cases he
      exact ⟨hs, add_empty hg⟩
    refine ⟨⟨∅, 0, z⟩, empty_subset _, by simp, fun _ _ h ↦ add_empty h, by simp, ?_⟩
    rintro U he hU
    cases he
    exact (hv hU).elim
  | ladder n B =>
    by_cases hb : B ⊆ Iio a ∧ ∀ F, (B \ parts A F).Infinite
    · obtain ⟨C, hc, hi, hd⟩ := diagonal hb.2
      let T := {S ∈ range P | Good S (range A)}
      obtain ⟨D, hdc, hdi, hk⟩ := thin (P := T) ((countable_range P).mono
        (fun _ h ↦ h.1)) (countable_range A) (fun _ h ↦ h.2) hi
      refine ⟨⟨D, n, z⟩, hdc.trans (hc.trans hb.1),
        fun i ↦ (hd i).subset (inter_subset_inter hdc Subset.rfl),
        fun S hS hg ↦ hk S ⟨hS, hg⟩, ?_, by simp⟩
      rintro m E he _ _
      cases he
      exact ⟨rfl, hdc.trans hc, hdi⟩
    refine ⟨⟨∅, n, z⟩, empty_subset _, by simp, fun _ _ h ↦ add_empty h, ?_, by simp⟩
    rintro m E he hE hi
    cases he
    exact (hb ⟨hE, hi⟩).elim

/-- The supports and selections built up to the first uncountable ordinal. -/
def rows (o : Oracle) : I → Row :=
  wellFounded_lt.fix fun a f ↦ (extension a (fun i ↦ (f i i.property).a)
    (fun i ↦ (f i i.property).sel) (o.g a)).choose

/-- All requirements hold at every stage. -/
theorem valid (o : Oracle) (a : I) : Step a (fun i ↦ (rows o i).a)
    (fun i ↦ (rows o i).sel) (o.g a) (rows o a) := by
  have he : rows o a = (extension a (fun i ↦ (rows o i).a)
      (fun i ↦ (rows o i).sel) (o.g a)).choose := WellFounded.fix_eq _ _ _
  rw [he]
  exact (extension _ _ _ _).choose_spec

end TopologyByExample.Coloured
