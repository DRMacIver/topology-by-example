/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.Approx
public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.Scott

/-!
# Extending `B` by chains and a top

For a family `σ : I → ℕ → ℕ × ℕ` of injective sequences of tops, `Ext σ` adds to `B` a chain
`chain i 0 < chain i 1 < ⋯` for each `i : I`, with `chain i n` below the tops `σ i n'` for
`n ≤ n'`, and a global top above everything. Both sober dcpos of the construction are of this
form. We show that `Ext σ` is a dcpo and describe its directed sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open Set BElt

/-- The underlying elements of the extensions of `B`. -/
inductive PElt (I : Type) : Type
  /-- The `n`-th element of the chain indexed by `i`. -/
  | chain (i : I) (n : ℕ)
  /-- An element of `B`. -/
  | base (b : BElt)
  /-- The global top. -/
  | top

/-- The extension of `B` by the chains of `σ` and a global top. -/
def Ext {I : Type} (_σ : I → ℕ → ℕ × ℕ) : Type := PElt I

namespace Ext

variable {I : Type} {σ : I → ℕ → ℕ × ℕ}

/-- The order of `Ext σ`. -/
def le (σ : I → ℕ → ℕ × ℕ) : Ext σ → Ext σ → Prop
  | .chain i n, .chain i' n' => i = i' ∧ n ≤ n'
  | .chain i n, .base b => ∃ n', n ≤ n' ∧ b = tp (σ i n')
  | .chain _ _, .top => True
  | .base b, .base b' => b ≤ b'
  | .base _, .top => True
  | .top, .top => True
  | _, _ => False

instance : LE (Ext σ) := ⟨le σ⟩

/-- The chain elements. -/
def chain (i : I) (n : ℕ) : Ext σ := PElt.chain i n
/-- The elements of `B`. -/
def base (b : BElt) : Ext σ := PElt.base b
/-- The global top. -/
def top : Ext σ := PElt.top

@[simp] theorem chain_le_chain {i i' : I} {n n' : ℕ} :
    (chain i n : Ext σ) ≤ chain i' n' ↔ i = i' ∧ n ≤ n' := Iff.rfl
@[simp] theorem chain_le_base {i : I} {n : ℕ} {b : BElt} :
    (chain i n : Ext σ) ≤ base b ↔ ∃ n', n ≤ n' ∧ b = tp (σ i n') := Iff.rfl
@[simp] theorem le_top (x : Ext σ) : x ≤ top := by
  cases x <;> exact trivial
@[simp] theorem base_le_base {b b' : BElt} : (base b : Ext σ) ≤ base b' ↔ b ≤ b' := Iff.rfl
@[simp] theorem not_base_le_chain {b : BElt} {i : I} {n : ℕ} : ¬ (base b : Ext σ) ≤ chain i n :=
  id
@[simp] theorem not_top_le_chain {i : I} {n : ℕ} : ¬ (top : Ext σ) ≤ chain i n := id
@[simp] theorem not_top_le_base {b : BElt} : ¬ (top : Ext σ) ≤ base b := id

/-- Every element of `Ext σ` is a chain element, an element of `B` or the global top. -/
theorem cases' (x : Ext σ) : (∃ i n, x = chain i n) ∨ (∃ b, x = base b) ∨ x = top := by
  cases x with
  | chain i n => exact Or.inl ⟨i, n, rfl⟩
  | base b => exact Or.inr (Or.inl ⟨b, rfl⟩)
  | top => exact Or.inr (Or.inr rfl)

/-- The inclusion of `B` in `Ext σ` is injective. -/
theorem base_injective : Function.Injective (base : BElt → Ext σ) := fun _ _ h ↦ by
  cases h; rfl

instance : PartialOrder (Ext σ) where
  le := le σ
  le_refl x := by
    cases x with
    | chain i n => exact ⟨rfl, le_rfl⟩
    | base b => exact le_refl b
    | top => trivial
  le_trans x y z hxy hyz := by
    change le σ x y at hxy
    change le σ y z at hyz
    cases x <;> cases y <;> cases z <;> simp only [le] at hxy hyz ⊢
    · exact ⟨hxy.1.trans hyz.1, hxy.2.trans hyz.2⟩
    · obtain ⟨rfl, h1⟩ := hxy
      obtain ⟨n', h2, rfl⟩ := hyz
      exact ⟨n', h1.trans h2, rfl⟩
    · obtain ⟨n', h1, rfl⟩ := hxy
      exact ⟨n', h1, (eq_of_top_le hyz)⟩
    · exact hxy.trans hyz
  le_antisymm x y hxy hyx := by
    change le σ x y at hxy
    change le σ y x at hyx
    cases x <;> cases y <;> simp only [le] at hxy hyx
    · obtain ⟨rfl, h1⟩ := hxy
      rw [le_antisymm h1 hyx.2]
    · rw [le_antisymm hxy hyx]
    · rfl

/-- `x` is the global top or a top of `B`. -/
def IsTopType (x : Ext σ) : Prop := x = top ∨ ∃ t, x = base (tp t)

/-- Above a top of `B` there are only that top and the global top. -/
theorem eq_of_base_tp_le {t : ℕ × ℕ} {x : Ext σ} (h : base (tp t) ≤ x) :
    x = base (tp t) ∨ x = top := by
  rcases cases' x with ⟨i, n, rfl⟩ | ⟨b, rfl⟩ | rfl
  · exact absurd h not_base_le_chain
  · exact Or.inl (congrArg base (eq_of_top_le (base_le_base.mp h)))
  · exact Or.inr rfl

/-- If a directed set contains a top of `B` and not the global top, that top is greatest. -/
theorem le_of_base_tp_mem {D : Set (Ext σ)} (hD : DirectedOn (· ≤ ·) D) (htop : top ∉ D)
    {t : ℕ × ℕ} (ht : base (tp t) ∈ D) {d : Ext σ} (hd : d ∈ D) : d ≤ base (tp t) := by
  obtain ⟨e, he, h1, h2⟩ := hD _ ht _ hd
  rcases eq_of_base_tp_le h1 with rfl | rfl
  · exact h2
  · exact absurd he htop

/-- The structure of a directed subset of `Ext σ` without a greatest element. -/
theorem classify {D : Set (Ext σ)} (hD : DirectedOn (· ≤ ·) D) (hne : D.Nonempty)
    (hng : ∀ g ∈ D, ∃ d ∈ D, ¬ d ≤ g) :
    (∃ i, (∀ d ∈ D, ∃ n, d = chain i n) ∧ ∀ N, ∃ n, N ≤ n ∧ chain i n ∈ D) ∨
      (∃ D' : Set BElt, D = base '' D' ∧ D'.Nonempty ∧ DirectedOn (· ≤ ·) D' ∧
        ∀ g ∈ D', ∃ d ∈ D', ¬ d ≤ g) := by
  have htop : top ∉ D := fun h ↦ by
    obtain ⟨d, hd, hnd⟩ := hng _ h
    exact hnd (le_top d)
  have hnotp : ∀ t, base (tp t) ∉ D := fun t h ↦ by
    obtain ⟨d, hd, hnd⟩ := hng _ h
    exact hnd (le_of_base_tp_mem hD htop h hd)
  obtain ⟨d0, hd0⟩ := hne
  rcases cases' d0 with ⟨i, n0, rfl⟩ | ⟨b0, rfl⟩ | rfl
  · have hall : ∀ d ∈ D, ∃ n, d = chain i n := by
      intro d hd
      obtain ⟨e, he, h1, h2⟩ := hD _ hd0 _ hd
      rcases cases' e with ⟨i', n', rfl⟩ | ⟨b, rfl⟩ | rfl
      · obtain ⟨rfl, -⟩ := h1
        rcases cases' d with ⟨i'', n'', rfl⟩ | ⟨b, rfl⟩ | rfl
        · obtain ⟨rfl, -⟩ := h2; exact ⟨n'', rfl⟩
        · exact absurd h2 not_base_le_chain
        · exact absurd h2 not_top_le_chain
      · obtain ⟨n', -, rfl⟩ := h1
        exact absurd he (hnotp _)
      · exact absurd he htop
    refine Or.inl ⟨i, hall, ?_⟩
    by_contra hb
    push Not at hb
    obtain ⟨K, hK⟩ := hb
    have hbdd : BddAbove {n | (chain i n : Ext σ) ∈ D} := ⟨K, fun k hk ↦ by
      by_contra h
      exact hK k (by simp only [not_le] at h; omega) hk⟩
    obtain ⟨g, hg, hgmax⟩ := hbdd.exists_isGreatest_of_nonempty ⟨n0, hd0⟩
    obtain ⟨d, hd, hnd⟩ := hng _ hg
    obtain ⟨k, rfl⟩ := hall d hd
    exact hnd ⟨rfl, hgmax hd⟩
  · have hall : ∀ d ∈ D, ∃ b, d = base b := by
      intro d hd
      obtain ⟨e, he, h1, h2⟩ := hD _ hd0 _ hd
      rcases cases' e with ⟨i', n', rfl⟩ | ⟨b, rfl⟩ | rfl
      · exact absurd h1 not_base_le_chain
      · rcases cases' d with ⟨i'', n'', rfl⟩ | ⟨b', rfl⟩ | rfl
        · obtain ⟨n', -, rfl⟩ := h2
          exact absurd he (hnotp _)
        · exact ⟨b', rfl⟩
        · exact absurd h2 not_top_le_base
      · exact absurd he htop
    refine Or.inr ⟨base ⁻¹' D, ?_, ⟨b0, hd0⟩, ?_, ?_⟩
    · ext x
      constructor
      · intro hx
        obtain ⟨b, rfl⟩ := hall x hx
        exact ⟨b, hx, rfl⟩
      · rintro ⟨b, hb, rfl⟩; exact hb
    · intro x hx y hy
      obtain ⟨e, he, h1, h2⟩ := hD _ hx _ hy
      obtain ⟨b, rfl⟩ := hall e he
      exact ⟨b, he, h1, h2⟩
    · intro g hg
      obtain ⟨d, hd, hnd⟩ := hng _ hg
      obtain ⟨b, rfl⟩ := hall d hd
      exact ⟨b, hd, hnd⟩
  · exact absurd hd0 htop

/-- The only upper bound of an unbounded part of a chain is the global top. -/
theorem eq_top_of_upperBounds_chain (hσ : ∀ i, Function.Injective (σ i)) {D : Set (Ext σ)}
    {i : I} (hunb : ∀ N, ∃ n, N ≤ n ∧ chain i n ∈ D)
    {u : Ext σ} (hu : u ∈ upperBounds D) : u = top := by
  rcases cases' u with ⟨i', N, rfl⟩ | ⟨b, rfl⟩ | rfl
  · obtain ⟨n, hn, hnD⟩ := hunb (N + 1)
    have := (hu hnD).2
    omega
  · obtain ⟨n1, -, hn1⟩ := hunb 0
    obtain ⟨n1', -, rfl⟩ := chain_le_base.mp (hu hn1)
    obtain ⟨n2, hn2, hn2D⟩ := hunb (n1' + 1)
    obtain ⟨n2', hn2', he⟩ := chain_le_base.mp (hu hn2D)
    have h := top_le_top.mp he.le
    have := hσ i (Prod.ext h.1 h.2)
    omega
  · rfl

/-- The least upper bound of the image in `Ext σ` of a nonempty subset of `B`. -/
theorem isLUB_base {D : Set BElt} (hne : D.Nonempty) {b : BElt} (h : IsLUB D b) :
    IsLUB (base '' D : Set (Ext σ)) (base b) := by
  refine ⟨?_, fun u hu ↦ ?_⟩
  · rintro _ ⟨d, hd, rfl⟩; exact base_le_base.mpr (h.1 hd)
  · obtain ⟨d0, hd0⟩ := hne
    rcases cases' u with ⟨i, n, rfl⟩ | ⟨b', rfl⟩ | rfl
    · exact absurd (hu ⟨d0, hd0, rfl⟩) not_base_le_chain
    · exact base_le_base.mpr (h.2 fun d hd ↦ base_le_base.mp (hu ⟨d, hd, rfl⟩))
    · exact le_top _

/-- A directed set whose least upper bound is not in it has no greatest element. -/
theorem noGreatest_of_isLUB {α : Type*} [PartialOrder α] {D : Set α} {x : α} (hx : IsLUB D x)
    (hxD : x ∉ D) : ∀ g ∈ D, ∃ d ∈ D, ¬ d ≤ g := by
  intro g hg
  by_contra h
  push Not at h
  exact hxD (le_antisymm (hx.2 h) (hx.1 hg) ▸ hg)

/-- The least upper bound of a directed set not containing it is the global top or a top of
`B`, and it is described by the structure of the directed set. -/
theorem lub_cases (hσ : ∀ i, Function.Injective (σ i)) {D : Set (Ext σ)}
    (hD : DirectedOn (· ≤ ·) D) (hne : D.Nonempty) {x : Ext σ} (hx : IsLUB D x) (hxD : x ∉ D) :
    (x = top ∧ ∃ i, (∀ d ∈ D, ∃ n, d = chain i n) ∧ ∀ N, ∃ n, N ≤ n ∧ chain i n ∈ D) ∨
      (∃ D' : Set BElt, ∃ t : ℕ × ℕ, D = base '' D' ∧ D'.Nonempty ∧ DirectedOn (· ≤ ·) D' ∧
        x = base (tp t) ∧ IsLUB D' (tp t) ∧ tp t ∉ D') := by
  rcases classify hD hne (noGreatest_of_isLUB hx hxD) with ⟨i, hall, hunb⟩ |
    ⟨D', rfl, hne', hD', hng'⟩
  · exact Or.inl ⟨eq_top_of_upperBounds_chain hσ hunb hx.1, i, hall, hunb⟩
  · obtain ⟨m, n, hnot, hle, hub⟩ := exists_top_of_noGreatest hD' hne' hng'
    have hlub : IsLUB D' (BElt.top m n) := ⟨hle, fun u hu ↦ (hub u hu).ge⟩
    have := (isLUB_base (σ := σ) hne' hlub).unique hx
    exact Or.inr ⟨D', (m, n), rfl, hne', hD', this.symm, hlub, hnot⟩

/-- A least upper bound of a directed set not attained in it is a top. -/
theorem lub_isTopType (hσ : ∀ i, Function.Injective (σ i)) {D : Set (Ext σ)}
    (hD : DirectedOn (· ≤ ·) D) (hne : D.Nonempty) {x : Ext σ} (hx : IsLUB D x) (hxD : x ∉ D) :
    IsTopType x := by
  rcases lub_cases hσ hD hne hx hxD with ⟨rfl, -⟩ | ⟨D', t, -, -, -, rfl, -⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨t, rfl⟩

end Ext

end TopologyByExample.OpenProblems.Solutions.TbeOp0221
