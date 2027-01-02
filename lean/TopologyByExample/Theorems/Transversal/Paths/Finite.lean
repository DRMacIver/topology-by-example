/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Slices
import TopologyByExample.Theorems.Transversal.Paths.Tuples.Partial
public import TopologyByExample.Theorems.Transversal.Paths.Full
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# The partial transversal dichotomy on every finite power

The finite collection of slices allows simultaneous deletion of all
the exceptional tuples. Only finitely many points per row need to be
deleted, even when the rows overlap.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Paths

open CardinalCharacteristics

variable {f : BoundingIndex → ℕ → ℕ}

/-- In the second topology, the full hypothesis yields almost all of every row. -/
theorem all_rows (hf : Scale f) {s : ℕ → Set D}
    (hs : @Rows D (second f) origin s) (ht : @HasFull D (second f) origin s) :
    ∃ A, @Converges D (second f) origin A ∧ ∀ n, (s n \ A).Finite := by
  let := second f
  obtain ⟨A, ha, he⟩ := bounded_full hf s (fun i ↦ (hs i).2.1)
    (fun i ↦ second_iff.mp (hs i).2.2) (fun t hu ↦ by
      obtain ⟨B, hb, hm⟩ := ht t (fun i ↦ (hu i).1) (fun i ↦ (hu i).2)
      exact ⟨B, second_iff.mp hb, fun i ↦ hm i (mem_univ _)⟩)
  exact ⟨A, second_iff.mpr ha, he⟩

theorem second_full (hf : Scale f) :
    @UnrestrictedFullTransversalDichotomy D (second f) := by
  let := second f
  constructor
  intro x s hs ht
  by_cases hx : x = origin
  · subst x
    obtain ⟨A, ha, he⟩ := all_rows hf hs ht
    exact ⟨A, ha, infinite_univ.mono fun i _ ↦ he i⟩
  have ho := Apex.isolated origin (Bounded f) x hx
  exact ((hs 0).2.1 (((hs 0).2.2 _ (ho.mem_nhds rfl)).of_sdiff (finite_singleton x))).elim

variable {I : Type} [Finite I]

/-- Failure of infinite capture in a finite power permits an obstruction
to every partial hit after just a finite deletion from each row. -/
theorem thin_power (hf : Scale f) (x : I → D) (s : ℕ → Set (I → D))
    (hs : ∀ r, @Converges (I → D) (power f I) x (s r))
    (hn : ¬∃ A, @Converges (I → D) (power f I) x A ∧ {r | (s r ∩ A).Infinite}.Infinite) :
    ∃ t : ℕ → Set (I → D), (∀ r, t r ⊆ s r ∧ (s r \ t r).Finite) ∧
      ∀ A, @Converges (I → D) (power f I) x A → {r | (t r ∩ A).Nonempty}.Finite := by
  have bad (J : Active x) : ¬∃ A, BoundedTuples f A ∧
      {r | (trace x J (s r) ∩ A).Infinite}.Infinite := by
    rintro ⟨A, ha, he⟩
    refine hn ⟨_, converges_fill x ha, he.mono fun r hr ↦ ?_⟩
    have hi : (trace x J (s r) ∩ A).Infinite := hr
    refine (hi.image (fill_injective x J).injOn).mono ?_
    rintro _ ⟨a, h, rfl⟩
    exact ⟨h.1.1, mem_image_of_mem _ h.2⟩
  choose t ht he using fun J ↦ thin_tuples hf (s := fun r ↦ trace x J (s r))
    (fun r ↦ bounded_trace x (hs r) J) (bad J)
  let E (r : ℕ) := ⋃ J : Active x, fill x J '' (trace x J (s r) \ t J r)
  have hE (r) : (E r).Finite := finite_iUnion fun J ↦ ((ht J r).2.image (fill x J))
  let u (r : ℕ) := (s r ∩ fixed x) \ E r
  refine ⟨u, fun r ↦ ⟨fun _ h ↦ h.1.1, ?_⟩, ?_⟩
  · refine ((almost_fixed x (hs r)).union (hE r)).subset fun y hy ↦ ?_
    by_cases h : y ∈ fixed x
    · exact .inr (not_not.mp fun hn ↦ hy.2 ⟨⟨hy.1, h⟩, hn⟩)
    exact .inl ⟨hy.1, h⟩
  intro A ha
  refine (finite_iUnion fun J ↦ he J _ (bounded_trace x ha J)).subset ?_
  rintro r ⟨y, hy, hyA⟩
  obtain ⟨J, a, rfl, h⟩ := covered x hy.1.2
  refine mem_iUnion.mpr ⟨J, a, ?_, hyA, h⟩
  exact not_not.mp fun h' ↦ hy.2 (mem_iUnion.mpr ⟨J, a, ⟨⟨hy.1.1, h⟩, h'⟩, rfl⟩)

/-- Every finite power of the second space has the partial dichotomy. -/
theorem partial_power (hf : Scale f) (I : Type) [Finite I] :
    @PartialTransversalDichotomy (I → D) (power f I) := by
  let := power f I
  constructor
  intro x s hs _ hh
  by_contra hn
  obtain ⟨t, ht, he⟩ := thin_power hf x s (fun r ↦ (hs r).2.2) hn
  have hi (r) : (t r).Infinite :=
    ((hs r).2.1.sdiff (ht r).2).mono fun a (h : a ∈ s r \ (s r \ t r)) ↦
      not_not.mp fun hn ↦ h.2 ⟨h.1, hn⟩
  obtain ⟨A, ha, hm⟩ := hh t (fun r ↦ (ht r).1) hi
  exact hm (he A ha)

end TopologyByExample.Alpha.Transversal.Paths
