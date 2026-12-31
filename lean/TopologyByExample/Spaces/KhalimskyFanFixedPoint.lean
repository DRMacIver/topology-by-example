/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FanCover
public import TopologyByExample.Spaces.KhalimskyFanBasis
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Fixed points on the Khalimsky fan

Initial segments of a ray alternate between open and closed. This lets us
locate a fixed point on the ray containing the image of the apex whenever
the apex itself moves.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.KhalimskyFan

private def prefixSet (i n : ℕ) : Set KhalimskyFan :=
  {x | ∃ k ≤ n, x = ray i k}

private theorem open_prefix (i n : ℕ) (hn : n % 2 = 0) : IsOpen (prefixSet i n) := by
  constructor
  · rintro j k hk ⟨l, hl, h⟩
    obtain ⟨rfl, rfl⟩ := ray.inj h
    exact ⟨⟨_, by omega, rfl⟩, ⟨_, by omega, rfl⟩⟩
  · rintro ⟨_, _, h⟩
    cases h

private theorem open_compl_prefix (i n : ℕ) (hn : n % 2 = 1) :
    IsOpen (prefixSet i n)ᶜ := by
  constructor
  · intro j k hk h
    simp only [mem_compl_iff, prefixSet, mem_ofPred_eq, ray.injEq] at h ⊢
    constructor <;> rintro ⟨l, hl, hji, he⟩ <;> exact h ⟨k, by omega, hji, rfl⟩
  · intro _ j
    refine ⟨n + 1, fun k hk ↦ ?_⟩
    rintro ⟨l, hl, h⟩
    have := (ray.inj h).2
    omega

private theorem fixed_on_ray {f : KhalimskyFan → KhalimskyFan} (hf : Continuous f)
    {i n : ℕ} (h : f (ray i n) ∈ prefixSet i n) :
    ∃ x, f x = x := by
  induction n with
  | zero =>
    obtain ⟨k, hk, he⟩ := h
    exact ⟨ray i 0, (Nat.eq_zero_of_le_zero hk) ▸ he⟩
  | succ n ih =>
    obtain ⟨k, hk, he⟩ := h
    rcases hk.eq_or_lt with rfl | hlt
    · exact ⟨_, he⟩
    have hm : f (ray i (n + 1)) ∈ prefixSet i n := ⟨k, Nat.le_of_lt_succ hlt, he⟩
    apply ih
    rcases Nat.mod_two_eq_zero_or_one n with h0 | h1
    · exact (((open_prefix i n h0).preimage hf).1 i (n + 1) (by omega) hm).1
    · by_contra hn
      exact (((open_compl_prefix i n h1).preimage hf).1 i n h1 hn).2 hm

/-- Every continuous self-map of the Khalimsky fan fixes a point. -/
theorem fixedPointProperty : FixedPointProperty KhalimskyFan := by
  refine ⟨fun f hf ↦ ?_⟩
  cases he : f top with
  | top => exact ⟨top, he⟩
  | ray i m =>
    have ho := (open_prefix i (2 * m) (by omega)).preimage hf
    obtain ⟨n, hn⟩ := ho.2 ⟨m, by omega, he⟩ i
    obtain ⟨k, hk, h⟩ := hn (n + 2 * m) (by omega)
    exact fixed_on_ray hf (i := i) (n := n + 2 * m) ⟨k, by omega, h⟩

end TopologyByExample.KhalimskyFan

end
