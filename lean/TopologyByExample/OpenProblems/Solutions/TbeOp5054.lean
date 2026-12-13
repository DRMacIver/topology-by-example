/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import Mathlib.Order.Prod.Lex.Basic
public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms

/-!
# TBE-OP-5054: a connected `T₀` space with infinitely many orbits and no HFPP

We prove `HomeomorphismGroupsRowMUA3x041NotFinitelyManyOrbitsAndNotHomeomorphismFixHF6291A`:
there exists a connected `T₀` space with infinitely many homeomorphism orbits that fails the
homeomorphism fixed-point property.

Witness: `Topology.WithUpperSet (ℕ ×ₗ ℤ)`, the Alexandrov upper-set topology on the
lexicographic product `ℕ ×ₗ ℤ`. Because `ℕ ×ₗ ℤ` is linearly ordered, any two nonempty open
(upper) sets meet at the maximum of two witnesses, so the space is connected (and `T₀`). The
order automorphism `(n, k) ↦ (n, k + 1)` is a fixed-point-free homeomorphism. Any
autohomeomorphism is an order isomorphism of `ℕ ×ₗ ℤ`, hence preserves the relation "the closed
interval between `x` and `y` is finite", which holds iff `x` and `y` share the same `ℕ`-coordinate;
the induced order automorphism of `ℕ` is the identity, so every homeomorphism preserves the
`ℕ`-coordinate and there are infinitely many orbits.

Standard construction; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function
open TopologyByExample TopologyByExample.HomeoGroups
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5054

private abbrev Sp : Type := WithUpperSet (ℕ ×ₗ ℤ)

private theorem preconnected : PreconnectedSpace Sp :=
  (preconnectedSpace_iff_clopen (α := Sp)).2 fun U hU ↦ by
    by_cases hU' : U.Nonempty
    · right
      by_contra hne
      obtain ⟨x, hx⟩ := hU'
      obtain ⟨y, hy⟩ := Set.nonempty_compl.2 hne
      have hUo : IsUpperSet U := (IsUpperSet.isOpen_iff_isUpperSet (α := Sp)).1 hU.isOpen
      have hCo : IsUpperSet Uᶜ :=
        (IsUpperSet.isOpen_iff_isUpperSet (α := Sp)).1 hU.isClosed.isOpen_compl
      exact hCo (le_max_right x y) hy (hUo (le_max_left x y) hx)
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.1 hU')

private def orderIsoOfHomeo (h : Sp ≃ₜ Sp) : (ℕ ×ₗ ℤ) ≃o (ℕ ×ₗ ℤ) where
  toEquiv := (WithUpperSet.ofUpperSet.symm.trans h.toEquiv).trans WithUpperSet.ofUpperSet
  map_rel_iff' := by
    intro a b
    have hmono : ∀ (g : Sp ≃ₜ Sp) (x y : Sp), x ≤ y → g x ≤ g y := fun g x y hxy ↦
      IsUpperSet.specializes_iff_le.mp ((IsUpperSet.specializes_iff_le.mpr hxy).map g.continuous)
    constructor
    · intro hab
      have h1 : WithUpperSet.ofUpperSet.symm a ≤ WithUpperSet.ofUpperSet.symm b := by
        simpa using hmono h.symm (h (WithUpperSet.ofUpperSet.symm a))
          (h (WithUpperSet.ofUpperSet.symm b)) hab
      exact h1
    · intro hab
      exact hmono h (WithUpperSet.toUpperSet a) (WithUpperSet.toUpperSet b) hab

