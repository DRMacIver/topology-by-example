/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PairedCubes.Build

/-!
# Convergence on bounded sets of rows

On the combinations of rows below a fixed ordinal, convergence is determined
by countably many coordinates. Therefore, in a counterexample to the
Fréchet–Urysohn property, every finite constraint has solutions with
arbitrarily high support.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.PairedCubes

open OrdinalCombinatorics

variable {R : Seeds} {A : I → Col} {G : I → Request} {a : I} {s : Bool}

/-- An old word vanishes on every later marker. -/
theorem test_mark_zero (R : Seeds) {v : Word} (hv : Below a v) {j : I} (hj : a ≤ j) :
    test (mark R j) v = 0 := by
  rw [test_eq (y := 0) ?_]
  · simp [test]
  · intro i hi
    simp [mark, (hv i hi).trans_le hj]

/-- Convergence below a stage together with vanishing on the new column
gives convergence on the full cube. -/
theorem converges (h : ∀ b, Stage R A b (G b) (A b)) {u : ℕ → Word}
    (hb : ∀ n, Below a (u n))
    (he : ∀ p : Coord, p.1 < a → ∀ᶠ n in atTop, read R A s (u n) p = 0)
    (hz : ∀ᶠ n in atTop, test (signed s (A a)) (u n) = 0) :
    Tendsto (read R A s ∘ u) atTop (𝓝 0) := by
  have hm (j : I) : ∀ᶠ n in atTop, test (mark R j) (u n) = 0 := by
    rcases lt_or_ge j a with hj | hj
    · exact he (j, false) hj
    · exact Eventually.of_forall fun n ↦ test_mark_zero R (hb n) hj
  refine tendsto_pi_nhds.mpr fun p ↦ tendsto_const_nhds.congr' ?_
  suffices h' : ∀ᶠ n in atTop, read R A s (u n) p = 0 from h'.mono fun _ hn ↦ hn.symm
  rcases p with ⟨j, _ | _⟩
  · exact hm j
  rcases lt_trichotomy j a with hj | rfl | hj
  · exact he (j, true) hj
  · exact hz.mono fun n hn ↦ (read_below R A s (hb n)).trans hn
  · have hx := ((h j).1 a hj).transfer s u hb hm hz
    exact hx.mono fun n hn ↦ (read_below R A s (a := j) (v := u n)
      fun i hi ↦ (hb n i hi).trans hj).trans hn

/-- A set of words meets all finite tests at zero. -/
def Adherent (R : Seeds) (A : I → Col) (s : Bool) (B : Set Word) : Prop :=
  ∀ F : Finset Coord, ∃ v ∈ B, ∀ p ∈ F, read R A s v p = 0

/-- A sequence of words in the given set is sent to a null sequence. -/
def Realized (R : Seeds) (A : I → Col) (s : Bool) (B : Set Word) : Prop :=
  ∃ u : ℕ → Word, (∀ n, u n ∈ B) ∧ Tendsto (read R A s ∘ u) atTop (𝓝 0)

/-- An adherent family with no such sequence must meet every finite test
using rows above any prescribed bound. -/
theorem high_support (h : ∀ b, Stage R A b (G b) (A b)) {B : Set Word}
    (ha : Adherent R A s B) (hn : ¬ Realized R A s B) (i : I) (F : Finset Coord) :
    ∃ v ∈ B, (∀ p ∈ F, read R A s v p = 0) ∧ ∃ j ∈ v.support, i < j := by
  classical
  by_contra hbad
  obtain ⟨a, hia⟩ := exists_bound_of_countable (countable_singleton i)
  have hi : i < a := hia (mem_singleton i)
  obtain ⟨L, -, hl⟩ := lists (countable_earlier a)
  choose u hu he using fun n ↦ ha (insert (a, true) (F ∪ L n))
  have hb (n : ℕ) : Below a (u n) := by
    intro j hj
    by_contra! hja
    exact hbad ⟨u n, hu n, fun p hp ↦ he n p (Finset.mem_insert_of_mem
      (Finset.mem_union_left _ hp)), j, hj, hi.trans_le hja⟩
  refine hn ⟨u, hu, converges h hb ?_ ?_⟩
  · intro p hp
    exact (hl p hp).mono fun n hpn ↦ he n p (Finset.mem_insert_of_mem
      (Finset.mem_union_right _ hpn))
  · refine Eventually.of_forall fun n ↦ ?_
    rw [← read_below R A s (hb n)]
    exact he n _ (Finset.mem_insert_self _ _)

end TopologyByExample.OpenProblems.Resolved.PairedCubes
