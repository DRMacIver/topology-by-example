/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2253.Power

/-!
# TBE-OP-2253: the countable power of Johnstone's dcpo is `C_σ`-determined

Problem 9 of Zhao's list (*Directed complete posets determined by Scott closed set lattices and
related work*, Questions and Answers in General Topology 40(2) (2022), 91–106) asks whether the
countable power `J^ℕ` of Johnstone's non-sober dcpo `J = ℕ × (ℕ ∪ {∞})`, ordered by
`(m, n) ≤ (m', n')` iff `m = m'` and `n ≤ n'`, or `n' = ∞` and `n ≤ m'`, is `C_σ`-determined.
Chen and He answer it positively (*Cσ-unique dcpos: intrinsic characterizations and
counterexamples*, arXiv:2609.40191, preprint, Theorem 4.7, for every power `J^I`); both were read
directly. `proved` proves `ZhaoCountablePowerJohnstoneDcpoCSigmaDetermined`.

The proof (`TbeOp2253.Reconstruct`, `TbeOp2253.Johnstone`, `TbeOp2253.Power`) follows the
structure of Chen–He's Theorems 4.3, 4.6 and 4.7, with our own streamlining: generators with
finite principal ideals instead of generators with `C_σ`-unique (quasicontinuous) principal
ideals, and a direct order-theoretic argument for the step that uses local domination. The
results of Ho, Goubault-Larrecq, Jung and Xi that Chen–He quote (their Proposition 4.1) were not
read; the parts we need are proved here. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2253

open TopologyByExample.OpenProblems.QagtPartQ3 TopologyByExample.OpenProblems.Solutions.TbeOp0221
open TopologyByExample.OpenProblems.Solutions.TbeOp4380

/-! ### Invariance of `C_σ`-determinacy under order isomorphisms -/

section Invariance

variable {P P' : Type} [PartialOrder P] [PartialOrder P']

/-- Images of Scott-closed sets under order isomorphisms are Scott-closed. -/
theorem ScottClosed.image_orderIso (φ : P ≃o P') {F : Set P} (hF : ScottClosed F) :
    ScottClosed (φ '' F) := by
  refine ⟨fun a b hba ha ↦ ?_, fun d hd hne hdir a ha ↦ ?_⟩
  · obtain ⟨x, hx, rfl⟩ := ha
    refine ⟨φ.symm b, hF.1 ?_ hx, φ.apply_symm_apply b⟩
    rwa [← φ.le_iff_le, φ.apply_symm_apply]
  · have hd' : φ.symm '' d ⊆ F := by
      rintro _ ⟨y, hy, rfl⟩
      obtain ⟨x, hx, rfl⟩ := hd hy
      rwa [φ.symm_apply_apply]
    have hmem := hF.2 hd' (hne.image _)
      (directedOn_image_of_monotone φ.symm.monotone hdir) ((φ.symm.isLUB_image').2 ha)
    exact ⟨_, hmem, φ.apply_symm_apply a⟩

/-- An order isomorphism induces an order isomorphism of Scott-closed-set lattices. -/
def clMap (φ : P ≃o P') : Cl P ≃o Cl P' where
  toFun F := Cl.mk (φ '' F.val) (ScottClosed.image_orderIso φ F.scottClosed)
  invFun G := Cl.mk (φ.symm '' G.val) (ScottClosed.image_orderIso φ.symm G.scottClosed)
  left_inv F := Subtype.ext (φ.toEquiv.symm_image_image F.val)
  right_inv G := Subtype.ext (φ.toEquiv.image_symm_image G.val)
  map_rel_iff' := image_subset_image_iff φ.injective

/-- **`C_σ`-determinacy is invariant under order isomorphisms.** -/
theorem isCSigmaDetermined_of_orderIso (φ : P ≃o P') (h : IsCSigmaDetermined P) :
    IsCSigmaDetermined P' := by
  refine ⟨fun D hne hdir ↦ ?_, fun Q _ hQ ⟨e, he⟩ ↦ ?_⟩
  · have hdir' : DirectedOn (· ≤ ·) D := hdir
    obtain ⟨s, hs1, hs2⟩ := h.1 (φ.symm '' D) (hne.image _) fun x hx y hy ↦
      directedOn_image_of_monotone φ.symm.monotone hdir' x hx y hy
    have hs : IsLUB (φ.symm '' D) s := ⟨fun x hx ↦ hs1 x hx, fun u hu ↦ hs2 u hu⟩
    have hs' : IsLUB D (φ s) := by
      have := φ.symm.isLUB_image.1 hs
      rwa [OrderIso.symm_symm] at this
    exact ⟨φ s, fun x hx ↦ hs'.1 hx, fun u hu ↦ hs'.2 hu⟩
  · obtain ⟨g, hg⟩ := h.2 Q hQ ⟨(clMap φ).toEquiv.trans e, fun F₁ F₂ ↦ by
      change F₁ ≤ F₂ ↔ e (clMap φ F₁) ≤ e (clMap φ F₂)
      rw [← (clMap φ).le_iff_le]
      exact he _ _⟩
    refine ⟨φ.symm.toEquiv.trans g, fun x y ↦ ?_⟩
    change x ≤ y ↔ g (φ.symm x) ≤ g (φ.symm y)
    rw [← hg, φ.symm.le_iff_le]

end Invariance

/-! ### Johnstone's order on `ℕ × Option ℕ` -/

/-- The identification of `ℕ × Option ℕ` with `JPt`. -/
def toJPt : JohnstoneCarrier ≃ JPt where
  toFun a := match a.2 with
    | some n => JPt.fin a.1 n
    | none => JPt.inf a.1
  invFun x := match x with
    | JPt.fin m n => (m, some n)
    | JPt.inf m => (m, none)
  left_inv a := by rcases a with ⟨m, _ | n⟩ <;> rfl
  right_inv x := by cases x <;> rfl

/-- The catalogue's `johnstoneLe` is the order of `JPt`. -/
theorem johnstoneLe_iff (a b : JohnstoneCarrier) : johnstoneLe a b ↔ toJPt a ≤ toJPt b := by
  rcases a with ⟨m, _ | n⟩ <;> rcases b with ⟨m', _ | n'⟩ <;> exact Iff.rfl

/-- **TBE-OP-2253 (Chen–He, Theorem 4.7, `I = ℕ`).** The countable power of Johnstone's dcpo is
`C_σ`-determined. -/
theorem proved : ZhaoCountablePowerJohnstoneDcpoCSigmaDetermined := by
  intro J _ e he
  let ψ : J ≃o JPt := ⟨e.trans toJPt, fun {a b} ↦ by
    change toJPt (e a) ≤ toJPt (e b) ↔ a ≤ b
    rw [he, johnstoneLe_iff]⟩
  let Ψ : (ℕ → J) ≃o (ℕ → JPt) := ⟨Equiv.piCongrRight fun _ ↦ ψ.toEquiv, fun {f g} ↦ by
    change (fun i ↦ ψ (f i)) ≤ (fun i ↦ ψ (g i)) ↔ f ≤ g
    simp only [Pi.le_def, ψ.le_iff_le]⟩
  exact isCSigmaDetermined_of_orderIso Ψ.symm isCSigmaDetermined_jPow

end TopologyByExample.OpenProblems.Solutions.TbeOp2253
