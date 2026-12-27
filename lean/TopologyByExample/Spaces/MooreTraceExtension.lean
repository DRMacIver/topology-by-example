/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceDiagonal

/-!
# Adding a coordinate to a countable representation

Fit the old traces by a sequence of actual points, prescribing
all realized patterns on the enlarged family along a subsequence.
Read the new coordinate directly from this sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Filter Function

variable {X I : Type} {B : I → Set X} {A : I → Set ℕ} {S : Set I}

/-- One more trace consistent with all finite patterns on the old coordinates. -/
theorem Represents.add [Nonempty X] [DecidableEq I] (h : Represents B A S)
    (hc : S.Countable) (i : I) :
    ∃ a : Set ℕ, Represents B (update A i a) (insert i S) := by
  obtain ⟨w, hw⟩ := witnesses B (hc.insert i)
  obtain ⟨f, r, hr, he, hf⟩ := h.prescribe hc w
  let a := {n | f n ∈ B i}
  have ha (j) (hj : j ∈ insert i S) :
      ∀ᶠ n in atTop, n ∈ update A i a j ↔ f n ∈ B j := by
    by_cases hij : j = i
    · subst j
      rw [update_self]
      exact Eventually.of_forall fun _ ↦ Iff.rfl
    rw [update_of_ne hij]
    exact hf _ ((mem_insert_iff.mp hj).resolve_left hij)
  have hm (T : Set I) (hs : T ⊆ insert i S) (ht : T.Finite) :
      ∀ᶠ n in atTop, Match B (update A i a) T n (f n) :=
    ht.eventually_all.mpr fun j hj ↦ ha j (hs hj)
  refine ⟨a, fun T hs ht ↦ (hm T hs ht).mono fun n hn ↦ ⟨f n, hn⟩,
    fun T hs ht x m ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hm T hs ht)
  obtain ⟨k, hk, hh⟩ := hw T hs ht x (max m N)
  have hn := hk.trans (hr.id_le k)
  refine ⟨r k, (le_max_left _ _).trans hn, fun j hj ↦ ?_⟩
  have hfj := hN (r k) ((le_max_right _ _).trans hn) j hj
  rw [he] at hfj
  exact hfj.trans (hh j hj)

end TopologyByExample.MooreTraces
