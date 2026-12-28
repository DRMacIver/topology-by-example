/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Fintype.Option
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.Finite
public import Mathlib.Data.Finset.Card

/-!
# Selecting blocks of prescribed size by an ultrafilter

This is a block variant of the argument of J. López-Abad and S. Todorcevic,
*Positional graphs and conditional structure of weakly null sequences*, §§4–5.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Positional


open Filter

variable {I : Type} (U : Ultrafilter I)

/-- An ordered pair from an iterated ultrafilter, its reversal, or a diagonal pair. -/
def pairs (m : Option Bool) : Ultrafilter (I × I) :=
  match m with
  | none => U.map fun x => (x, x)
  | some false => U.bind fun x => U.map fun y => (x, y)
  | some true => U.bind fun x => U.map fun y => (y, x)

/-- Either coordinate of a typical pair is typical. -/
theorem pair_coords (m : Option Bool) {P : I → Prop} (h : ∀ᶠ x in U.toFilter, P x) :
    ∀ᶠ x in (pairs U m).toFilter, P x.1 ∧ P x.2 := by
  match m with
  | none => exact h.and h
  | some false => exact h.mono fun _ hx => h.mono fun _ hy => ⟨hx, hy⟩
  | some true => exact h.mono fun _ hx => h.mono fun _ hy => ⟨hy, hx⟩

/-- A neighbourhood consists of all finite cliques of a large relation. -/
def blocks : Filter (Finset I) where
  sets := {s | ∃ R : I → I → Prop, (∀ m, ∀ᶠ p in (pairs U m).toFilter, R p.1 p.2) ∧
    ∀ A : Finset I, (∀ x ∈ A, ∀ y ∈ A, R x y) → A ∈ s}
  univ_sets := ⟨fun _ _ => True, fun _ => Eventually.of_forall fun _ => trivial,
    fun _ _ => trivial⟩
  sets_of_superset := by
    rintro _ _ ⟨R, h, k⟩ l
    exact ⟨R, h, fun A a => l (k A a)⟩
  inter_sets := by
    rintro _ _ ⟨R, h, k⟩ ⟨S, i, j⟩
    exact ⟨fun x y => R x y ∧ S x y, fun m => (h m).and (i m), fun A a =>
      ⟨k A fun x hx y hy => (a x hx y hy).1, j A fun x hx y hy => (a x hx y hy).2⟩⟩

/-- Lift large pair predicates to all pairs in the block. -/
theorem block_pairs {P : I → I → Prop} (h : ∀ m, ∀ᶠ x in (pairs U m).toFilter, P x.1 x.2) :
    ∀ᶠ A in blocks U, ∀ x ∈ A, ∀ y ∈ A, P x y :=
  ⟨P, h, fun _ k => k⟩

/-- Lift a large predicate to the whole block. -/
theorem block_all {P : I → Prop} (h : ∀ᶠ x in U.toFilter, P x) :
    ∀ᶠ A in blocks U, ∀ x ∈ A, P x :=
  ⟨fun x y => P x ∧ P y, fun m => pair_coords U m h, fun _ k x hx => (k x hx x hx).1⟩

/-- Freeness guarantees cliques of any desired cardinality. -/
theorem block_size (free : ∀ x, ∀ᶠ y in U.toFilter, y ≠ x) {P : Finset I → Prop}
    (h : ∀ᶠ A in blocks U, P A) (n : ℕ) : ∃ A : Finset I, A.card = n ∧ P A := by
  classical
  obtain ⟨R, hR, k⟩ := h
  have hd : ∀ᶠ x in U.toFilter, R x x := hR none
  have hf : ∀ᶠ x in U.toFilter, ∀ᶠ y in U.toFilter, R x y := hR (some false)
  have hg : ∀ᶠ x in U.toFilter, ∀ᶠ y in U.toFilter, R y x := hR (some true)
  have aux : ∃ A : Finset I, A.card = n ∧ (∀ x ∈ A, ∀ y ∈ A, R x y) ∧
      ∀ x ∈ A, ∀ᶠ y in U.toFilter, R x y ∧ R y x := by
    induction n with
    | zero => exact ⟨∅, by simp⟩
    | succ n ih =>
      obtain ⟨A, hn, ha, hb⟩ := ih
      have e : ∀ᶠ y in U.toFilter, ∀ x ∈ A, y ≠ x ∧ R x y ∧ R y x :=
        (eventually_all_finset A).2 fun x hx => (free x).and (hb x hx)
      obtain ⟨y, hy, hyy, h1, h2⟩ := (e.and (hd.and (hf.and hg))).exists
      have ny : y ∉ A := fun a => (hy y a).1 rfl
      refine ⟨insert y A, by rw [Finset.card_insert_of_notMem ny, hn], ?_, ?_⟩
      · simp only [Finset.forall_mem_insert]
        exact ⟨⟨hyy, fun x hx => (hy x hx).2.2⟩, fun x hx =>
          ⟨(hy x hx).2.1, ha x hx⟩⟩
      · simp only [Finset.forall_mem_insert]
        exact ⟨h1.and h2, hb⟩
  obtain ⟨A, hn, ha, _⟩ := aux
  exact ⟨A, hn, k A ha⟩

