/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.List.Infix
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.List.Nodup
import Mathlib.Tactic

/-!
# Finite words carrying a required label

A coordinate has a set of active labels and at most one required label.
Use the one-point compactification of the nonempty words in distinct
active labels ending in the required label, if there is one. The point
at infinity displays just the required label. We store a word in reverse,
so extending it means adding a letter at the front of the list.

Tests for an initial word are supplemented by tests that its last letter
is displayed but this initial word is absent. These separate words with
the same required last letter. At infinity only one word is thereby
excluded. A natural number attached to the word allows a finite number
of these exclusions to be respected when the required label changes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.FilteredBase

/-- A nonempty tagged word, written from last letter to first. -/
@[ext]
structure Word (J : Type) where
  /-- A choice of copy. -/
  tag : ℕ
  /-- The final letter. -/
  last : J
  /-- The preceding letters, from right to left. -/
  prev : List J
  distinct : (last :: prev).Nodup

variable {J : Type}

/-- The list of letters, starting with the final one. -/
def Word.text (w : Word J) := w.last :: w.prev

/-- The active labels needed to use a word. -/
def Word.letters (w : Word J) : Set J := {a | a ∈ w.text}

theorem Word.last_mem (w : Word J) : w.last ∈ w.letters := List.mem_cons_self

theorem Word.finite (w : Word J) : w.letters.Finite := List.finite_toSet _

/-- The start, including the natural number, agrees. -/
def Word.Initial (v w : Word J) : Prop := v.tag = w.tag ∧ v.text <:+ w.text

theorem Word.initial_self (w : Word J) : w.Initial w := ⟨rfl, ⟨[], rfl⟩⟩

theorem Word.Initial.eq {v w : Word J} (h : v.Initial w) (he : v.last = w.last) : v = w := by
  rcases List.suffix_cons_iff.mp h.2 with e | e
  · exact Word.ext h.1 he (List.cons.inj e).2
  exact ((List.nodup_cons.mp w.distinct).1 (he ▸ e.mem v.last_mem)).elim

/-- A valid nonempty word at this coordinate. -/
def Legal (A : Set J) (d : Option J) (w : Word J) : Prop :=
  w.letters ⊆ A ∧ (d = none ∨ d = some w.last)

/-- The empty option denotes the point at infinity of this coordinate. -/
def Valid (A : Set J) (d : Option J) (u : Option (Word J)) : Prop :=
  ∀ w, u = some w → Legal A d w

/-- All the letters of a word, or just the required letter at infinity. -/
def visible (d : Option J) : Option (Word J) → Set J
  | none => {a | d = some a}
  | some w => w.letters

theorem visible_finite (d : Option J) (u : Option (Word J)) : (visible d u).Finite := by
  cases u with
  | none => exact (show {a | d = some a}.Subsingleton from
      fun _ ha _ hb ↦ Option.some.inj (ha.symm.trans hb)).finite
  | some w => exact w.finite

theorem required {A : Set J} {d : Option J} {u : Option (Word J)} (h : Valid A d u)
    {a : J} (ha : d = some a) : a ∈ visible d u := by
  cases u with
  | none => exact ha
  | some w =>
    rcases (h w rfl).2 with e | e
    · simp [ha] at e
    exact (Option.some.inj (e.symm.trans ha)) ▸ w.last_mem

/-- Tests on a single coordinate. Exact tests are used only on the open set
where there is no required last letter. -/
inductive Probe (J : Type)
  | see (a : J)
  | initial (w : Word J)
  | skip (w : Word J)
  | exactWord (w : Word J)
  | exceptWord (w : Word J)

/-- Letters mentioned in a test must all be active. -/
def Probe.names : Probe J → Set J
  | .see a => {a}
  | .initial w | .skip w | .exactWord w | .exceptWord w => w.letters

theorem Probe.finite (p : Probe J) : p.names.Finite := by
  cases p
  · exact finite_singleton _
  all_goals exact Word.finite _

/-- Tag needed by a test, with zero for a single-letter query. -/
def Probe.tag : Probe J → ℕ
  | .see _ => 0
  | .initial w | .skip w | .exactWord w | .exceptWord w => w.tag

/-- Initial words are read only at nonempty words. -/
def starts (v : Word J) (u : Option (Word J)) : Prop :=
  ∃ w, u = some w ∧ v.Initial w

theorem starts_some {v w : Word J} : starts v (some w) ↔ v.Initial w := by
  simp [starts]

/-- The test made after checking that all its letters are active. -/
def Probe.Holds (d : Option J) (u : Option (Word J)) : Probe J → Prop
  | .see a => a ∈ visible d u
  | .initial v => starts v u
  | .skip v => v.last ∈ visible d u ∧ ¬ starts v u
  | .exactWord v => d = none ∧ u = some v
  | .exceptWord v => d = none ∧ u ≠ some v

