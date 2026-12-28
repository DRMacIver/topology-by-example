/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConditionalBasesColour
public import TopologyByExample.OpenProblems.Resolved.ConditionalBasesTable

/-!
# Constructing special families on arbitrary subsequences

This is a block variant of the argument of J. López-Abad and S. Todorcevic,
*Positional graphs and conditional structure of weakly null sequences*, §§4–5.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Positional


open Filter Finset

variable {I : Type} {P : Paint I} {k : ℕ} {S : Finset (Block I)}

private theorem empty_special : Special P k ∅ := by
  constructor <;> simp

private theorem extend [DecidableEq I] (s : Special P k S)
    {X : Finset I} (size : X.card = 2 * radius (tag P k S) ^ 2)
    (apart : ∀ A ∈ S, Disjoint A.2 X)
    (good : ∀ A ∈ S, ∀ B ∈ S, A.1 < B.1 → Good P A.2 B.2 X) :
    Special P k (insert (tag P k S, X) S) := by
  let D : Block I := (tag P k S, X)
  have lt : ∀ A ∈ S, A.1 < D.1 := fun _ ha => lt_tag P k ha
  have before : earlier (insert D S) D.1 = S := by
    rw [earlier, filter_insert, ite_eq_right (lt_irrefl _), filter_true_of_mem lt]
  have same (A) (ha : A ∈ S) : earlier (insert D S) A.1 = earlier S A.1 := by
    rw [earlier, filter_insert, ite_eq_right (lt _ ha).not_gt]
    rfl
  change Special P k (insert D S)
  constructor
  · intro A ha B hb eq
    rcases mem_insert.mp ha with rfl | ha <;> rcases mem_insert.mp hb with rfl | hb
    · rfl
    · exact ((lt _ hb).ne eq.symm).elim
    · exact ((lt _ ha).ne eq).elim
    · exact s.unique ha hb eq
  · simp only [forall_mem_insert]
    exact ⟨⟨fun h => (h rfl).elim, fun A ha _ => (apart A ha).symm⟩,
      fun A ha => ⟨fun _ => apart A ha, s.apart A ha⟩⟩
  · simp only [forall_mem_insert]
    exact ⟨size, s.size⟩
  · simp only [forall_mem_insert]
    exact ⟨by rw [before], fun A ha => by rw [same A ha]; exact s.code _ ha⟩
  · intro A ha B hb C hc ab bc
    rcases mem_insert.mp hb with rfl | hb
    · rcases mem_insert.mp hc with rfl | hc
      · exact (bc.ne rfl).elim
      · exact ((lt _ hc).not_gt bc).elim
    rcases mem_insert.mp ha with rfl | ha
    · exact ((lt _ hb).not_gt ab).elim
    rcases mem_insert.mp hc with rfl | hc
    · exact good _ ha _ hb ab
    · exact s.triple _ ha _ hb _ hc ab bc

/-- Every point can be tested by a one-block family. -/
theorem single [Infinite I] (P : Paint I) (x : I) :
    ∃ A : Block I, x ∈ A.2 ∧ Special P 1 {A} := by
  classical
  let n := tag P 1 ∅
  have pos : 0 < radius n := Nat.pow_pos (Nat.factorial_pos _)
  obtain ⟨X, sub, size⟩ := Infinite.exists_superset_card_eq ({x} : Finset I) (2 * radius n ^ 2)
    (by rw [card_singleton]; exact Nat.mul_pos (by decide) (Nat.pow_pos pos))
  exact ⟨(n, X), sub (mem_singleton_self _), extend empty_special size (by simp) (by simp)⟩

private def Future (P : Paint I) (U : Ultrafilter I) (S : Finset (Block I)) : Prop :=
  (∀ A ∈ S, ∀ᶠ B in blocks U, ∀ᶠ C in blocks U, Good P A.2 B C) ∧
    ∀ A ∈ S, ∀ B ∈ S, A.1 < B.1 → ∀ᶠ C in blocks U, Good P A.2 B.2 C

/-- Any sequence carrying the typical triple condition supports arbitrarily long families. -/
theorem families {s : ℕ → I} {U : Ultrafilter I} (h : Ready P s U) (k : ℕ) :
    ∃ S : Finset (Block I), S.card = k ∧ Special P k S ∧
      ∀ A ∈ S, ∀ x ∈ A.2, x ∈ Set.range s := by
  classical
  have aux (n : ℕ) : ∃ S : Finset (Block I), S.card = n ∧ Special P k S ∧
      (∀ A ∈ S, ∀ x ∈ A.2, x ∈ Set.range s) ∧ Future P U S := by
    induction n with
    | zero => exact ⟨∅, rfl, empty_special, by simp, by simp [Future]⟩
    | succ n ih =>
      obtain ⟨S, card, hs, sub, one, two⟩ := ih
      have dis : ∀ᶠ X in blocks U, ∀ A ∈ S, Disjoint A.2 X := by
        apply (eventually_all_finset S).2
        intro A _
        have all : ∀ᶠ x in U.toFilter, ∀ y ∈ A.2, x ≠ y :=
          (eventually_all_finset _).2 fun y _ => h.1 y
        exact (block_all U all).mono fun _ p => disjoint_left.mpr fun _ hx hy =>
          p _ hy _ hx rfl
      have f1 : ∀ᶠ X in blocks U, ∀ A ∈ S, ∀ᶠ C in blocks U, Good P A.2 X C :=
        (eventually_all_finset _).2 one
      have f2 : ∀ᶠ X in blocks U, ∀ A ∈ S, ∀ B ∈ S, A.1 < B.1 → Good P A.2 B.2 X := by
        simp only [eventually_all_finset, eventually_all]
        exact two
      have all := (block_all U h.2.1).and
        (dis.and (f2.and (f1.and (typical_good U P h.1 h.2.2))))
      obtain ⟨X, size, xsub, sep, done, fut, start⟩ :=
        block_size U h.1 all (2 * radius (tag P k S) ^ 2)
      let D : Block I := (tag P k S, X)
      have lt : ∀ A ∈ S, A.1 < D.1 := fun _ ha => lt_tag P k ha
      have nd : D ∉ S := fun a => (lt _ a).false
      refine ⟨insert D S, by rw [card_insert_of_notMem nd, card], extend hs size sep done,
        ?_, ?_⟩
      · simp only [forall_mem_insert]
        exact ⟨xsub, sub⟩
      · simp only [Future, forall_mem_insert]
        exact ⟨⟨start, one⟩, ⟨fun l => l.false.elim,
          fun A ha l => ((lt A ha).not_gt l).elim⟩, fun A ha =>
            ⟨fun _ => fut A ha, two A ha⟩⟩
  obtain ⟨S, card, hs, sub, _⟩ := aux k
  exact ⟨S, card, hs, sub⟩

end TopologyByExample.OpenProblems.Resolved.Positional

