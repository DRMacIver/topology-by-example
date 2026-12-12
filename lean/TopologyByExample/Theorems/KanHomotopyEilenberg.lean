/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KanHomotopyDeform

/-!
# Deformation into the Eilenberg subcomplex

Let `X` be a Kan complex with a vertex `x`, such that every vertex is joined to `x` by an edge
and every pointed `k`-simplex is null for `1 ≤ k < m`. Then there are homotopies of all simplices
of dimension at most `m`, compatible with faces, which end at the degenerate simplex at `x` in
dimensions less than `m` and are constant on the degenerate simplices at `x`
(`TopologyByExample.KanHomotopy.exists_isDeformation`). The ends of the homotopies of the
`m`-simplices are pointed simplices: this is the classical deformation of the `m`-skeleton into
the Eilenberg subcomplex of simplices whose `(m - 1)`-skeleton is at `x`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open CategoryTheory Simplicial SSet

namespace TopologyByExample.KanHomotopy

variable {X : SSet.{u}} (x : X _⦋0⦌)

/-- Homotopies of the simplices of dimension at most `m` deforming them into the Eilenberg
subcomplex. -/
structure IsDeformation (m : ℕ) (H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌) : Prop where
  zero (v : X _⦋0⦌) : fc 0 (H 0 v 0) = v
  level (l : ℕ) : l + 1 ≤ m → LevelGood (H l) (H (l + 1))
  end_ (l : ℕ) : l < m → ∀ τ, fc (l + 1) (H l τ l) = pt x l
  const (l j : ℕ) : H l (pt x l) j = pt x (l + 1)

/-- The homotopies of the vertices, extended by constant families. -/
def baseH (H₀ : X _⦋0⦌ → ℕ → X _⦋0 + 1⦌) : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌
  | 0 => H₀
  | l + 1 => fun _ _ ↦ pt x (l + 1 + 1)

/-- Replacing the homotopies of the `(L + 1)`-simplices. -/
def extendH (H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌) (L : ℕ)
    (N : X _⦋L + 1⦌ → ℕ → X _⦋L + 1 + 1⦌) : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌ :=
  fun l ↦ if h : l = L + 1 then (by subst h; exact N) else H l

lemma extendH_self (H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌) (L : ℕ)
    (N : X _⦋L + 1⦌ → ℕ → X _⦋L + 1 + 1⦌) : extendH H L N (L + 1) = N := by
  simp [extendH]

lemma extendH_of_ne (H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌) (L : ℕ)
    (N : X _⦋L + 1⦌ → ℕ → X _⦋L + 1 + 1⦌) {l : ℕ} (hl : l ≠ L + 1) :
    extendH H L N l = H l := by
  simp [extendH, hl]

variable [KanComplex X]

/-- Existence of the deformation into the Eilenberg subcomplex. -/
theorem exists_isDeformation (m : ℕ)
    (hconn : ∀ v : X _⦋0⦌, ∃ e : X _⦋0 + 1⦌, fc 0 e = v ∧ fc 1 e = pt x 0)
    (hnull : ∀ k, k + 1 < m → ∀ e : X.PtSimplex (k + 1) x, Nonempty (e.RelStruct₀ .const)) :
    ∃ H, IsDeformation x m H := by
  classical
  suffices ∀ L ≤ m, ∃ H : (l : ℕ) → X _⦋l⦌ → ℕ → X _⦋l + 1⦌,
      (∀ v, fc 0 (H 0 v 0) = v) ∧ (∀ l, l + 1 ≤ L → LevelGood (H l) (H (l + 1))) ∧
      (∀ l, l ≤ L → l < m → ∀ τ, fc (l + 1) (H l τ l) = pt x l) ∧
      (∀ l j, H l (pt x l) j = pt x (l + 1)) by
    obtain ⟨H, h₁, h₂, h₃, h₄⟩ := this m le_rfl
    exact ⟨H, h₁, h₂, fun l hl ↦ h₃ l hl.le hl, h₄⟩
  intro L hL
  induction L with
  | zero =>
    let H₀ : X _⦋0⦌ → ℕ → X _⦋0 + 1⦌ := fun v _ ↦
      if v = pt x 0 then pt x (0 + 1) else (hconn v).choose
    refine ⟨baseH x H₀, fun v ↦ ?_, fun l hl ↦ by omega, fun l hl _ v ↦ ?_, fun l j ↦ ?_⟩
    · simp only [baseH, H₀]
      split_ifs with h
      · simp [h]
      · exact (hconn v).choose_spec.1
    · obtain rfl : l = 0 := by omega
      simp only [baseH, H₀]
      split_ifs
      · simp
      · exact (hconn v).choose_spec.2
    · cases l <;> simp [baseH, H₀]
  | succ L ih =>
    obtain ⟨H, h₁, h₂, h₃, h₄⟩ := ih (by omega)
    have spec (τ : X _⦋L + 1⦌) : ∃ h : ℕ → X _⦋L + 1 + 1⦌, Ext (H L) τ (L + 1) h ∧
        (L + 1 < m → fc (L + 2) (h (L + 1)) = pt x (L + 1)) := by
      obtain ⟨h, hh⟩ : ∃ h : ℕ → X _⦋L + 1 + 1⦌, Ext (H L) τ (L + 1) h := by
        cases L with
        | zero => exact exists_ext_one h₁ τ
        | succ l => exact exists_ext (h₂ l le_rfl) τ
      by_cases hm : L + 1 < m
      · obtain ⟨h', hh', he⟩ := hh.fixEnd (h₃ L le_rfl (by omega)) (hnull L hm)
        exact ⟨h', hh', fun _ ↦ he⟩
      · exact ⟨h, hh, fun h ↦ absurd h hm⟩
    let N : X _⦋L + 1⦌ → ℕ → X _⦋L + 1 + 1⦌ := fun τ ↦
      if τ = pt x (L + 1) then fun _ ↦ pt x (L + 1 + 1) else (spec τ).choose
    have hN (τ : X _⦋L + 1⦌) : Ext (H L) τ (L + 1) (N τ) ∧
        (L + 1 < m → fc (L + 2) (N τ (L + 1)) = pt x (L + 1)) := by
      by_cases hτ : τ = pt x (L + 1)
      · subst hτ
        simp only [N, ↓reduceIte]
        exact ⟨Ext.pt (h₄ L) _, fun _ ↦ fc_pt x _⟩
      · simp only [N, hτ, ↓reduceIte]
        exact (spec τ).choose_spec
    refine ⟨extendH H L N, ?_, fun l hl ↦ ?_, fun l hl hlm τ ↦ ?_, fun l j ↦ ?_⟩
    · intro v
      rw [extendH_of_ne H L N (by omega)]
      exact h₁ v
    · rcases Nat.lt_or_ge l L with hl' | hl'
      · rw [extendH_of_ne H L N (by omega), extendH_of_ne H L N (by omega)]
        exact h₂ l (by omega)
      · obtain rfl : l = L := by omega
        rw [extendH_of_ne H l N (by omega), extendH_self]
        exact fun τ ↦ (hN τ).1
    · rcases Nat.lt_or_ge l (L + 1) with hl' | hl'
      · rw [extendH_of_ne H L N (by omega)]
        exact h₃ l (by omega) hlm τ
      · obtain rfl : l = L + 1 := by omega
        rw [extendH_self]
        exact (hN τ).2 hlm
    · by_cases hl : l = L + 1
      · subst hl
        rw [extendH_self]
        simp [N]
      · rw [extendH_of_ne H L N hl]
        exact h₄ l j

end TopologyByExample.KanHomotopy
