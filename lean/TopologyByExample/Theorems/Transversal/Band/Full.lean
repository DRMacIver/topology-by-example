/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Band.Sections
public import TopologyByExample.Theorems.Transversal.Band.Finite

/-!
# Full selection on all thinnings yields cofinite capture in every row

Set aside the finitely many slabs containing infinite sections of
individual rows. On what remains apply the simultaneous capture lemma
for finite sections.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.Band

open CardinalCharacteristics

variable {f : BoundingIndex → ℕ → ℕ} {s : ℕ → Set D}

theorem full_of_fast (hf : Fast f) (hg : ∀ r, Good f (s r))
    (hit : ∀ j : ℕ → ℕ, Injective j → ∀ t : ℕ → Set D,
      (∀ n, t n ⊆ s (j n) ∧ (t n).Infinite) →
      ∃ A, Good f A ∧ ∀ n, (t n ∩ A).Nonempty) :
    ∃ B, Good f B ∧ ∀ n, (s n \ B).Finite := by
  let N := ⋃ r, slabs (s r)
  have hn : N.Finite := finite_slabs_of_hits hf hg hit
  let S := {p : D | p.1.1 ∈ N}
  let q n := s n \ S
  have he (r) : Good f (q r) := by
    intro i
    refine (hg r i).subset ?_
    rintro n ⟨k, m, hm, hk, hgt⟩
    exact ⟨k, m, hm.1, hk, hgt⟩
  have hc (r n k) : {m | ((n, k), m) ∈ q r}.Finite := by
    by_contra hi
    have ht' : {m | ((n, k), m) ∈ q r}.Infinite := hi
    have ha : {m | ((n, k), m) ∈ s r}.Infinite := by
      apply ht'.mono
      exact fun _ h ↦ h.1
    have hm : n ∈ N := mem_iUnion.mpr ⟨r, k, ha⟩
    obtain ⟨m, ht⟩ := ht'.nonempty
    exact ht.2 hm
  obtain ⟨B, hb, hs⟩ := finite_sections hf q he hc
  refine ⟨S ∪ B, fun i ↦ ?_, fun r ↦ ?_⟩
  · refine (hn.union (hb i)).subset ?_
    rintro n ⟨k, m, hm | hm, hk, hgt⟩
    · exact .inl hm
    exact .inr ⟨k, m, hm, hk, hgt⟩
  exact (hs r).subset fun _ h ↦
    ⟨⟨h.1, fun hm ↦ h.2 (.inl hm)⟩, fun hm ↦ h.2 (.inr hm)⟩

end TopologyByExample.Alpha.Transversal.Band
