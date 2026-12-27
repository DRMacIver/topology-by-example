/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveStages
import Mathlib.Tactic.Linarith

/-!
# Scheduling all matching and consistency requirements

A countable list suffices for all requests. Each successor protects
the current requirement for every sufficiently close motion that
agrees on all currently marked fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open JonesGraph

namespace Stage

variable {A : Set Law} {D E : Set Plane} {f : ℝ → ℝ}

theorem schedule (hf : Models A f) (h : Pair f D E)
    (s : Stage D E) (j : Job A D E) :
    ∃ t, Next s t ∧ t.Ensures j := by
  have hs : 1 / 2 - s.τ + s.τ / 2 ≤ 1 / 2 := by linarith [s.positive]
  have hd := half_pos s.positive
  rcases j with p | q | ⟨n, k, p, N⟩
  · obtain ⟨e, he, hk, hq⟩ :=
      h.forward s.source s.target s.finite s.estimate hs hd p.property
    exact s.mark he hk p.property hq fun b hb ↦ by
      change b.skew p.val ∈ E
      rwa [hb]
  · obtain ⟨e, he, hk, p, hp, ht⟩ :=
      h.backward s.target s.finite s.estimate hs hd q.property s.source
    exact s.mark he hk hp (ht.symm ▸ q.property) (fun b hb ↦ ⟨p, hp, hb.trans ht⟩)
  obtain ⟨e, he, hk, _, hδ, hu⟩ := p.advance hf s.estimate hs hd
    (s.finite.image _) (h.constraint s.source s.target) N
  refine s.extend he hk (Subset.refl _) s.finite s.source ?_ hδ (fun b hb _ ↦ hu b hb)
  intro x hx
  rw [hk x (mem_image_of_mem _ hx)]
  exact s.target hx

theorem run (hf : Models A f) (h : Pair f D E)
    (ha : A.Countable) (hd : D.Countable) (he : E.Countable) :
    ∃ s : ℕ → Stage D E, s 0 = start D E ∧ (∀ n, Next (s n) (s (n + 1))) ∧
      ∀ j : Job A D E, ∃ n, (s n).Ensures j := by
  have : Nonempty D := h.dense_left.nonempty.to_subtype
  have : Countable D := hd
  have : Countable E := he
  have : Countable A := ha
  obtain ⟨u, hu⟩ := exists_surjective_nat (Job A D E)
  choose b hb hb' using schedule hf h
  let s (n : ℕ) := Nat.rec (motive := fun _ ↦ Stage D E) (start D E) (fun k t ↦ b t (u k)) n
  refine ⟨s, rfl, fun n ↦ hb (s n) (u n), ?_⟩
  intro j
  obtain ⟨n, rfl⟩ := hu j
  exact ⟨n + 1, hb' (s n) _⟩

end Stage

end TopologyByExample.JonesAdditive
