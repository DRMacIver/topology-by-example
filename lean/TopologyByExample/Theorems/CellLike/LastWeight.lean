/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Elimination

/-!
# Surjectivity at the last weight

In a total space with trivial positive cohomology, a top-filtration class
can be written as a sum of top-filtration representatives. This only
requires the second calculation at strictly smaller filtration indices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset
open scoped symmDiff

variable {I : Type*} {B E : SSet.{0}} {f : E ⟶ B} {n p : ℕ} {a : Co E}

/-- Trivial cohomology in all positive degrees. -/
def PositiveAcyclic (E : SSet.{0}) : Prop :=
  ∀ ⦃n : ℕ⦄ ⦃a : Co E⦄, Pure (n + 1) a → d a = 0 → ∃ b, Pure n b ∧ d b = a

theorem positiveAcyclic_iff :
    PositiveAcyclic E ↔ ∀ ⦃n : ℕ⦄ ⦃a : Co E⦄, Pure (n + 1) a → d a = 0 → cl a = 0 := by
  constructor
  · intro h n a ha hd
    obtain ⟨b, _, hb⟩ := h ha hd
    rw [← hb, cl_d]
  · intro h n a ha hd
    obtain ⟨b, hb⟩ := (cl_eq_zero_iff hd).mp (h ha hd)
    exact ⟨_, pure_part n b, by rw [← part_d, ← hb, ha.part_eq]⟩

namespace Resolution

variable (R : Resolution f I)

theorem level_add [DecidableEq I] {s t : Finset I} (hs : R.Level n p s) (ht : R.Level n p t) :
    R.Level n p (s ∆ t) := by
  intro i hi
  rcases mem_symmDiff.mp hi with h | h
  · exact hs i h.1
  · exact ht i h.1

theorem last_span_aux (h : R.Ready n (n + 1)) {p : ℕ} {a : Co E}
    (ha : Pure n a) (hw : W f p a) (hd : W f (n + 1) (d a)) :
    ∃ t, R.Level (n + 1) (n + 1) t ∧ EqF f (n + 1) n (d a) (R.combine t) := by
  classical
  by_cases hp : n ≤ p
  · refine ⟨∅, fun i hi ↦ False.elim (notMem_empty i hi), ?_⟩
    rw [combine_empty]
    exact EqF.of_boundary (hw.mono hp)
  obtain ⟨s, hs, hds, hs', u, _, hv, hv'⟩ := R.peel_high h (by omega) (by omega) ha hw hd
  obtain ⟨t, ht, ht'⟩ := R.differential_set s
  have hl : R.Level (n + 1) (n + 1) t := by
    intro i hi
    obtain ⟨j, hj, hsrc, rfl⟩ := (ht' i).mp hi
    have e := (R.degree hsrc).trans (congrArg Nat.succ (hs j hj).1)
    exact ⟨e, le_antisymm ((R.le _).trans e.le) (hs' j hj hsrc)⟩
  have he : W f (n + 1) (d (a + R.combine s + d u)) := by
    rw [map_add, map_add, d_d, add_zero]
    exact hd.add hds
  obtain ⟨v, hv₀, hv₁⟩ := last_span_aux h hv hv' he
  refine ⟨_, R.level_add hv₀ hl, ?_⟩
  rw [map_add, map_add, d_d, add_zero, ht] at hv₁
  have hz := hv₁.add (EqF.refl (R.combine t))
  rw [cancel_right, ← combine_add] at hz
  exact hz
termination_by n - p
decreasing_by omega

/-- Second-page spanning at the top of the next degree. -/
theorem last_span (h : R.Ready n (n + 1)) (hc : PositiveAcyclic E)
    (ha : Pure (n + 1) a) (hw : W f (n + 1) a) (hd : d a = 0) :
    ∃ t, R.Level (n + 1) (n + 1) t ∧ EqF f (n + 1) n a (R.combine t) := by
  obtain ⟨v, hv, rfl⟩ := hc ha hd
  exact R.last_span_aux h hv (W.base f _) hw

end Resolution

end TopologyByExample.CellLike
