/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.UniversalGrid

/-!
# First countability by iterated ordinal dependencies

Encode a countable tree of ordinal coordinates in the support
of a point of a complete lattice. The two labels at rank a have
the same dependents. At height one the entry at any node is
unique when present.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Tower

open SequentialScott.Tokens
open Cardinal hiding univ

/-- Address the cells by finite words. -/
def path : Cell ≃ List ℕ :=
  (Denumerable.eqv Cell).trans (Denumerable.eqv _).symm

/-- Code an address and an entry by a single ordinal. -/
def code : Token OmegaOne ≃ OmegaOne := by
  apply Nonempty.some
  apply Cardinal.eq.mp
  rw [Token, mk_prod, lift_id, lift_id]
  exact mul_eq_right (aleph0_le_mk _)
    (mk_le_aleph0.trans (aleph0_le_mk _)) (mk_ne_zero _)

/-- Each rank has two distinct representatives. -/
def label : OmegaOne × Bool ≃ OmegaOne := by
  apply Nonempty.some
  apply Cardinal.eq.mp
  rw [mk_prod, lift_id, lift_id]
  exact mul_eq_left (aleph0_le_mk _)
    (mk_le_aleph0.trans (aleph0_le_mk _)) (mk_ne_zero _)

/-- Read an ordinal as an infinite binary word. -/
def word : OmegaOne ↪ (ℕ → Bool) := by
  apply Nonempty.some
  change #OmegaOne ≤ #(ℕ → Bool)
  simpa [OmegaOne, mk_arrow] using aleph_one_le_continuum.{0}

/-- Extend a path at its most recent end. -/
def child (c : Cell) (j : ℕ) := path.symm (j :: path c)

/-- List all earlier ordinals, ignoring the bit of this entry. -/
def next (a : OmegaOne) (j : ℕ) := CoverFamilies.letter (label.symm a).1 j

/-- Apply the same rule at every node. -/
def rule (z : OmegaOne) (j : ℕ) :=
  code (child (code.symm z).1 j, next (code.symm z).2 j)

theorem rule_code (c a j) : rule (code (c, a)) j = code (child c j, next a j) := by
  simp [rule]

/-- A bit is checked once the rational threshold is close enough to one. -/
def due (s : ℚ) : Set (Cell × ℕ) :=
  {q | 1 - s < 1 / ((Encodable.encode q : ℚ) + 1)}

theorem due_mono : Monotone due := by
  intro s t h q hq
  exact lt_of_le_of_lt (sub_le_sub_left h 1) hq

theorem due_finite {s : ℚ} (hs : s < 1) : (due s).Finite := by
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (sub_pos.mpr hs)
  refine ((finite_Iio k).preimage Encodable.encode_injective.injOn).subset fun q hq ↦ ?_
  change Encodable.encode q < k
  by_contra! h
  exact (lt_trans hk hq).not_ge (one_div_le_one_div_of_le
    (by positivity) (by exact_mod_cast Nat.add_le_add_right h 1))

theorem due_all (q : Cell × ℕ) : ∃ s : ℚ, 0 < s ∧ s < 1 ∧ q ∈ due s := by
  let r := 1 / ((Encodable.encode q : ℚ) + 1)
  have hr : 0 < r := by unfold r; positivity
  obtain ⟨s, hs, he⟩ := exists_between (max_lt zero_lt_one (sub_lt_self 1 hr))
  exact ⟨s, (max_lt_iff.mp hs).1, he, sub_lt_comm.mp (max_lt_iff.mp hs).2⟩

/-- The entries present at a node of the tree. -/
def entries (E : Set OmegaOne) (c : Cell) := {a | code (c, a) ∈ E}

/-- The finite agreements active at this height. -/
def Agrees (s : ℚ) (E : Set OmegaOne) : Prop :=
  ∀ q ∈ due s, ∀ a ∈ entries E q.1, ∀ b ∈ entries E q.1, word a q.2 = word b q.2

theorem Agrees.restrict {s t E F} (h : Agrees t F) (hst : s ≤ t) (he : E ⊆ F) :
    Agrees s E :=
  fun q hq a ha b hb ↦ h q (due_mono hst hq) a (he ha) b (he hb)

theorem Agrees.limit {s : ℚ} {ι : Type} (f : Ultrafilter ι) (E : ι → Set OmegaOne)
    (h : ∀ i, Agrees s (E i)) : Agrees s (limSet f E) := by
  intro q hq a ha b hb
  obtain ⟨i, hi, hi'⟩ :=
    ((show ∀ᶠ i in (f : Filter ι), a ∈ entries (E i) q.1 from ha).and
    (show ∀ᶠ i in (f : Filter ι), b ∈ entries (E i) q.1 from hb)).exists
  exact h i q hq a hi b hi'

/-- Retain a large set of profiles agreeing with one another on all due bits. -/
theorem Agrees.together {s : ℚ} (hs : s < 1) {ι : Type} (f : Ultrafilter ι)
    (E : ι → Set OmegaOne) (h : ∀ i, Agrees s (E i)) :
    ∃ I ∈ f, Agrees s (⋃ i ∈ I, E i) := by
  classical
  let good (q : Cell × ℕ) (b : Bool) (i : ι) :=
    ∀ a ∈ entries (E i) q.1, word a q.2 = b
  have pick (q) (hq : q ∈ due s) :
      ∃ b, ∀ᶠ i in (f : Filter ι), good q b i := by
    by_cases ht : ∀ᶠ i in (f : Filter ι), good q true i
    · exact ⟨true, ht⟩
    refine ⟨false, (Ultrafilter.eventually_not.mpr ht).mono fun i hi ↦ ?_⟩
    unfold good at hi
    push Not at hi
    obtain ⟨a, ha, he⟩ := hi
    exact fun b hb ↦ (h i q hq b hb a ha).trans (Bool.eq_false_iff.mpr he)
  choose! b hb using pick
  let I := {i | ∀ q ∈ due s, good q (b q) i}
  have hi : I ∈ (f : Filter ι) := (eventually_all_finite (due_finite hs)).mpr hb
  refine ⟨I, hi, fun q hq a ha d hd ↦ ?_⟩
  obtain ⟨i, hi, hai⟩ := mem_iUnion₂.mp (show code (q.1, a) ∈ ⋃ i ∈ I, E i from ha)
  obtain ⟨j, hj, hdj⟩ := mem_iUnion₂.mp (show code (q.1, d) ∈ ⋃ i ∈ I, E i from hd)
  exact (hi q hq a hai).trans (hj q hq d hdj).symm

end TopologyByExample.ScottGame.Tower
