/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.SetDefinitions

/-!
# Atomic predicates of a record hierarchy

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

variable {L : Type} [LinearOrder L]

/-- Named labels are not set codes. Every other record has a level. -/
def Staged (t : Record L) : Prop := t.level ≠ ⊥

@[simp] theorem staged_make {a : L} {k : Tag} {l h} : Staged (Record.make a k l h) :=
  WithBot.coe_ne_bot

@[simp] theorem staged_mark {a : L} : Staged (Record.mark a) := WithBot.coe_ne_bot

@[simp] theorem not_staged_base {c : Label} : ¬ Staged (Record.base c : Record L) :=
  fun h ↦ h rfl

/-- Information assigned to a record by recursion on its level. -/
structure Cell (L : Type) [LinearOrder L] where
  /-- The predicate coded by this record. -/
  answer : List (Record L) → Prop
  /-- Its interpretation as a constructible set. -/
  value : ZFSet.{0}

/-- The table of queries and set values. -/
abbrev Table (L : Type) [LinearOrder L] := Record L → Cell L

/-- The syntax, universal predicate, and comparisons of set codes. -/
def atomic (f : Table L) : ℕ → List (Record L) → Prop
  | 0, v => Record.syntaxRel v
  | 1, t :: v => (f t).answer v
  | 2, [x, y] => (f x).value = (f y).value
  | 3, [x, y] => (f x).value ∈ (f y).value
  | 4, [t] => Staged t
  | _, _ => False

/-- A substructure of the hierarchy. -/
def view (f : Table L) (s : Set (Record L)) : Frame (Record L) :=
  ⟨s, atomic f, Record.base⟩

/-- The part strictly below the level a. -/
def prior (f : Table L) (a : L) : Frame (Record L) := view f (Iio (Record.mark a))

theorem prior_describes (f : Table L) (a : L) : Describes (prior f a) :=
  ⟨funext fun _ ↦ propext (by simp [prior, view, atomic]), rfl, fun _ ↦ Record.base_lt_mark _ _⟩

theorem atomic_agree {f g : Table L} {s : Set (Record L)}
    (h : ∀ t ∈ s, f t = g t) (i : ℕ) {v} (hv : Inside s v) :
    atomic f i v ↔ atomic g i v := by
  unfold atomic
  split <;> simp_all [Inside]

theorem eval_agree {f g : Table L} {s : Set (Record L)}
    (h : ∀ t ∈ s, f t = g t) (q : Query) {v} (hv : Inside s v) :
    q.eval (view f s) v ↔ q.eval (view g s) v := by
  induction q generalizing v with
  | relation i => simpa only [Query.eval, view] using atomic_agree h i hv
  | less | equal | name => simp [Query.eval, view]
  | subst l _ ih => simp only [Query.eval, ih (hv.select l)]
  | neg _ ih => simp only [Query.eval, ih hv]
  | conj _ _ ih ih' => simp only [Query.eval, ih hv, ih' hv]
  | any _ ih => simp only [Query.eval]; exact exists_congr fun i ↦ ih i hv
  | ex _ ih =>
    rw [Query.eval, Query.eval]
    exact exists_congr fun x ↦ and_congr_right fun hx ↦ ih (inside_cons.mpr ⟨hx, hv⟩)

end TopologyByExample.Approachability
