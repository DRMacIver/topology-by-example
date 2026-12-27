/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.PurePairs

/-!
# The poset uniformising all colourings of a ladder system

Let `E` be a set of countable limit ordinals and `L` a ladder system on `E`. A colouring gives
each `d ∈ E` a sequence of natural numbers. A condition is a countable set of triples `(f, y, k)`
such that for every colouring `f` the pairs `(y, k)` form a function on an initial segment of `ω₁`
which agrees with `f` at almost all points of the ladder of every `d ∈ E` below which it is
defined. The order is reverse inclusion.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel

/-- The triple saying that the function for the colouring `f` has the value `k` at `y`. -/
abbrev cell (f y k : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair f (ZFSet.pair y k)

/-- The triple saying that the `n`-th term of the sequence of `d` is `k`. -/
abbrev tri (d n k : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair (ZFSet.pair d n) k

/-- Triples of the first kind are equal if and only if their components are. -/
theorem cell_inj {f y k f' y' k' : ZFSet.{u}} :
    cell f y k = cell f' y' k' ↔ f = f' ∧ y = y' ∧ k = k' := by
  rw [cell, cell, ZFSet.pair_inj, ZFSet.pair_inj]

/-- Triples of the second kind are equal if and only if their components are. -/
theorem tri_inj {f y k f' y' k' : ZFSet.{u}} :
    tri f y k = tri f' y' k' ↔ f = f' ∧ y = y' ∧ k = k' := by
  rw [tri, tri, ZFSet.pair_inj, ZFSet.pair_inj, and_assoc]

/-- Partial colourings with indices in `w` and natural numbers as values. -/
structure Colour (w f : ZFSet.{u}) : Prop where
  /-- A colouring consists of triples. -/
  sub : ∀ z ∈ f, ∃ d ∈ w, ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, z = tri d n k
  /-- A colouring is a function. -/
  uniq : ∀ d ∈ w, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
    tri d n k ∈ f → tri d n k' ∈ f → k = k'

/-- The function for `f` is defined at `y`. -/
def Def (p f y : ZFSet.{u}) : Prop := ∃ k ∈ ZFSet.omega.{u}, cell f y k ∈ p

/-- The combinatorial properties of a condition. -/
structure Good (w E L p : ZFSet.{u}) : Prop where
  /-- A condition consists of triples. -/
  sub : ∀ t ∈ p, ∃ f c, t = ZFSet.pair f c ∧ Colour w f ∧
    ∃ y ∈ w, ∃ k ∈ ZFSet.omega.{u}, c = ZFSet.pair y k
  /-- For each colouring we have a function. -/
  uniq : ∀ f, ∀ y ∈ w, ∀ k ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
    cell f y k ∈ p → cell f y k' ∈ p → k = k'
  /-- The functions are defined on initial segments. -/
  down : ∀ f y k, cell f y k ∈ p → ∀ z ∈ y, Def p f z
  /-- The functions agree with the colouring at almost all points of the ladders. -/
  guess : ∀ f, ∀ d ∈ E, (∃ y ∈ d, Def p f y) → (∀ y ∈ d, Def p f y) →
    ∃ N ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ y ∈ d, tri d n y ∈ L →
      ∀ k ∈ ZFSet.omega.{u}, tri d n k ∈ f → cell f y k ∈ p

section Pure

open PureDelta0

/-- Being a triple of the second kind is a bounded property. -/
theorem pureDelta0_isTri (d n k z : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ z = tri (ρ d) (ρ n) (ρ k)) :=
  (bex_pair z ((isPair (d + 2) (n + 2) 1).and (eq 0 (k + 2)))).of_iff fun ρ ↦
    ⟨fun ⟨x, y, h, h₁, h₂⟩ ↦ by
      change x = _ at h₁
      change y = _ at h₂
      rw [h, h₁, h₂]; rfl, fun h ↦ ⟨_, _, h, rfl, rfl⟩⟩

/-- Being a triple of the first kind is a bounded property. -/
theorem pureDelta0_isCell (f y k z : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ z = cell (ρ f) (ρ y) (ρ k)) :=
  (bex_pair z ((isPair (y + 2) (k + 2) 0).and (eq 1 (f + 2)))).of_iff fun ρ ↦
    ⟨fun ⟨x, y, h, h₁, h₂⟩ ↦ by
      change y = _ at h₁
      change x = _ at h₂
      rw [h, h₁, h₂]; rfl, fun h ↦ ⟨_, _, h, rfl, rfl⟩⟩

/-- Membership of a triple of the second kind is a bounded property. -/
theorem pureDelta0_tri_mem (d n k p : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ tri (ρ d) (ρ n) (ρ k) ∈ ρ p) :=
  (bex p (pureDelta0_isTri (d + 1) (n + 1) (k + 1) 0)).of_iff fun ρ ↦
    ⟨fun ⟨_, h, he⟩ ↦ (show _ = tri (ρ d) (ρ n) (ρ k) from he) ▸ h, fun h ↦ ⟨_, h, rfl⟩⟩

/-- Membership of a triple of the first kind is a bounded property. -/
theorem pureDelta0_cell_mem (f y k p : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ cell (ρ f) (ρ y) (ρ k) ∈ ρ p) :=
  (bex p (pureDelta0_isCell (f + 1) (y + 1) (k + 1) 0)).of_iff fun ρ ↦
    ⟨fun ⟨_, h, he⟩ ↦ (show _ = cell (ρ f) (ρ y) (ρ k) from he) ▸ h, fun h ↦ ⟨_, h, rfl⟩⟩

/-- Being a colouring is a bounded property of the set, `w` and `ω`. -/
theorem pureDelta0_colour (W w f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    (∀ z ∈ ρ f, ∃ d ∈ ρ w, ∃ n ∈ ρ W, ∃ k ∈ ρ W, z = tri d n k) ∧
    ∀ d ∈ ρ w, ∀ n ∈ ρ W, ∀ k ∈ ρ W, ∀ k' ∈ ρ W, tri d n k ∈ ρ f → tri d n k' ∈ ρ f → k = k') :=
  (ball f (bex (w + 1) (bex (W + 2) (bex (W + 3) (pureDelta0_isTri 2 1 0 3))))).and
    (ball w (ball (W + 1) (ball (W + 2) (ball (W + 3) ((pureDelta0_tri_mem 3 2 1 (f + 4)).imp
      ((pureDelta0_tri_mem 3 2 0 (f + 4)).imp (eq 1 0)))))))

/-- The function for `f` being defined at `y` is a bounded property. -/
theorem pureDelta0_def (W p f y : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∃ k ∈ ρ W, cell (ρ f) (ρ y) k ∈ ρ p) :=
  bex W (pureDelta0_cell_mem (f + 1) (y + 1) 0 (p + 1))

/-- Being a condition is a bounded property of `ω`, `w`, `E`, `L` and the set. -/
theorem pureDelta0_good (W w E L p : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ W = ZFSet.omega ∧ Good (ρ w) (ρ E) (ρ L) (ρ p)) := by
  have h₁ := ball p (bex_pair 0 ((pureDelta0_colour (W + 3) (w + 3) 1).and
    (bex (w + 3) (bex (W + 4) (isPair 1 0 2)))))
  have h₂ := ball_pair_mem p (ball (w + 2) (ball (W + 3) (ball (W + 4)
    ((pureDelta0_cell_mem 4 2 1 (p + 5)).imp ((pureDelta0_cell_mem 4 2 0 (p + 5)).imp (eq 1 0))))))
  have h₃ := ball_pair_mem p (ball_pair 0 (ball 1 (pureDelta0_def (W + 5) (p + 5) 4 0)))
  have h₄ := ball_pair_mem p (ball (E + 2) ((ball 0 (pureDelta0_def (W + 4) (p + 4) 3 0)).imp
    (bex (W + 3) (ball (W + 4) ((subset 1 0).imp (ball 2 ((pureDelta0_tri_mem 3 1 0 (L + 6)).imp
      (ball (W + 6) ((pureDelta0_tri_mem 4 2 0 6).imp (pureDelta0_cell_mem 6 1 0 (p + 7)))))))))))
  refine ((isOmega W).and (h₁.and (h₂.and (h₃.and h₄)))).of_iff fun ρ ↦ and_congr_right fun hW ↦ ?_
  constructor
  · rintro ⟨h₁, h₂, h₃, h₄⟩
    simp only [envCons, hW] at h₁ h₂ h₃ h₄
    refine ⟨fun t ht ↦ ?_, fun f y hy k hk k' hk' h h' ↦ h₂ _ _ h y hy k hk k' hk' h h',
      fun f y k h ↦ h₃ _ _ h _ _ rfl, fun f d hd ⟨y, hy, k, hk, hc⟩ h ↦ h₄ _ _ hc d hd h⟩
    obtain ⟨f, c, h, hf, hc⟩ := h₁ t ht
    exact ⟨f, c, h, ⟨hf.1, hf.2⟩, hc⟩
  · intro h
    simp only [envCons, hW]
    refine ⟨fun t ht ↦ ?_, fun f c _ y hy k hk k' hk' ↦ h.uniq f y hy k hk k' hk',
      fun f c hc y k he ↦ h.down f y k (by subst he; exact hc), fun f c hc d hd ha ↦ ?_⟩
    · obtain ⟨f, c, h, hf, hc⟩ := h.sub t ht
      exact ⟨f, c, h, ⟨hf.sub, hf.uniq⟩, hc⟩
    · by_cases hd' : ∃ y, y ∈ d
      · obtain ⟨y, hy⟩ := hd'
        exact h.guess f d hd ⟨y, hy, ha y hy⟩ ha
      · exact ⟨∅, ZFSet.omega_zero, fun _ _ _ y hy ↦ (hd' ⟨y, hy⟩).elim⟩

end Pure

end TopologyByExample.Forcing.LadderPoset
