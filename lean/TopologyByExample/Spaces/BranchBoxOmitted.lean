/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxBasis
public import TopologyByExample.Spaces.BranchBoxWords

/-!
# Points missing only finitely many branch tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

variable {A : Set Branch}

/-- The tests with no success in any position. -/
def omitted (x : Space A) : Set A := {a | ∀ n, ¬(x.coord n).tests a}

/-- For any test outside a fixed finite list, a single level suffices to
distinguish it from every test on the list. -/
theorem fresh {a : A} {F : Set A} (hf : F.Finite) (ha : a ∉ F) (N : ℕ) :
    ∃ n ≥ N, ∀ b ∈ F, word a n ≠ word b n := by
  have h (b : F) : ∃ M, ∀ n ≥ M, word a n ≠ word b.val n :=
    separates (fun e ↦ ha ((Subtype.ext e : a = b.val).symm ▸ b.property))
  choose f hg using h
  have := hf.fintype
  obtain ⟨M, hm⟩ := (finite_range f).bddAbove
  refine ⟨max N M, le_max_left _ _, fun b hb ↦ hg ⟨b, hb⟩ _ ?_⟩
  exact (hm (mem_range_self _)).trans (le_max_right _ _)

/-- Each position stands for a possible pair of a level and a word.
At low levels and at words detected by a test on the list, substitute
a blank. -/
def avoid (A : Set Branch) (e : ℕ → ℕ × Word) (N : ℕ) (F : Set A) : Space A := by
  classical
  exact UniformFun.ofFun fun k ↦
    let (n, w) := e k
    ⟨n, if N ≤ n ∧ ∀ b ∈ F, w ≠ word b n then w else blank n, 0⟩

theorem omitted_subset {e : ℕ → ℕ × Word} (he : Surjective e)
    {F : Set A} (hf : F.Finite) (N : ℕ) : omitted (avoid A e N F) ⊆ F := by
  classical
  intro a ha
  by_contra h
  obtain ⟨n, hn, hb⟩ := fresh hf h N
  obtain ⟨k, hk⟩ := he (n, word a n)
  apply ha k
  simp only [Letter.tests, Space.coord, avoid, UniformFun.toFun_ofFun, hk]
  exact ite_eq_left ⟨hn, hb⟩

/-- A sequence of blanks at all the indicated levels. -/
def vacant (A : Set Branch) (e : ℕ → ℕ × Word) : Space A :=
  UniformFun.ofFun fun k ↦ ⟨(e k).1, blank (e k).1, 0⟩

theorem agreed (e : ℕ → ℕ × Word) (N : ℕ) (F : Set A) :
    Space.agree N F (vacant A e) (avoid A e N F) := by
  classical
  intro k
  obtain ⟨n, w, hk⟩ : ∃ n w, e k = (n, w) := ⟨_, _, rfl⟩
  simp only [Space.coord, vacant, avoid, UniformFun.toFun_ofFun, hk]
  split
  · next h =>
    refine ⟨rfl, fun hn ↦ (Nat.not_lt.mpr h.1 hn).elim, ?_⟩
    exact fun b hb ↦ iff_of_false (never _ _) (h.2 b hb)
  · exact Letter.agrees.refl _ _ _

/-- Every test can be forced to fail throughout a neighbourhood of this
point, but a dense family there can omit only finitely many tests at a time. -/
theorem vacant_closure {e : ℕ → ℕ × Word} (he : Surjective e) (A : Set Branch) :
    vacant A e ∈ closure {x : Space A | (omitted x).Finite} := by
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨N, F, hf, h⟩ := Space.basis.mp (ho.mem_nhds hu)
  exact ⟨_, h _ (agreed e N F), hf.subset (omitted_subset he hf N)⟩

end TopologyByExample.BranchBox