theorem extend {w : Word J} {A : Set J} {d : Option J}
    (ha : w.letters ⊆ A) (hd : ∀ a, d = some a → a ∈ A)
    (hnew : ∀ a ∈ w.letters, a ≠ w.last → d ≠ some a) :
    ∃ t, Legal A d t ∧ t.tag = w.tag ∧
      ∀ p : Probe J, p.Holds (some w.last) (some w) → p.Holds d (some t) := by
  have same (hl : Legal A d w) :
      ∃ t, Legal A d t ∧ t.tag = w.tag ∧
        ∀ p : Probe J, p.Holds (some w.last) (some w) → p.Holds d (some t) := by
    refine ⟨w, hl, rfl, ?_⟩
    rintro (a | v | v | v | v) hp
    · exact hp
    · exact hp
    · exact hp
    · cases hp.1
    cases hp.1
  cases d with
  | none => exact same ⟨ha, Or.inl rfl⟩
  | some b =>
    by_cases hb : b = w.last
    · exact same ⟨ha, Or.inr (congrArg some hb)⟩
    have hn : b ∉ w.letters := fun h ↦ hnew _ h hb rfl
    let t : Word J := ⟨w.tag, b, w.text, List.nodup_cons.mpr ⟨hn, w.distinct⟩⟩
    have sub : w.letters ⊆ t.letters := fun a h ↦ List.mem_cons_of_mem _ h
    have ht : t.letters ⊆ A := by
      intro a h
      rcases List.mem_cons.mp h with rfl | he
      · exact hd _ rfl
      exact ha he
    refine ⟨t, ⟨ht, Or.inr rfl⟩, rfl, ?_⟩
    rintro (a | v | v | v | v) hp
    · exact sub hp
    · obtain ⟨he, hs⟩ := starts_some.mp hp
      exact starts_some.mpr ⟨he, hs.trans (List.suffix_cons _ _)⟩
    · refine ⟨sub hp.1, fun h ↦ ?_⟩
      obtain ⟨he, hs⟩ := starts_some.mp h
      rcases List.suffix_cons_iff.mp hs with e | e
      · have hv : v.last = b := (List.cons.inj e).1
        exact hn (hv ▸ (show v.last ∈ w.letters from hp.1))
      exact hp.2 (starts_some.mpr ⟨he, e⟩)
    · cases hp.1
    cases hp.1

/-- With a sufficiently large tag, every finite list of successful tests can
be preserved under a change of the required letter. -/
theorem lift_tests {A C : Set J} {d e : Option J} {u : Option (Word J)}
    (h : Valid A d u) (he : ∀ a, e = some a → a ∈ C)
    (he' : d = none → e = none)
    (hv : ∀ a ∈ visible d u, a ∈ C ∧ (d ≠ some a → e ≠ some a)) (N : ℕ) :
    ∃ v, Valid C e v ∧ ∀ p : Probe J, p.tag < N → p.Holds d u → p.Holds e v := by
  rcases d with _ | a
  · have e0 := he' rfl
    subst e
    refine ⟨u, fun w hw ↦ ?_, fun _ _ hp ↦ hp⟩
    subst u
    exact ⟨fun b hb ↦ (hv b hb).1, Or.inl rfl⟩
  rcases u with _ | w
  · let w : Word J := ⟨N, a, [], by simp⟩
    have hc : w.letters ⊆ C := by
      simpa [w, Word.letters, Word.text] using (hv a rfl).1
    obtain ⟨t, ht, -, hg⟩ := extend hc he (by simp [w, Word.letters, Word.text])
    refine ⟨some t, fun z hz ↦ Option.some.inj hz ▸ ht, fun p hp hq ↦ hg p ?_⟩
    cases p with
    | see b =>
      have hab : a = b := Option.some.inj hq
      exact hab ▸ w.last_mem
    | initial v => obtain ⟨_, e, -⟩ := hq; cases e
    | skip v =>
      have hav : a = v.last := Option.some.inj hq.1
      refine ⟨hav ▸ w.last_mem, fun hs ↦ ?_⟩
      exact (show v.tag < N from hp).ne (starts_some.mp hs).1
    | exactWord _ | exceptWord _ => cases hq.1
  have eq : a = w.last := Option.some.inj ((h w rfl).2.resolve_left (by simp))
  subst a
  obtain ⟨t, ht, -, hg⟩ := extend (w := w) (fun b hb ↦ (hv b hb).1) he
    (fun b hb hne ↦ (hv b hb).2 (fun e ↦ hne (Option.some.inj e).symm))
  exact ⟨some t, fun z hz ↦ Option.some.inj hz ▸ ht, fun p _ ↦ hg p⟩

end TopologyByExample.OpenProblems.Resolved.FilteredBase
