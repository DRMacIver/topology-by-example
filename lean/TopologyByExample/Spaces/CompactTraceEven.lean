/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceAssignment
public import TopologyByExample.Spaces.MooreTraceRules
public import TopologyByExample.Spaces.MooreTraceCoding

/-!
# Leaving infinitely many integers uncovered

Any representation can be moved to the even integers. This leaves
an infinite set disjoint from every trace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces

open Set Topology Filter Cardinal MooreTraces

variable {X I : Type} {B : I → Set X} {A : I → Set ℕ}

/-- Assign each trace only even integers. -/
def even (A : I → Set ℕ) (i : I) : Set ℕ := (fun n ↦ 2 * n) '' A i

theorem even_valid (h : Traces B A) : Traces B (even A) := by
  constructor
  · intro i hi m
    obtain ⟨n, hn, h⟩ := h.infinite i hi m
    exact ⟨2 * n, by omega, n, h, rfl⟩
  · intro i j hd
    obtain ⟨k, hk⟩ := eventually_atTop.mp (h.apart hd)
    refine eventually_atTop.mpr ⟨2 * k, ?_⟩
    rintro _ hl ⟨n, hn, rfl⟩ ⟨m, hm, he⟩
    change 2 * m = 2 * n at he
    change 2 * k ≤ 2 * n at hl
    have he' : m = n := by omega
    exact hk n (by omega) hn (he' ▸ hm)
  intro T ht i hi
  obtain ⟨k, hk⟩ := eventually_atTop.mp (h.finite_cover ht i hi)
  refine eventually_atTop.mpr ⟨2 * k, ?_⟩
  rintro _ hl ⟨n, hn, rfl⟩
  change 2 * k ≤ 2 * n at hl
  obtain ⟨j, hj, he⟩ := hk n (by omega) hn
  exact ⟨j, hj, n, he, rfl⟩

theorem even_misses (A : I → Set ℕ) : ¬Hits (even A) := by
  let f (n : ℕ) := 2 * n + 1
  intro h
  have hi : Function.Injective f := fun _ _ he ↦ by unfold f at he; omega
  obtain ⟨i, hi⟩ := h _ (infinite_range_of_injective hi)
  apply hi
  refine finite_empty.subset ?_
  rintro _ ⟨⟨n, rfl⟩, m, _, he⟩
  change 2 * m = 2 * n + 1 at he
  omega

theorem missing_assignment [Nonempty X] (B : I → Set X) (hs : #I ≤ ℵ₁) :
    ∃ A : I → Set ℕ, Traces B A ∧ ¬Hits A := by
  obtain ⟨A, ha⟩ := representation B hs
  exact ⟨even A, even_valid ha.traces, even_misses A⟩

end TopologyByExample.CompactTraces
