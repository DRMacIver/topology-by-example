/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Alephs.Ties

/-!
# The six projections of the 512 patterns

Read the five strict inequalities above the first uncountable
cardinal, in the order bounding, uniformity, covering, domination,
continuum. Their possible values are exactly the increasing strings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

open Thinning

namespace Five

/-- Large bounding, meagre uniformity, meagre covering, domination and continuum. -/
abbrev Key := Bool × Bool × Bool × Bool × Bool

/-- The six possible signatures in order of increasing numbers of small entries. -/
def keys : List Key :=
  [(true, true, true, true, true), (false, true, true, true, true),
   (false, false, true, true, true), (false, false, false, true, true),
   (false, false, false, false, true), (false, false, false, false, false)]

/-- True if slot `k` has risen above the first uncountable cardinal. -/
def large (e : Pattern 4) (k : ℕ) : Bool := decide (Pattern.index e k ≠ 1)

theorem large_mono (e : Pattern 4) : Monotone (large e) := by
  intro k l h
  by_cases hl : Pattern.index e l = 1
  · have hk : Pattern.index e k = 1 := tied_anti h (show e ∈ tied l from hl)
    simp [large, hk]
  · simp [large, hl]

/-- Read off the signature of a pattern. -/
def read (e : Pattern 4) : Key :=
  (large e 3, large e 4, large e 5, large e 6, large e 9)

/-- All patterns giving the selected signature. -/
def fibre (k : Key) : Set (Pattern 4) := {e | read e = k}

theorem mem_keys : ∀ b n c d u : Bool, (b, n, c, d, u) ∈ keys ↔
    b ≤ n ∧ n ≤ c ∧ c ≤ d ∧ d ≤ u := by decide

theorem read_mem (e : Pattern 4) : read e ∈ keys :=
  (mem_keys ..).mpr ⟨large_mono e (by decide), large_mono e (by decide),
    large_mono e (by decide), large_mono e (by decide)⟩

set_option synthInstance.maxSize 512 in
private theorem compare : ∀ b n c d u : Bool, b ≤ n → n ≤ c → c ≤ d → d ≤ u →
    ((b, n, c, d, u) = (true, true, true, true, true) ↔ b = true) ∧
    ((b, n, c, d, u) = (false, true, true, true, true) ↔ b = false ∧ n = true) ∧
    ((b, n, c, d, u) = (false, false, true, true, true) ↔ n = false ∧ c = true) ∧
    ((b, n, c, d, u) = (false, false, false, true, true) ↔ c = false ∧ d = true) ∧
    ((b, n, c, d, u) = (false, false, false, false, true) ↔ d = false ∧ u = true) ∧
    ((b, n, c, d, u) = (false, false, false, false, false) ↔ u = false) := by decide

theorem fibres :
    fibre (true, true, true, true, true) = tied 0 \ tied 3 ∧
    fibre (false, true, true, true, true) = tied 3 \ tied 4 ∧
    fibre (false, false, true, true, true) = tied 4 \ tied 5 ∧
    fibre (false, false, false, true, true) = tied 5 \ tied 6 ∧
    fibre (false, false, false, false, true) = tied 6 \ tied 9 ∧
    fibre (false, false, false, false, false) = tied 9 := by
  have h (e : Pattern 4) := compare (large e 3) (large e 4) (large e 5) (large e 6)
    (large e 9) (large_mono e (by decide)) (large_mono e (by decide))
      (large_mono e (by decide)) (large_mono e (by decide))
  refine ⟨Set.ext fun e => (h e).1.trans ?_, Set.ext fun e => (h e).2.1.trans ?_,
    Set.ext fun e => (h e).2.2.1.trans ?_, Set.ext fun e => (h e).2.2.2.1.trans ?_,
    Set.ext fun e => (h e).2.2.2.2.1.trans ?_, Set.ext fun e => (h e).2.2.2.2.2.trans ?_⟩
  · simp [large, tied, show Pattern.index e 0 = 1 by rfl]
  all_goals simp [large, tied]

theorem sizes : keys.map (fun k => (fibre k).ncard) = [448, 32, 16, 8, 7, 1] := by
  obtain ⟨a, b, c, d, e, f⟩ := fibres
  simp only [keys, List.map_cons, List.map_nil, a, b, c, d, e, f]
  rw [ncard_band (by decide) (by decide), ncard_band (by decide) (by decide),
    ncard_band (by decide) (by decide), ncard_band (by decide) (by decide),
    ncard_band (by decide) (by decide), ncard_tied (by decide)]
  decide

theorem nonempty_iff (k : Key) : (fibre k).Nonempty ↔ k ∈ keys := by
  constructor
  · rintro ⟨e, he⟩
    change read e = k at he
    subst k
    exact read_mem e
  · intro h
    have hc := List.mem_map_of_mem (f := fun k => (fibre k).ncard) h
    rw [sizes] at hc
    apply (Set.ncard_pos (Set.toFinite _)).mp
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hc
    omega

end Five

end TopologyByExample.Forcing.Cichon
