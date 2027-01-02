/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Band.Basic
import all TopologyByExample.Theorems.Transversal.Fourth.Matching
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Uniform control of the infinite sections in the last coordinate

A passing set has infinite vertical sections over only finitely many
first coordinates. Full transversals in every thinning ensure a single
finite set of first coordinates for the whole array.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.Band

open CardinalCharacteristics

variable {f : BoundingIndex → ℕ → ℕ} {s : ℕ → Set D}

/-- First coordinates over which a section in the last coordinate is infinite. -/
@[expose] def slabs (A : Set D) := {n | ∃ k, {m | ((n, k), m) ∈ A}.Infinite}

theorem Good.finite_slabs {A : Set D} (h : Good f A) (hf : Fast f) : (slabs A).Finite := by
  choose! k hk using fun n (hn : n ∈ slabs A) ↦
    (show ∃ k, {m | ((n, k), m) ∈ A}.Infinite from hn)
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hf.dominating k
  obtain ⟨N, hN⟩ := eventually_atTop.mp hi
  refine ((finite_Iio N).union (h i)).subset ?_
  intro n hn
  apply or_iff_not_imp_left.mpr
  intro he
  obtain ⟨m, hm, hgt⟩ := (hk n hn).exists_gt (f i (n + 1))
  exact ⟨k n, m, hm, hN n (le_of_not_gt he), hgt⟩

/-- A single finite set of first coordinates covers all infinite
vertical sections of all the rows. -/
theorem finite_slabs_of_hits (hf : Fast f) (hg : ∀ r, Good f (s r))
    (hit : ∀ j : ℕ → ℕ, Injective j → ∀ t : ℕ → Set D,
      (∀ n, t n ⊆ s (j n) ∧ (t n).Infinite) →
      ∃ A, Good f A ∧ ∀ n, (t n ∩ A).Nonempty) : (⋃ r, slabs (s r)).Finite := by
  classical
  by_contra hi
  obtain ⟨j, b, hj, hb, hm⟩ := Sparse.Fourth.matching (fun r ↦ (hg r).finite_slabs hf) hi
  choose k hk using show ∀ n, ∃ k, {m | ((b n, k), m) ∈ s (j n)}.Infinite from hm
  obtain ⟨_, ⟨i, rfl⟩, he⟩ := hf.dominating (k ∘ invFun b)
  let t n := {p ∈ s (j n) | p.1 = (b n, k n) ∧ f i (b n + 1) < p.2}
  have ht (n) : (t n).Infinite := by
    have hp : Injective (Prod.mk (b n, k n) : ℕ → D) := fun _ _ eq ↦ (Prod.mk.inj eq).2
    refine (((hk n).sdiff (finite_Iic (f i (b n + 1)))).image hp.injOn).mono ?_
    rintro _ ⟨m, ⟨hm, hn⟩, rfl⟩
    exact ⟨hm, rfl, lt_of_not_ge hn⟩
  obtain ⟨A, ha, hw⟩ := hit j hj t fun n ↦ ⟨fun _ h ↦ h.1, ht n⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp he
  apply infinite_range_of_injective hb
  refine ((finite_Iio N).union (ha i)).subset ?_
  rintro _ ⟨n, rfl⟩
  refine or_iff_not_imp_left.mpr fun hn ↦ ?_
  have hl : k n ≤ f i (b n) := by
    simpa only [comp_apply, leftInverse_invFun hb n] using hN (b n) (le_of_not_gt hn)
  obtain ⟨⟨p, m⟩, ⟨-, hp, hm⟩, hA⟩ := hw n
  change p = (b n, k n) at hp
  exact ⟨k n, m, hp ▸ hA, hl, hm⟩

end TopologyByExample.Alpha.Transversal.Band
