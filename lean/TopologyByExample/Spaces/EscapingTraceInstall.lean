/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceFresh

/-!
# Enlarging a partial almost disjoint family

The new set must avoid the earlier sets almost everywhere, agree
with its ultrafilter and leave room for every finite pattern.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Filter MooreTraces Function

variable {X I : Type} [DecidableEq I] {B : I → Set X} {A F : I → Set ℕ}
  {p : I → Ultrafilter X} {D J : Set I} {i : I} {E : Set ℕ} {q : Ultrafilter X}

theorem Aligned.install (h : Aligned B A F p D J)
    (hf : ∀ j ∈ J, (F j ∩ E).Finite)
    (hd : ∀ j ∈ D, ∀ᶠ n in atTop, n ∈ E → (n ∈ A j ↔ B j ∈ q))
    (hr : ∀ T ⊆ D, T.Finite → ∀ L ⊆ J, L.Finite → ∀ (x : X) (m : ℕ),
      ∃ n ≥ m, Match B A T n x ∧ n ∉ E ∧ ∀ j ∈ L, n ∉ F j) :
    Aligned B A (update F i E) (update p i q) D (insert i J) := by
  refine ⟨h.models, ?_, ?_, ?_⟩
  · intro T ht ht' L hl hl' x m
    have hL : L \ {i} ⊆ J := fun j hj ↦ (mem_insert_iff.mp (hl hj.1)).resolve_left hj.2
    obtain ⟨n, hn, hx, he, hg⟩ := hr _ ht ht' _ hL hl'.sdiff x m
    refine ⟨n, hn, hx, fun j hj ↦ ?_⟩
    by_cases heq : j = i
    · subst j
      rwa [update_self]
    rw [update_of_ne heq]
    exact hg j ⟨hj, heq⟩
  · intro j hj k hk hjk
    by_cases hj' : j = i
    · subst j
      rw [update_self, update_of_ne hjk.symm]
      exact eventually_avoids (hf k ((mem_insert_iff.mp hk).resolve_left hjk.symm))
    rw [update_of_ne hj']
    have hj'' := (mem_insert_iff.mp hj).resolve_left hj'
    by_cases hk' : k = i
    · subst k
      rw [update_self]
      exact (eventually_avoids (hf j hj'')).mono fun _ hn hu hv ↦ hn hv hu
    rw [update_of_ne hk']
    exact h.almost j hj'' k ((mem_insert_iff.mp hk).resolve_left hk') hjk
  intro j hj k hk
  by_cases hj' : j = i
  · subst j
    rw [update_self, update_self]
    exact hd k hk
  rw [update_of_ne hj', update_of_ne hj']
  exact h.decides j ((mem_insert_iff.mp hj).resolve_left hj') k hk

theorem Covered.install {S : I → Set ℕ} (h : Covered S F J) (hi : i ∉ J)
    (he : (S i).Infinite → (E ∩ S i).Infinite ∨ ∃ j ∈ J, (F j ∩ S i).Infinite) :
    Covered S (update F i E) (insert i J) := by
  intro k hk hs
  have aux (ha : ∃ j ∈ J, (F j ∩ S k).Infinite) :
      ∃ j ∈ insert i J, (update F i E j ∩ S k).Infinite := by
    obtain ⟨j, hj, hj'⟩ := ha
    have hji : j ≠ i := fun hji ↦ hi (hji ▸ hj)
    exact ⟨j, mem_insert_of_mem _ hj, by rwa [update_of_ne hji]⟩
  rcases hk with rfl | hk
  · rcases he hs with h' | h'
    · exact ⟨k, mem_insert _ _, by rwa [update_self]⟩
    exact aux h'
  exact aux (h k hk hs)

end TopologyByExample.EscapingTraces