private theorem finite_Icc_iff (x y : ℕ ×ₗ ℤ) :
    (Icc (min x y) (max x y)).Finite ↔ (ofLex x).1 = (ofLex y).1 := by
  have aux : ∀ a b : ℕ ×ₗ ℤ, a ≤ b → ((Icc a b).Finite ↔ (ofLex a).1 = (ofLex b).1) := by
    intro a b hab
    constructor
    · intro hfin
      by_contra hne
      have hlt : (ofLex a).1 < (ofLex b).1 := by
        rcases Prod.Lex.le_iff.1 hab with h1 | ⟨h1, _⟩
        · exact h1
        · exact absurd h1 hne
      let f : ℕ → ℕ ×ₗ ℤ := fun k ↦ toLex ((ofLex a).1, (ofLex a).2 + (k : ℤ))
      have hinj : Injective f := fun k₁ k₂ hk ↦ by
        have := congrArg (fun p : ℕ ×ₗ ℤ ↦ (ofLex p).2) hk
        dsimp [f] at this
        omega
      have hsub : range f ⊆ Icc a b := by
        rintro _ ⟨k, rfl⟩
        refine ⟨?_, ?_⟩
        · exact Prod.Lex.le_iff.2 (Or.inr ⟨rfl, by dsimp [f]; omega⟩)
        · exact Prod.Lex.le_iff.2 (Or.inl hlt)
      exact Set.infinite_range_of_injective hinj (hfin.subset hsub)
    · intro heq
      have hsub : Icc a b ⊆
          (fun z : ℤ ↦ toLex ((ofLex a).1, z)) '' Icc (ofLex a).2 (ofLex b).2 := by
        intro z ⟨haz, hzb⟩
        have hz1 : (ofLex z).1 = (ofLex a).1 := by
          have h1 : (ofLex a).1 ≤ (ofLex z).1 := by
            rcases Prod.Lex.le_iff.1 haz with h | ⟨h, _⟩ <;> omega
          have h2 : (ofLex z).1 ≤ (ofLex b).1 := by
            rcases Prod.Lex.le_iff.1 hzb with h | ⟨h, _⟩ <;> omega
          omega
        refine ⟨(ofLex z).2, ⟨?_, ?_⟩, ?_⟩
        · rcases Prod.Lex.le_iff.1 haz with h | ⟨_, h⟩
          · omega
          · exact h
        · rcases Prod.Lex.le_iff.1 hzb with h | ⟨_, h⟩
          · omega
          · exact h
        · apply ofLex.injective
          exact Prod.ext hz1.symm rfl
      exact ((Set.finite_Icc (ofLex a).2 (ofLex b).2).image _).subset hsub
  rcases le_total x y with hxy | hyx
  · rw [min_eq_left hxy, max_eq_right hxy]
    exact aux x y hxy
  · rw [min_eq_right hyx, max_eq_left hyx, eq_comm]
    exact aux y x hyx

