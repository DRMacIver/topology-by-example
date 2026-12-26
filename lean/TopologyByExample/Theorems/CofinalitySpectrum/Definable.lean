/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Decoding

/-!
# Definability of the two tests on actual words

Quantify over positions of the word in the product order. The word itself and comparisons
with element parameters are allowed in the expanded structure.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

universe v

namespace Language

variable {A : Type v} {X : A → Type u} {M : Language X} {a : A}

variable [∀ i, LinearOrder (X i)]

/-- Values of one coordinate over all positions with a prescribed value in another. -/
theorem fibre_definable (a : A) (w : M.W (M.quad a)) {f g : Entry (X a) → X a}
    (hf : Coord f) (hg : Coord g) (v : X a) :
    M.Definable a (g '' {r ∈ (M.unpack a w).used | f r = v}) := by
  let b := M.quad a
  have he : M.Expr [.point b, .point a] (.point b) (fun z ↦ M.read w z.1) :=
    .eval (.param (s := .word b) w) .var
  have h : M.Form [.point b, .point a] (fun z ↦ z.1 < M.len w ∧
      f ((M.unpack a w).read z.1) = v ∧ g ((M.unpack a w).read z.1) = z.2.1) :=
    .and (.lt .var (.length (.param (s := .word b) w)))
      (.and (.eq (decode_coord he hf) (.param (s := .point a) v))
        (.eq (decode_coord he hg) (.weak .var)))
  let S := {y : X a | ∃ i, i < M.len w ∧
    f ((M.unpack a w).read i) = v ∧ g ((M.unpack a w).read i) = y}
  have hs : M.Definable a S := .ex (.point b) h
  have eq : g '' {r ∈ (M.unpack a w).used | f r = v} = S := by
    ext y
    constructor
    · rintro ⟨r, ⟨⟨i, hi, rfl⟩, hv⟩, rfl⟩
      exact ⟨i, hi, hv, rfl⟩
    rintro ⟨i, hi, hv, rfl⟩
    exact ⟨_, ⟨⟨i, hi, rfl⟩, hv⟩, rfl⟩
  rw [eq]
  exact hs

private theorem positions (a : A) (w : M.W (M.quad a)) {Q}
    (hq : Comparison (X := X a) Q) :
    M.Definable (M.quad a) {c | c ≤ M.len w ∧ ∀ i j k, i < c → j < c → k < c →
      Q ((M.unpack a w).read i) ((M.unpack a w).read j) ((M.unpack a w).read k)} := by
  let b := M.quad a
  let p := Kind.point b
  let Γ := [p, p, p, p]
  have e₁ : M.Expr Γ p (fun z ↦ M.read w z.2.2.1) :=
    .eval (.param (s := .word b) w) (.weak (.weak .var))
  have e₂ : M.Expr Γ p (fun z ↦ M.read w z.2.1) :=
    .eval (.param (s := .word b) w) (.weak .var)
  have e₃ : M.Expr Γ p (fun z ↦ M.read w z.1) := .eval (.param (s := .word b) w) .var
  have lim : M.Expr Γ p (fun z ↦ z.2.2.2.1) := .weak (.weak (.weak .var))
  have h : M.Form Γ (fun z ↦ z.2.2.1 < z.2.2.2.1 → z.2.1 < z.2.2.2.1 → z.1 < z.2.2.2.1 →
      Q ((M.unpack a w).read z.2.2.1) ((M.unpack a w).read z.2.1) ((M.unpack a w).read z.1)) :=
    .imp (.lt (.weak (.weak .var)) lim) (.imp (.lt (.weak .var) lim)
      (.imp (.lt .var lim) (decode_comparison e₁ e₂ e₃ hq)))
  exact .and (.le .var (.length (.param (s := .word b) w))) (.all p (.all p (.all p h)))

/-- Prefix lengths satisfying a comparison test form a definable subset of the product order. -/
theorem test_definable (a : A) (w : M.W (M.quad a)) {P}
    (hp : Test (X := X a) P) :
    M.Definable (M.quad a) {c | c ≤ M.len w ∧ P ((M.unpack a w).trim c).used} := by
  obtain ⟨Q, hq, h⟩ := hp
  convert positions (M := M) a w hq using 1
  ext c
  simp only [mem_ofPred_eq, h]
  apply and_congr_right
  intro _
  constructor
  · exact fun hs i j k hi hj hk ↦ hs _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩ _ ⟨k, hk, rfl⟩
  rintro hs _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩ _ ⟨k, hk, rfl⟩
  exact hs i j k hi hj hk

end Language

end TopologyByExample.CofinalitySpectrum
