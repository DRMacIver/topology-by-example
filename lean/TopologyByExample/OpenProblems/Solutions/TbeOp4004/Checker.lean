/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Order.Monotone.Basic
public import Mathlib.Data.List.Basic

/-!
# A certified search for fixed-point-free monotone maps of a finite poset

A finite poset is coded by a list `es` of natural numbers and a Boolean relation `le` on `ℕ`. The
function `NoFpfExt le es order asg` runs a plain backtracking search: it assigns values to the
points of `order` one at a time, each value a point of `es` different from the point itself and
compatible with monotonicity against the assignments made so far (the list `asg`), and returns
`true` exactly when no complete assignment survives. `noFpfExt_sound` proves that a `true` answer
rules out every fixed-point-free monotone self-map extending `asg`, and `fixedPoint_of_noFpfExt`
transfers this to the subtype of a poset carved out by a coded subset. The search is meant to be
evaluated by the kernel (`decide +kernel`) on small concrete posets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4004

/-- Assigning the value `v` to the point `x` is compatible with monotonicity against every
assignment `(y, w)` in `asg`: `y ≤ x` forces `w ≤ v`, and `x ≤ y` forces `v ≤ w`. -/
def Consistent (le : ℕ → ℕ → Bool) (asg : List (ℕ × ℕ)) (x v : ℕ) : Bool :=
  asg.all fun p => (!le p.1 x || le p.2 v) && (!le x p.1 || le v p.2)

/-- `NoFpfExt le es order asg = true` when no assignment of values in `es` to the points of
`order`, each value different from its point and compatible with monotonicity (relative to `le`)
against `asg` and against each other, exists. -/
def NoFpfExt (le : ℕ → ℕ → Bool) (es : List ℕ) : List ℕ → List (ℕ × ℕ) → Bool
  | [], _ => false
  | x :: rest, asg =>
    es.all fun v => v == x || !Consistent le asg x v || NoFpfExt le es rest ((x, v) :: asg)

/-- Soundness of the search: if it answers `true`, every map `f` sending `es` into itself,
monotone on `es` for `le`, and agreeing with `asg`, has a fixed point in `es`. -/
theorem noFpfExt_sound (le : ℕ → ℕ → Bool) (es : List ℕ) (f : ℕ → ℕ)
    (hmaps : ∀ x ∈ es, f x ∈ es)
    (hmono : ∀ x ∈ es, ∀ y ∈ es, le x y = true → le (f x) (f y) = true) :
    ∀ (order : List ℕ) (asg : List (ℕ × ℕ)), NoFpfExt le es order asg = true →
      (∀ x ∈ order, x ∈ es) → (∀ p ∈ asg, p.1 ∈ es ∧ f p.1 = p.2) → ∃ x ∈ es, f x = x
  | [], _, h, _, _ => by simp [NoFpfExt] at h
  | x :: rest, asg, h, hord, hasg => by
    have hx : x ∈ es := hord x List.mem_cons_self
    have hv := List.all_eq_true.mp h (f x) (hmaps x hx)
    simp only [Bool.or_eq_true, beq_iff_eq, Bool.not_eq_true'] at hv
    rcases hv with (hv | hv) | hv
    · exact ⟨x, hx, hv⟩
    · have hc : Consistent le asg x (f x) = true := by
        refine List.all_eq_true.mpr fun p hp => ?_
        obtain ⟨hp1, hp2⟩ := hasg p hp
        simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true']
        rw [← hp2]
        constructor
        · cases h1 : le p.1 x
          · exact Or.inl rfl
          · exact Or.inr (hmono _ hp1 _ hx h1)
        · cases h1 : le x p.1
          · exact Or.inl rfl
          · exact Or.inr (hmono _ hx _ hp1 h1)
      rw [hc] at hv
      exact absurd hv (by decide)
    · refine noFpfExt_sound le es f hmaps hmono rest ((x, f x) :: asg) hv
        (fun y hy => hord y (List.mem_cons_of_mem _ hy)) ?_
      intro p hp
      rcases List.mem_cons.mp hp with rfl | hp
      · exact ⟨hx, rfl⟩
      · exact hasg p hp

/-- Transfer of the search to a subset of a poset. Let `code : X → ℕ` be injective, with `le`
reflecting the order, and let the list `es` list exactly the codes of the points of `S`. If the
search over `es` (in the order `es`) answers `true`, then every monotone self-map of the subtype
`↥S` has a fixed point. -/
theorem fixedPoint_of_noFpfExt {X : Type*} [PartialOrder X] (code : X → ℕ)
    (hcode : Injective code) (le : ℕ → ℕ → Bool)
    (hle : ∀ a b : X, a ≤ b ↔ le (code a) (code b) = true) (S : Set X) (es : List ℕ)
    (hes : ∀ n ∈ es, ∃ x ∈ S, code x = n) (hS : ∀ x ∈ S, code x ∈ es)
    (hchk : NoFpfExt le es es [] = true) (f : ↥S → ↥S) (hf : Monotone f) :
    ∃ x, f x = x := by
  classical
  let F : ℕ → ℕ := fun n =>
    if h : ∃ x : ↥S, code x = n then code (f (Classical.choose h)) else 0
  have hF : ∀ x : ↥S, F (code x) = code (f x) := by
    intro x
    have h : ∃ y : ↥S, code y = code x := ⟨x, rfl⟩
    have hy : Classical.choose h = x := Subtype.ext (hcode (Classical.choose_spec h))
    simp only [F, h, ↓reduceDIte, hy]
  have hpt : ∀ n ∈ es, ∃ x : ↥S, code x = n := by
    intro n hn
    obtain ⟨x, hx, rfl⟩ := hes n hn
    exact ⟨⟨x, hx⟩, rfl⟩
  obtain ⟨n, hn, hfix⟩ := noFpfExt_sound le es F
    (by
      intro n hn
      obtain ⟨x, rfl⟩ := hpt n hn
      rw [hF]
      exact hS _ (f x).property)
    (by
      intro n hn m hm hnm
      obtain ⟨x, rfl⟩ := hpt n hn
      obtain ⟨y, rfl⟩ := hpt m hm
      rw [hF, hF, ← hle]
      exact hf ((hle x y).mpr hnm))
    es [] hchk (fun _ h => h) (by simp)
  obtain ⟨x, rfl⟩ := hpt n hn
  rw [hF] at hfix
  exact ⟨x, Subtype.ext (hcode hfix)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4004