private theorem fst_eq_of_homeo (h : Sp ≃ₜ Sp) (x : Sp) :
    (ofLex (WithUpperSet.ofUpperSet (h x))).1 = (ofLex (WithUpperSet.ofUpperSet x)).1 := by
  let e := orderIsoOfHomeo h
  have hsame : ∀ a b : ℕ ×ₗ ℤ, (ofLex (e a)).1 = (ofLex (e b)).1 ↔ (ofLex a).1 = (ofLex b).1 := by
    intro a b
    rw [← finite_Icc_iff, ← finite_Icc_iff]
    have himg : e '' Icc (min a b) (max a b) = Icc (min (e a) (e b)) (max (e a) (e b)) := by
      have hmin : e (min a b) = min (e a) (e b) := by
        rcases le_total a b with h | h
        · rw [min_eq_left h, min_eq_left (e.monotone h)]
        · rw [min_eq_right h, min_eq_right (e.monotone h)]
      have hmax : e (max a b) = max (e a) (e b) := by
        rcases le_total a b with h | h
        · rw [max_eq_right h, max_eq_right (e.monotone h)]
        · rw [max_eq_left h, max_eq_left (e.monotone h)]
      rw [← hmin, ← hmax]
      ext z
      simp only [mem_image, mem_Icc]
      constructor
      · rintro ⟨w, ⟨hw1, hw2⟩, rfl⟩
        exact ⟨e.monotone hw1, e.monotone hw2⟩
      · rintro ⟨hz1, hz2⟩
        exact ⟨e.symm z, ⟨by simpa using e.symm.monotone hz1, by simpa using e.symm.monotone hz2⟩,
          e.apply_symm_apply z⟩
    rw [← himg]
    exact Set.finite_image_iff e.injective.injOn
  let f : ℕ → ℕ := fun n ↦ (ofLex (e (toLex (n, 0)))).1
  let g : ℕ → ℕ := fun n ↦ (ofLex (e.symm (toLex (n, 0)))).1
  have hf_mono : StrictMono f := by
    intro m n hmn
    have hlt : e (toLex (m, 0)) < e (toLex (n, 0)) :=
      e.strictMono (Prod.Lex.lt_iff.2 (Or.inl hmn))
    have hle : f m ≤ f n := by
      dsimp only [f]
      rcases Prod.Lex.lt_iff.1 hlt with h | ⟨h, _⟩ <;> omega
    have hne : f m ≠ f n := fun heq ↦ hmn.ne ((hsame _ _).1 heq)
    omega
  have hg_mono : StrictMono g := by
    intro m n hmn
    have hlt : e.symm (toLex (m, 0)) < e.symm (toLex (n, 0)) :=
      e.symm.strictMono (Prod.Lex.lt_iff.2 (Or.inl hmn))
    have hle : g m ≤ g n := by
      dsimp only [g]
      rcases Prod.Lex.lt_iff.1 hlt with h | ⟨h, _⟩ <;> omega
    have hne : g m ≠ g n := by
      intro heq
      have := (hsame (e.symm (toLex (m, 0))) (e.symm (toLex (n, 0)))).2 heq
      simp only [OrderIso.apply_symm_apply, ofLex_toLex] at this
      exact hmn.ne this
    omega
  have hgf : ∀ n, g (f n) = n := by
    intro n
    have h1 : (ofLex (e (toLex (n, 0)))).1 = (ofLex (e (e.symm (toLex (f n, 0))))).1 := by
      rw [e.apply_symm_apply]; rfl
    exact ((hsame (toLex (n, 0)) (e.symm (toLex (f n, 0)))).1 h1).symm
  have hf_id : ∀ n, f n = n := fun n ↦ by
    have h1 : n ≤ f n := hf_mono.id_le n
    have h2 : f n ≤ g (f n) := hg_mono.id_le (f n)
    rw [hgf] at h2
    omega
  set a := WithUpperSet.ofUpperSet x
  have hblk : (ofLex a).1 = (ofLex (toLex ((ofLex a).1, 0))).1 := rfl
  have hres := (hsame a (toLex ((ofLex a).1, 0))).2 hblk
  have hres' : (ofLex (WithUpperSet.ofUpperSet (h x))).1 = f (ofLex a).1 := by
    simpa [e, f, orderIsoOfHomeo, a] using hres
  rw [hres', hf_id]

private theorem not_finitelyManyOrbits : ¬FinitelyManyOrbitsSpace Sp := by
  intro ⟨hfin⟩
  let q : Quotient (homeoOrbitSetoid Sp) → ℕ :=
    Quotient.lift (fun x : Sp ↦ (ofLex (WithUpperSet.ofUpperSet x)).1)
      (fun x y ⟨h, hxy⟩ ↦ by rw [← hxy, fst_eq_of_homeo])
  have hsurj : Surjective q := fun n ↦ ⟨Quotient.mk _ (WithUpperSet.toUpperSet (toLex (n, 0))), rfl⟩
  exact not_finite_iff_infinite.2 (inferInstance : Infinite ℕ) (Finite.of_surjective q hsurj)

private def shiftOrder : (ℕ ×ₗ ℤ) ≃o (ℕ ×ₗ ℤ) where
  toFun p := toLex ((ofLex p).1, (ofLex p).2 + 1)
  invFun p := toLex ((ofLex p).1, (ofLex p).2 - 1)
  left_inv p := by apply ofLex.injective; exact Prod.ext rfl (by simp)
  right_inv p := by apply ofLex.injective; exact Prod.ext rfl (by simp)
  map_rel_iff' := by
    intro a b
    simp only [Prod.Lex.le_iff]
    constructor <;> rintro (h | ⟨h1, h2⟩)
    · exact Or.inl h
    · exact Or.inr ⟨h1, by dsimp at h2; omega⟩
    · exact Or.inl h
    · exact Or.inr ⟨h1, by dsimp; omega⟩

private theorem not_hfpp : ¬HomeomorphismFixedPointProperty Sp := by
  intro h
  let sh : Sp ≃ₜ Sp :=
    { toEquiv :=
        (WithUpperSet.ofUpperSet.trans shiftOrder.toEquiv).trans WithUpperSet.ofUpperSet.symm
      continuous_toFun := by
        rw [continuous_def]
        intro U hU
        rw [IsUpperSet.isOpen_iff_isUpperSet] at hU ⊢
        intro a b hab ha
        exact hU (shiftOrder.monotone hab) ha
      continuous_invFun := by
        rw [continuous_def]
        intro U hU
        rw [IsUpperSet.isOpen_iff_isUpperSet] at hU ⊢
        intro a b hab ha
        exact hU (shiftOrder.symm.monotone hab) ha }
  obtain ⟨x, hx⟩ := h.out sh
  have h2 := congrArg (fun y : Sp ↦ (ofLex (WithUpperSet.ofUpperSet y)).2) hx
  simp [sh, shiftOrder] at h2

/-- Solution to TBE-OP-5054. -/
theorem proved : HomeomorphismGroupsRowMUA3x041NotFinitelyManyOrbitsAndNotHomeomorphismFixHF6291A :=
  ⟨Sp, inferInstance, preconnected, not_finitelyManyOrbits, not_hfpp, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5054
