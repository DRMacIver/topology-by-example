/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.Set.Countable
import Mathlib.Data.Nat.Pairing

/-!
# Countable data for the properness game

We follow Todorčević's side-condition argument as presented in T. Yorioka's
slides on killing S-spaces with a coherent Suslin tree. We record points,
relations on finite lists and codes of earlier countable records. Two
initial bits distinguish the three sorts of entry and the empty slot.
Pairing natural numbers then flattens a sequence of codes into one code.

This file was written by Codex (OpenAI GPT-6) working under the direction
of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.NoS

/-- A sequence of relations on finite lists of points. -/
public abbrev Code (I : Type) := ℕ → Set (List I)

/-- The three sorts of entries in a countable record. -/
public abbrev Datum (I : Type) := I ⊕ Set (List I) ⊕ Code I

variable {I : Type}

private def payload : Option (Datum I) → Code I
  | none => fun _ ↦ ∅
  | some (.inl i) => fun n ↦ if n = 0 then univ else if n = 1 then ∅ else {[i]}
  | some (.inr (.inl S)) => fun n ↦ if n = 0 then ∅ else if n = 1 then univ else S
  | some (.inr (.inr f)) => fun n ↦ if n = 0 then univ else if n = 1 then univ else f (n - 2)

private theorem payload_inj : Function.Injective (payload (I := I)) := by
  rintro (_ | (i | S | f)) (_ | (j | T | g)) h
  all_goals
    have h₀ := congrArg (fun c : Code I ↦ ([] : List I) ∈ c 0) h
    have h₁ := congrArg (fun c : Code I ↦ ([] : List I) ∈ c 1) h
    simp [payload] at h₀ h₁
  · rfl
  · simpa [payload] using congrFun h 2
  · simpa [payload] using congrFun h 2
  · have e : f = g := by
      funext n
      simpa [payload] using congrFun h (n + 2)
    rw [e]

private theorem rows_exist {A : Set (Datum I)} (h : A.Countable) :
    ∃ f : ℕ → Option (Datum I), ∀ x, x ∈ A ↔ some x ∈ range f := by
  have hs := (h.image (some : Datum I → Option (Datum I))).insert none
  obtain ⟨f, hf⟩ := hs.exists_eq_range (insert_nonempty _ _)
  exact ⟨f, fun x ↦ by rw [← hf]; simp⟩

private noncomputable def rows (A : Set (Datum I)) : ℕ → Option (Datum I) := by
  classical
  exact if h : A.Countable then (rows_exist h).choose else fun _ ↦ none

private theorem rows_spec {A : Set (Datum I)} (h : A.Countable) (x : Datum I) :
    x ∈ A ↔ some x ∈ range (rows A) := by
  rw [rows, dite_eq_left h]
  exact (rows_exist h).choose_spec x

/-- Code a countable record, returning an arbitrary code for an uncountable one. -/
public noncomputable def tag (A : Set (Datum I)) : Code I :=
  fun n ↦ payload (rows A (Nat.unpair n).1) (Nat.unpair n).2

/-- The code determines the entire record when the record is countable. -/
public theorem tag_inj {A B : Set (Datum I)} (ha : A.Countable) (hb : B.Countable)
    (e : tag A = tag B) : A = B := by
  have hr : rows A = rows B := by
    funext n
    apply payload_inj
    funext k
    simpa only [tag, Nat.unpair_pair] using congrFun e (Nat.pair n k)
  ext x
  rw [rows_spec ha x, rows_spec hb x, hr]

end TopologyByExample.NoS
