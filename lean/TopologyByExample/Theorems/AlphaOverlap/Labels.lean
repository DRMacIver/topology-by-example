/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Schedules
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Two equivalent ways to use a prescribed family

One can use the original labels if finite rows are permitted and
success is required on every infinite restriction. Alternatively
one can keep the injected labels and require each forbidden finite
intersection merely to be finite.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

open TallIdeal

variable {X : Type*} [TopologicalSpace X] {x : X} {R : Family}

/-- With fixed labels, test all arrays including finite rows and
require a tall cofinite-capture ideal. -/
theorem halfFor_onFamily_iff_tall :
    HalfFor x (OnFamily R) ↔ ∀ s : ℕ → Set X, (∀ i, (s i).Countable) →
      (∀ i, Converges x (s i)) → (∀ F, (commonRows s F).Nonempty → R F) →
        Tall (rowIdeal .cofinite x s) := by
  constructor
  · intro h s hc hl hm
    exact tall_with_finite_rows h (fun _ he _ hb ↦ he.reindex hb)
      ⟨id, injective_id, by simpa using hm⟩ hc hl
  rintro h s hs ⟨b, hb, he⟩
  classical
  let t (n : ℕ) := if n ∈ range b then s (invFun b n) else ∅
  have ht (i : ℕ) : t (b i) = s i := by simp [t, leftInverse_invFun hb i]
  have hrow (n) : (t n).Countable ∧ Converges x (t n) := by
    by_cases hn : n ∈ range b
    · obtain ⟨i, rfl⟩ := hn
      rw [ht]
      exact ⟨(hs i).1, (hs i).2.2⟩
    simp only [t, hn, ↓reduceIte]
    exact ⟨countable_empty, fun U _ ↦ finite_empty.sdiff⟩
  have hm (F) (hf : (commonRows t F).Nonempty) : R F := by
    obtain ⟨z, hz⟩ := hf
    have hb' (n) (hn : n ∈ F) : b (invFun b n) = n := by
      apply invFun_eq
      by_contra h
      have hx := hz n hn
      simp [t, h] at hx
    have hF : (F.image (invFun b)).image b = F := by
      rw [Finset.image_image]
      exact (Finset.image_congr (g := id) fun n hn ↦ hb' n hn).trans Finset.image_id
    rw [← hF]
    refine he _ ⟨z, ?_⟩
    intro i hi
    obtain ⟨n, hn, rfl⟩ := Finset.mem_image.mp hi
    rw [← ht, hb' n hn]
    exact hz _ hn
  obtain ⟨J, hj, hi, A, ha, hh⟩ :=
    h t (fun i ↦ (hrow i).1) (fun i ↦ (hrow i).2) hm _ (infinite_range_of_injective hb)
  refine ⟨A, ha, (hi.preimage hj).mono fun i hi ↦ ?_⟩
  have hf := hh (b i) hi
  rw [ht] at hf
  exact hf

/-- Only finite subfamilies with infinite common intersection need
to be covered by the permitted patterns. -/
theorem halfFor_onFamily_iff_infinite :
    HalfFor x (OnFamily R) ↔ HalfFor x (fun s ↦ ∃ b : ℕ → ℕ, Injective b ∧
      ∀ F, (commonRows s F).Infinite → R (F.image b)) := by
  apply halfFor_iff_infinite_intersections
    (Q := fun Q ↦ ∃ b : ℕ → ℕ, Injective b ∧ ∀ F, Q F → R (F.image b))
  · rintro P Q hp ⟨b, hb, he⟩
    exact ⟨b, hb, fun F hf ↦ he F (hp F hf)⟩
  exact fun _ ↦ Iff.rfl

end TopologyByExample.Alpha.Overlap
