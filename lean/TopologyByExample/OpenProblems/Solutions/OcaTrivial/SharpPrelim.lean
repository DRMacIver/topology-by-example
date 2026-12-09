/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.Basic

/-!
# Elementary facts about `delta` and `pref`

Basic lemmas used in the proofs of `OCA_T → OCA#` and of the selector dichotomy: the longest
common prefix `delta a b` of two distinct binary sequences is characterised by agreement below it
and disagreement at it; prefixes of equal length coincide exactly when the sequences agree below
that length; and a continuous map into a discrete space pulls back every set to an open set.

These are routine facts, not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-- Two `List.ofFn` prefixes of the same length agree iff the functions agree below it. -/
lemma ofFn_eq_ofFn_iff {α : Type*} {f g : ℕ → α} {n : ℕ} :
    (List.ofFn fun i : Fin n => f i) = (List.ofFn fun i : Fin n => g i) ↔
      ∀ i < n, f i = g i := by
  rw [List.ofFn_inj]
  constructor
  · intro h i hi
    exact congrFun h ⟨i, hi⟩
  · intro h
    funext i
    exact h i i.isLt

/-- Prefixes of equal length agree iff the sequences agree below that length. -/
lemma pref_eq_pref_iff {a b : ℕ → Bool} {n : ℕ} : pref a n = pref b n ↔ ∀ i < n, a i = b i :=
  ofFn_eq_ofFn_iff

/-- The prefix of length `n` has length `n`. -/
@[simp] lemma length_pref (a : ℕ → Bool) (n : ℕ) : (pref a n).length = n := by
  simp [pref]

/-- Two distinct sequences disagree at `delta a b` and agree below it. -/
lemma delta_spec {a b : ℕ → Bool} (h : a ≠ b) :
    a (delta a b) ≠ b (delta a b) ∧ ∀ i < delta a b, a i = b i := by
  classical
  have hex : ∃ n, a n ≠ b n := by
    by_contra hc
    push Not at hc
    exact h (funext hc)
  have hd : delta a b = Nat.find hex := by
    unfold delta
    rw [dite_eq_left_of_eq_true (eq_true hex)]
  rw [hd]
  exact ⟨Nat.find_spec hex, fun i hi => not_not.1 (Nat.find_min hex hi)⟩

/-- `delta a b` is the first index at which `a` and `b` differ. -/
lemma delta_eq_of {a b : ℕ → Bool} {d : ℕ} (hlt : ∀ i < d, a i = b i) (hd : a d ≠ b d) :
    delta a b = d := by
  have hab : a ≠ b := fun h => hd (h ▸ rfl)
  obtain ⟨h1, h2⟩ := delta_spec hab
  rcases lt_trichotomy (delta a b) d with h | h | h
  · exact absurd (hlt _ h) h1
  · exact h
  · exact absurd (h2 _ h) hd

/-- Agreement below `n` forces `n ≤ delta a b` for distinct sequences. -/
lemma le_delta {a b : ℕ → Bool} (hab : a ≠ b) {n : ℕ} (hn : ∀ i < n, a i = b i) :
    n ≤ delta a b := by
  by_contra hlt
  push Not at hlt
  exact (delta_spec hab).1 (hn _ hlt)

/-- `delta` is symmetric. -/
lemma delta_comm (a b : ℕ → Bool) : delta a b = delta b a := by
  by_cases hab : a = b
  · rw [hab]
  · obtain ⟨h1, h2⟩ := delta_spec hab
    exact (delta_eq_of (fun i hi => (h2 i hi).symm) (Ne.symm h1)).symm

/-- The meets `pref a (delta a b)` and `pref b (delta b a)` coincide. -/
lemma pref_delta_comm {a b : ℕ → Bool} (hab : a ≠ b) :
    pref b (delta b a) = pref a (delta a b) := by
  rw [delta_comm b a, pref_eq_pref_iff]
  exact fun i hi => ((delta_spec hab).2 i hi).symm

/-- Preimages under a continuous map into a discrete space are open. -/
lemma isOpen_setOf_of_discrete {Z α : Type*} [TopologicalSpace Z] [TopologicalSpace α]
    [DiscreteTopology α] {g : Z → α} (hg : Continuous g) (p : α → Prop) :
    IsOpen {z | p (g z)} :=
  hg.isOpen_preimage {a | p a} (isOpen_discrete _)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
