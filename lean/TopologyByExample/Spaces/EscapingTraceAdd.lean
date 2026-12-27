/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTracePrescribe

/-!
# Adding one trace to the aligned family

Use a sequence of representatives satisfying the old trace constraints and
assign the new trace by testing the representatives for membership.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Filter MooreTraces Function

variable {X I : Type} {B : I → Set X} {A F : I → Set ℕ}
  {p : I → Ultrafilter X} {D : Set I}

theorem Aligned.addTrace [Nonempty X] [DecidableEq I]
    (h : Aligned B A F p D D) (hc : D.Countable) (i : I) :
    ∃ a : Set ℕ, Aligned B (update A i a) F p (insert i D) D := by
  obtain ⟨w, hw⟩ := witnesses B (hc.insert i)
  obtain ⟨f, r, hr, he, hf, hg⟩ := h.prescribe hc (B i) w
  let a := {n | f n ∈ B i}
  have ha (j) (hj : j ∈ insert i D) :
      ∀ᶠ n in atTop, n ∈ update A i a j ↔ f n ∈ B j := by
    by_cases hij : j = i
    · subst j
      rw [update_self]
      exact Eventually.of_forall fun _ ↦ Iff.rfl
    rw [update_of_ne hij]
    exact (hf j ((mem_insert_iff.mp hj).resolve_left hij)).mono fun _ hn ↦ hn.1 _ rfl
  have hm (T : Set I) (hs : T ⊆ insert i D) (ht : T.Finite) :
      ∀ᶠ n in atTop, Match B (update A i a) T n (f n) :=
    ht.eventually_all.mpr fun j hj ↦ ha j (hs hj)
  refine ⟨a, fun T hs ht ↦ (hm T hs ht).mono fun n hn ↦ ⟨f n, hn⟩,
    ?_, h.almost, ?_⟩
  · intro T hs ht L hl hL x m
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hm T hs ht)
    have hv : ∀ᶠ k in atTop, ∀ j ∈ L, r k ∉ F j :=
      hL.eventually_all.mpr fun j hj ↦ hg j (hl hj)
    obtain ⟨K, hK⟩ := eventually_atTop.mp hv
    obtain ⟨k, hk, hh⟩ := hw T hs ht x (max (max m N) K)
    have hk' := (le_max_left _ _).trans hk
    have hn := hk'.trans (hr.id_le k)
    refine ⟨r k, (le_max_left _ _).trans hn, fun j hj ↦ ?_, hK _ ((le_max_right _ _).trans hk)⟩
    have hfj := hN (r k) ((le_max_right _ _).trans hn) j hj
    rw [he] at hfj
    exact hfj.trans (hh j hj)
  intro j hj k hk
  by_cases hki : k = i
  · subst k
    rw [update_self]
    exact (hf j hj).mono fun _ hn ↦ hn.2 _ rfl
  rw [update_of_ne hki]
  exact h.decides j hj k ((mem_insert_iff.mp hk).resolve_left hki)

end TopologyByExample.EscapingTraces
