/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Common limits in hyperconnected spaces

Countable local π-bases at countably many points give one sequence
converging to every one of them. Even two points suffice to obstruct
uniqueness of sequential limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CountablePiCharacter

variable {X : Type*} [TopologicalSpace X] [PreirreducibleSpace X] [h : CountablePiCharacter X]

/-- In a hyperconnected space of countable π-character, all points of any
nonempty countable subset are limits of a single sequence. -/
theorem exists_common_limit_sequence {S : Set X} (hs : S.Countable) (hne : S.Nonempty) :
    ∃ u : ℕ → X, ∀ x ∈ S, Tendsto u atTop (𝓝 x) := by
  choose B hb hc using h.out
  let A := ⋃ x ∈ S, B x
  obtain ⟨x, hx⟩ := hne
  obtain ⟨V, hv, -⟩ := (hb x).2 univ isOpen_univ (mem_univ x)
  have hA : A.Countable := hs.biUnion fun x _ ↦ hc x
  obtain ⟨b, he⟩ := hA.exists_eq_range ⟨V, mem_iUnion₂.mpr ⟨x, hx, hv⟩⟩
  have ho (n : ℕ) : IsOpen (b n) ∧ (b n).Nonempty := by
    have hm : b n ∈ A := he.symm ▸ mem_range_self n
    obtain ⟨y, _, hy⟩ := mem_iUnion₂.mp hm
    exact (hb y).1 _ hy
  let U : ℕ → Set X := Nat.rec (b 0) (fun n T ↦ T ∩ b (n + 1))
  have hu (n) : IsOpen (U n) ∧ (U n).Nonempty := by
    induction n with
    | zero => exact ho 0
    | succ n ih =>
      exact ⟨ih.1.inter (ho _).1, nonempty_preirreducible_inter ih.1 (ho _).1 ih.2 (ho _).2⟩
  have hm : Antitone U := antitone_nat_of_succ_le (fun _ ↦ inter_subset_left)
  have hu' (i) : U i ⊆ b i := by
    cases i
    · exact Subset.rfl
    exact inter_subset_right
  choose u hmem using fun n ↦ (hu n).2
  refine ⟨u, fun y hy ↦ tendsto_nhds.mpr fun W hw hyw ↦ ?_⟩
  obtain ⟨T, ht, htw⟩ := (hb y).2 _ hw hyw
  have ht' : T ∈ A := mem_iUnion₂.mpr ⟨y, hy, ht⟩
  obtain ⟨i, rfl⟩ := he.subset ht'
  filter_upwards [eventually_ge_atTop i] with n hn
  exact htw (hu' i (hm hn (hmem n)))

/-- Unique sequential limits force a hyperconnected space of countable
π-character to have at most one point. -/
theorem subsingleton_of_preirreducible_uniqueLimits [UniqueSequentialLimitsSpace X] :
    Subsingleton X := by
  constructor
  intro x y
  obtain ⟨u, hu⟩ := exists_common_limit_sequence
    ((countable_singleton y).insert x) (insert_nonempty _ _)
  exact UniqueSequentialLimitsSpace.eq_of_tendsto (hu x (mem_insert _ _))
    (hu y (mem_insert_of_mem _ (mem_singleton _)))

end TopologyByExample.CountablePiCharacter