/-- On admissible triples the last two points and a natural number recover the first. -/
structure Paint (I : Type) where
  /-- Colour of a triple. -/
  f : I → I → I → ℕ
  /-- Domain on which decoding is guaranteed. -/
  ok : I → I → I → Prop
  /-- Uniqueness of the decoded point. -/
  decode : ∀ {a a' b c}, ok a b c → ok a' b c → f a b c = f a' b c → a = a'

variable (P : Paint I)

/-- Separation of minima and admissibility across three successive blocks. -/
def Good (A B C : Finset I) : Prop :=
  (∀ x ∈ A, ∀ b ∈ B, ∀ c ∈ C, P.ok x b c) ∧
  ∀ x ∈ A, ∀ y ∈ A, ∀ b ∈ B, ∀ d ∈ B, ∀ c ∈ C, ∀ e ∈ C,
    P.f x b c = P.f y d e → x = y

private theorem separate (free : ∀ x, ∀ᶠ y in U.toFilter, y ≠ x)
    (ok : ∀ᶠ x in U.toFilter, ∀ᶠ b in U.toFilter, ∀ᶠ c in U.toFilter, P.ok x b c)
    (V W : Ultrafilter (I × I))
    (i j : I × I → I)
    (hi : ∀ {p : I → Prop}, (∀ᶠ x in U.toFilter, p x) → ∀ᶠ b in V.toFilter, p (i b))
    (hj : ∀ {p : I → Prop}, (∀ᶠ x in U.toFilter, p x) → ∀ᶠ b in W.toFilter, p (j b))
    (g : I → I × I → I × I → ℕ) :
    ∀ᶠ x in U.toFilter, ∀ᶠ y in U.toFilter, ∀ᶠ b in V.toFilter, ∀ᶠ c in W.toFilter,
      ¬ P.f x (i b) (j c) = g y b c := by
  simp only [Ultrafilter.eventually_not]
  intro h
  obtain ⟨x, hx, ax⟩ := (h.and ok).exists
  obtain ⟨z, ⟨hz, az⟩, ne⟩ := ((h.and ok).and (free x)).exists
  obtain ⟨y, hy, hy'⟩ := (hx.and hz).exists
  obtain ⟨b, ⟨hb, hb'⟩, ab, ab'⟩ := ((hy.and hy').and (hi (ax.and az))).exists
  obtain ⟨c, ⟨hc, hc'⟩, ac, ac'⟩ := ((hb.and hb').and (hj (ab.and ab'))).exists
  exact ne (P.decode ac' ac (hc'.trans hc.symm))

private theorem typical_pairs (free : ∀ x, ∀ᶠ y in U.toFilter, y ≠ x)
    (ok : ∀ᶠ x in U.toFilter, ∀ᶠ b in U.toFilter, ∀ᶠ c in U.toFilter, P.ok x b c)
    (m n l : Option Bool) :
    ∀ᶠ x in (pairs U m).toFilter, ∀ᶠ b in (pairs U n).toFilter, ∀ᶠ c in (pairs U l).toFilter,
      P.f x.1 b.1 c.1 = P.f x.2 b.2 c.2 → x.1 = x.2 := by
  match m with
  | none =>
    change ∀ᶠ x in U.toFilter, ∀ᶠ b in (pairs U n).toFilter, ∀ᶠ c in (pairs U l).toFilter,
      P.f x b.1 c.1 = P.f x b.2 c.2 → x = x
    exact Eventually.of_forall fun x => Eventually.of_forall fun _ =>
      Eventually.of_forall fun _ _ => rfl
  | some false =>
    have h := separate U P free ok (pairs U n) (pairs U l) Prod.fst Prod.fst
      (fun h => (pair_coords U n h).mono fun _ a => a.1)
      (fun h => (pair_coords U l h).mono fun _ a => a.1)
      (fun y b c => P.f y b.2 c.2)
    exact h.mono fun _ a => a.mono fun _ b => b.mono fun _ c =>
      c.mono fun _ ne e => (ne e).elim
  | some true =>
    have h := separate U P free ok (pairs U n) (pairs U l) Prod.snd Prod.snd
      (fun h => (pair_coords U n h).mono fun _ a => a.2)
      (fun h => (pair_coords U l h).mono fun _ a => a.2)
      (fun y b c => P.f y b.1 c.1)
    exact h.mono fun _ a => a.mono fun _ b => b.mono fun _ c =>
      c.mono fun _ ne e => (ne e.symm).elim

/-- Three successive typical blocks satisfy the colour conditions. -/
theorem typical_good (free : ∀ x, ∀ᶠ y in U.toFilter, y ≠ x)
    (ok : ∀ᶠ x in U.toFilter, ∀ᶠ b in U.toFilter, ∀ᶠ c in U.toFilter, P.ok x b c) :
    ∀ᶠ A in blocks U, ∀ᶠ B in blocks U, ∀ᶠ C in blocks U, Good P A B C := by
  simp only [Good, eventually_and, eventually_all_finset]
  refine ⟨?_, ?_⟩
  · exact block_all U (ok.mono fun _ h => block_all U (h.mono fun _ a => block_all U a))
  · apply block_pairs U
    intro m
    have h : ∀ᶠ x in (pairs U m).toFilter, ∀ n, ∀ᶠ b in (pairs U n).toFilter, ∀ l,
        ∀ᶠ c in (pairs U l).toFilter, P.f x.1 b.1 c.1 = P.f x.2 b.2 c.2 → x.1 = x.2 := by
      simp only [eventually_all]
      exact typical_pairs U P free ok m
    exact h.mono fun _ a => block_pairs U fun n =>
      (a n).mono fun _ b => block_pairs U b

end TopologyByExample.OpenProblems.Resolved.Positional

