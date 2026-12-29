/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CliqueGame.CliqueSpace

/-!
# Escaping compact sets in the space of cliques

A finite history of points determines a compact set to avoid. The union of
the individual compact neighbourhoods prevents repeated visits to a level.
For each pair of points add the compact neighbourhood of any branch they
share. As a result each compact neighbourhood at a branch is visited at
most twice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CliqueSpace

open Point

open Classical in
/-- If two points lie on a common branch, choose one and forbid all its levels. -/
def shared (p q : Point) : Set Point :=
  if h : ∃ x, p ∈ tail x 0 ∧ q ∈ tail x 0 then tail h.choose 0 else ∅

theorem shared_compact (p q : Point) : IsCompact (shared p q) := by
  unfold shared
  split
  · exact tower_compact _
  · exact isCompact_empty

theorem shared_eq {p q : Point} (h : q ∉ cover p)
    {x : Branch} (hp : p ∈ tail x 0) (hq : q ∈ tail x 0) :
    shared p q = tail x 0 := by
  have he : ∃ y, p ∈ tail y 0 ∧ q ∈ tail y 0 := ⟨x, hp, hq⟩
  rw [shared, dite_eq_left he]
  congr 1
  obtain ⟨hp', hq'⟩ := he.choose_spec
  generalize he.choose = y at *
  rcases p with ⟨n, s⟩ | ⟨b⟩
  · rcases q with ⟨m, t⟩ | ⟨b⟩
    · have hn : n ≠ m := by
        rintro rfl
        exact h (mem_range_self t)
      exact common_unique hn s t hp'.2 hp.2 hq'.2 hq.2
    · exact (show b = y from hq').symm.trans hq
  · exact (show b = y from hp').symm.trans hp

/-- A compact set to be avoided on the next turn. -/
def forbid (n : ℕ) (v : Fin n → Point) :=
  ⋃ i, cover (v i) ∪ ⋃ j, shared (v i) (v j)

theorem forbid_compact (n : ℕ) (v : Fin n → Point) : IsCompact (forbid n v) :=
  isCompact_iUnion fun _ ↦ (cover_compact _).union (isCompact_iUnion fun _ ↦ shared_compact _ _)

private theorem later {S : Set ℕ} (hs : S.Infinite) (i : ℕ) :
    ∃ j ∈ S, i < j := by
  obtain ⟨j, hj, hh⟩ := hs.exists_notMem_finite (finite_lt_nat (i+1))
  exact ⟨j, hj, show i + 1 ≤ j from not_lt.mp hh⟩

theorem finite_visits (u : ℕ → Point)
    (h : ∀ n, u n ∉ forbid n (fun i ↦ u i.val)) (p : Point) :
    {n | u n ∈ cover p}.Finite := by
  have he {i j : ℕ} (hij : i < j) : u j ∉ cover (u i) :=
    fun hh ↦ h j (mem_iUnion.mpr ⟨⟨i, hij⟩, Or.inl hh⟩)
  by_contra hinf
  obtain ⟨i, hi⟩ := Set.Infinite.nonempty hinf
  obtain ⟨j, hj, hij⟩ := later hinf i
  cases p with
  | low n s =>
    obtain ⟨t, ht⟩ := hi
    exact he hij (ht ▸ (show u j ∈ cover (low n t) from hj))
  | tip x =>
    obtain ⟨k, hk, hjk⟩ := later hinf j
    have hsh := shared_eq (he hij) (x := x) hi hj
    apply h k
    refine mem_iUnion.mpr ⟨⟨i, hij.trans hjk⟩, Or.inr (mem_iUnion.mpr ⟨⟨j, hjk⟩, ?_⟩)⟩
    change u k ∈ shared (u i) (u j)
    rw [hsh]
    exact hk

theorem finite_compact_visits (u : ℕ → Point)
    (h : ∀ n, u n ∉ forbid n (fun i ↦ u i.val)) {K : Set Point} (hK : IsCompact K) :
    {n | u n ∈ K}.Finite := by
  obtain ⟨F, hF⟩ := compact_covered hK
  refine (F.finite_toSet.biUnion fun p _ ↦ finite_visits u h p).subset ?_
  intro n hn
  obtain ⟨p, hp, hh⟩ := mem_iUnion₂.mp (hF hn)
  exact mem_biUnion hp hh

end TopologyByExample.OpenProblems.Resolved.CliqueSpace
