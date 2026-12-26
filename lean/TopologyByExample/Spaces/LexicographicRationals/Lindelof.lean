/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LexicographicRationals.Splitting

/-!
# The lexicographic power of the nonnegative rationals is Lindelöf

A cylinder with no countable subcover would split repeatedly. Following
the right branch at each step makes the left siblings converge to a single
point, which belongs to some member of the cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.LexicographicRationals

private theorem no_bad {ι : Type} {U : ι → Set Space} (ho : ∀ i, IsOpen (U i))
    (hc : univ ⊆ ⋃ i, U i) (p : Node) (hp : Bad U p) : False := by
  classical
  choose q i hq hle hlt hsub hbad using fun r : {r // Bad U r} ↦ split_bad ho hc r.property
  let f : ℕ → {r // Bad U r} := Nat.rec ⟨p, hp⟩ fun _ r ↦ ⟨q r, hq r⟩
  let g (n) := (f n).val
  let a (n) := i (f n)
  have h₁ (n) : (g n).height ≤ a n := hle (f n)
  have h₂ (n) : a n < (g (n+1)).height := hlt (f n)
  have hm : Monotone (fun n ↦ (g n).height) :=
    monotone_nat_of_le_succ fun n ↦ (h₁ n).trans (h₂ n).le
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ (h₂ n).trans_le (h₁ (n+1))
  have he {m n : ℕ} (hmn : m ≤ n) (j) (hj : j < (g m).height) :
      (g n).centre j = (g m).centre j := by
    induction n, hmn using Nat.le_induction with
    | base => rfl
    | succ n hmn ih => exact (hsub (f n) j (hj.trans_le (hm hmn))).trans ih
  have hg (m n : ℕ) (j) (hj : j < (g m).height) (hj' : j < (g n).height) :
      (g m).centre j = (g n).centre j := by
    rcases le_total m n with h | h
    · exact (he h _ hj).symm
    · exact he h _ hj'
  obtain ⟨x, hx⟩ := Node.glue g hg
  obtain ⟨b, hb⟩ := left_limit x ha
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hc (mem_univ (truncate x b)))
  obtain ⟨n, hn⟩ := hb _ ((ho k).mem_nhds hk)
  refine hbad (f n) ((small_member U k).mono fun y hy ↦ hn ?_)
  change y ∈ left (g (n+1)).centre (a n) at hy
  exact ⟨fun j hj ↦ (hy.1 j hj).trans (hx (n+1) j (hj.trans (h₂ n))).symm,
    hy.2.trans_eq (hx (n+1) (a n) (h₂ n)).symm⟩

/-- Every open cover of the lexicographic power has a countable subcover. -/
theorem lindelof : LindelofSpace Space := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U ho hc ↦ ?_⟩
  obtain ⟨a, _, ha⟩ := wellFounded_lt.has_min (univ : Set Index) univ_nonempty
  let x : Space := toLex fun _ ↦ 0
  have he : cylinder x a = univ := eq_univ_of_forall fun _ j hj ↦ (ha j trivial hj).elim
  change Small U univ
  rw [← he]
  exact by_contra (no_bad ho hc ⟨x, a⟩)

end TopologyByExample.LexicographicRationals
