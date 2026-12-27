/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveMatching
public import TopologyByExample.Spaces.JonesAdditiveAdvance
import Mathlib.Tactic.Linarith

/-!
# Finite stages of the matching process

The allowance bounds the remaining motion. Each step spends at most
half the allowance and can reduce what remains to ensure that a compact
test holds throughout all subsequent stages.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open JonesGraph

/-- Source and target requests, and a schema with a bound. -/
abbrev Job (A : Set Law) (D E : Set Plane) :=
  D ⊕ E ⊕ (Σ n k : ℕ, Schema A n k × ℕ)

variable {A : Set Law} {D E : Set Plane}

/-- The requirement on the final motion. -/
def Done : Job A D E → Motion → Prop
  | .inl p, m => m.skew p.val ∈ E
  | .inr (.inl q), m => ∃ p ∈ D, m.skew p = q.val
  | .inr (.inr ⟨_, _, p, N⟩), m => p.Passes N m

/-- A partial matching and a positive allowance. -/
structure Stage (D E : Set Plane) where
  /-- Current motion. -/
  m : Motion
  /-- Previously matched source points. -/
  K : Set Plane
  /-- Remaining uniform bound. -/
  τ : ℝ
  positive : 0 < τ
  estimate : Step (1 / 2 - τ) Motion.origin m
  finite : K.Finite
  source : K ⊆ D
  target : MapsTo m.skew K E

namespace Stage

/-- Start with the identity and no marked fibres. -/
noncomputable def start (D E : Set Plane) : Stage D E where
  m := Motion.origin
  K := ∅
  τ := 1 / 2
  positive := by norm_num
  estimate := by rw [sub_self]; exact Step.refl _
  finite := finite_empty
  source := empty_subset _
  target := mapsTo_empty _ _

/-- The marks persist and the allowance decreases. -/
structure Next (s t : Stage D E) : Prop where
  step : Step (s.τ / 2) s.m t.m
  half : t.τ ≤ s.τ / 2
  superset : s.K ⊆ t.K
  keeps : Motion.Keeps (Prod.fst '' s.K) s.m t.m

/-- The job remains done for any limit preserving all matches. -/
def Ensures (s : Stage D E) (j : Job A D E) : Prop :=
  ∀ e, Step s.τ s.m e → Motion.Keeps (Prod.fst '' s.K) s.m e → Done j e

variable (s : Stage D E)

theorem extend {e : Motion} (he : Step (s.τ / 2) s.m e)
    (hk : Motion.Keeps (Prod.fst '' s.K) s.m e) {L : Set Plane}
    (hs : s.K ⊆ L) (hl : L.Finite) (hd : L ⊆ D) (ht : MapsTo e.skew L E)
    {δ : ℝ} (hδ : 0 < δ) {j : Job A D E}
    (hj : ∀ b, Step δ e b → Motion.Keeps (Prod.fst '' L) e b → Done j b) :
    ∃ t, Next s t ∧ t.Ensures j := by
  let u := min δ (s.τ / 2)
  have hu : u ≤ s.τ / 2 := min_le_right _ _
  let t : Stage D E := ⟨e, L, u, lt_min hδ (half_pos s.positive),
    (s.estimate.trans he).mono (by linarith), hl, hd, ht⟩
  exact ⟨t, ⟨he, hu, hs, hk⟩, fun b hb ↦ hj b (hb.mono (min_le_left δ _))⟩

theorem mark {e : Motion} (he : Step (s.τ / 2) s.m e)
    (hk : Motion.Keeps (Prod.fst '' s.K) s.m e) {p : Plane} (hp : p ∈ D)
    (hq : e.skew p ∈ E) {j : Job A D E} (hj : ∀ b : Motion, b.skew p = e.skew p → Done j b) :
    ∃ t, Next s t ∧ t.Ensures j := by
  refine s.extend he hk (subset_insert p _) (s.finite.insert p)
    (insert_subset hp s.source) ?_ s.positive (fun b _ hb ↦ hj b (hb p ?_))
  · intro x hx
    rcases hx with rfl | hx
    · exact hq
    rw [hk x (mem_image_of_mem _ hx)]
    exact s.target hx
  exact mem_image_of_mem _ (mem_insert _ _)

end Stage

end TopologyByExample.JonesAdditive
