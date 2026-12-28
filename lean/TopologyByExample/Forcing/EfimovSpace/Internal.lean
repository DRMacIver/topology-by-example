/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Internal
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic
import Mathlib.Tactic.MkIffOfInductiveProp

/-!
# Systems of nodes with refinements in a transitive model

The internal form of the two facts about the system of nodes in the last model of the iteration for
the independent splitting principle. Let `w` be the set of natural numbers and `o` the first
uncountable ordinal of a transitive model. A sequence of branches is a set `Z` of pairs, as in the
internal form of the tree splitting principle.

* A set `L` of pairs assigns to each node an ordinal, its stage. Only the comparison of stages is
  used.
* A family consists of a stationary set `A`, a sequence of branches `Z` and a function `f` which
  gives the lengths of the nodes. Test the first differences below a cut `τ`, or a prescribed
  family of finite sets reaching arbitrarily far out.
* If every test has some place avoiding one side, the family has a refinement on a stationary
  subset of `A`. At nodes with sufficiently high stage the refined families split simultaneously.

A closed sentence expresses this in all transitive models.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Runs EfimovTree

/-- The cut on first differences or, for the empty cut, an unbounded family of finite sets. -/
@[mk_iff]
structure TestDataAt (M : Set ZFSet.{u}) (w o δ τ 𝒦 : ZFSet.{u}) : Prop where
  cut : τ = o ∨ τ ∈ o
  subset : τ ⊆ δ
  cases : (τ ≠ ∅ ∧ 𝒦 = ∅) ∨ (τ = ∅ ∧ δ = o ∧
    (∀ L ∈ 𝒦, L ⊆ o ∧ ∃ k ∈ w, HasInjectionIn M L k) ∧
    ∀ ξ ∈ o, ∃ L ∈ 𝒦, ∀ q ∈ L, q ∉ ξ)

theorem TestDataAt.finite {M : Set ZFSet.{u}} [TransitiveModel M] {o δ τ 𝒦 B : ZFSet.{u}}
    (h : TestDataAt M ZFSet.omega o δ τ 𝒦) (h𝒦 : 𝒦 ∈ M) (hB : B ∈ 𝒦) :
    B ⊆ o ∧ IsFiniteIn M B := by
  rcases h.cases with ⟨-, rfl⟩ | ⟨-, -, h, -⟩
  · exact (ZFSet.notMem_empty _ hB).elim
  exact (h B hB).imp_right (isFiniteIn_iff_exists_hasInjectionIn_omega (trans h𝒦 hB)).mpr

/-- A finite set to be tested at the branch with number `u`. -/
def TestAt (τ A Z 𝒦 u L : ZFSet.{u}) : Prop :=
  (∃ v ∈ A, v ∈ u ∧ ∃ q ∈ v, q ∈ τ ∧ ¬ SameAt Z Z u v q ∧
    (∀ ξ ∈ q, SameAt Z Z u v ξ) ∧ L = {q}) ∨ (L ∈ 𝒦 ∧ L ⊆ u)

/-- At the restriction to `a` of the branch with number `u`, the place `q` is not on the side `i` if
its level is at least `n`. -/
def AvoidsAt (M : Set ZFSet.{u}) (w I C Z u a n i q : ZFSet.{u}) : Prop :=
  ∀ s ∈ M, RowCut Z u a s → ∀ m ∈ w, IsLevel M I C a s q m → (∀ k ∈ n, k ∈ m) →
    ¬ (Tr C a s q ↔ ∃ z ∈ i, z = ∅)

/-- The restriction to `b` of the branch with number `u` splits the row with number `u` of `H`. -/
def SplitsAt (M : Set ZFSet.{u}) (w I C Z H u b : ZFSet.{u}) : Prop :=
  ∀ s ∈ M, RowCut Z u b s →
    (∀ k ∈ w, ∃ B ∈ M, ZFSet.pair u B ∈ H ∧
      ∀ q ∈ B, ∃ m ∈ w, k ∈ m ∧ IsLevel M I C b s q m) →
    ∀ i ∈ M, ∀ k ∈ w, ∃ B ∈ M, ZFSet.pair u B ∈ H ∧
      ∀ q ∈ B, (∃ m ∈ w, k ∈ m ∧ IsLevel M I C b s q m) ∧ (Tr C b s q ↔ ∃ z ∈ i, z = ∅)

/-- The restriction to `b` of the branch with number `u` has a smaller stage than the restriction to
`c` of the branch with number `v`. -/
def EarlierAt (M : Set ZFSet.{u}) (L Z u b v c : ZFSet.{u}) : Prop :=
  ∃ s ∈ M, ∃ t ∈ M, RowCut Z u b s ∧ RowCut Z v c t ∧
    ∃ ρ ∈ M, ∃ σ ∈ M, ZFSet.pair s ρ ∈ L ∧ ZFSet.pair t σ ∈ L ∧ ρ ∈ σ

/-- A subset of `o` which meets each closed unbounded set of the model. -/
def StatAt (M : Set ZFSet.{u}) (o A : ZFSet.{u}) : Prop :=
  A ⊆ o ∧ ∀ C ∈ M, (C ⊆ o ∧ (∀ α ∈ o, ∃ β ∈ C, α ∈ β) ∧
    ∀ α ∈ o, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ C, β ∈ γ ∧ γ ∈ α) → α ∈ C) → ∃ α ∈ A, α ∈ C

/-- The set `f` gives a member of `o` for each member of `o`. -/
def GivesPlaces (o f : ZFSet.{u}) : Prop :=
  ∀ u ∈ o, ∃ a ∈ o, ZFSet.pair u a ∈ f ∧ ∀ b ∈ o, ZFSet.pair u b ∈ f → b = a

/-- Short prefixes have earlier representatives on a stationary part of every stationary
subfamily. This is all that is needed from thinness in the forcing proof. -/
def Prefixes (M : Set ZFSet.{u}) (o τ A Z : ZFSet.{u}) : Prop :=
  ∀ B ∈ M, B ⊆ A → StatAt M o B → ∃ T ∈ M, T ⊆ B ∧ StatAt M o T ∧
    ∀ u ∈ T, ∀ q ∈ u, q ∈ τ → ∃ v ∈ B, q ∈ v ∧ v ∈ u ∧ SameAt Z Z u v q ∧
      ∀ z ∈ q, SameAt Z Z u v z

/-- The data of a family of nodes. -/
@[mk_iff]
structure IsFam (M : Set ZFSet.{u}) (o δ γ A f τ Z : ZFSet.{u}) : Prop where
  stationary : StatAt M o A
  lengths : GivesPlaces o f
  prefixes : Prefixes M o τ A Z
  above : ∀ u ∈ A, ∀ a ∈ o, ZFSet.pair u a ∈ f → ∀ q ∈ u, q ∈ δ → q ∈ a
  bounded : δ = o ∨ ∀ u ∈ A, ∀ a ∈ o, ZFSet.pair u a ∈ f → ∀ z ∈ a, z ∈ γ

/-- The set `H` gives a refinement of a family on the stationary set `A₁`. -/
@[mk_iff]
structure Refines (M : Set ZFSet.{u}) (w o I C L δ n i A Z f τ A₁ 𝒦 H : ZFSet.{u}) : Prop where
  subset : A₁ ⊆ A
  stationary : StatAt M o A₁
  data : TestDataAt M w o δ τ 𝒦
  below : ∀ u ∈ A₁, ∀ B ∈ M, ZFSet.pair u B ∈ H → ∀ q ∈ B, q ∈ u ∧ q ∈ δ
  avoids : ∀ u ∈ A₁, ∀ a ∈ o, ZFSet.pair u a ∈ f → ∀ B ∈ M, ZFSet.pair u B ∈ H →
    ∃ q ∈ B, AvoidsAt M w I C Z u a n i q
  tests : ∀ u ∈ A₁, ∀ B ∈ M, TestAt τ A₁ Z 𝒦 u B → ZFSet.pair u B ∈ H
  good : ∀ u ∈ A₁, ∀ a ∈ o, ZFSet.pair u a ∈ f → ∀ b ∈ o, (b = a ∨ b ∈ a) →
    (∀ q ∈ u, q ∈ δ → q ∈ b) →
      (∃ v ∈ u, v ∈ A ∧ ∃ c ∈ o, ZFSet.pair v c ∈ f ∧ EarlierAt M L Z u b v c) ∨
        SplitsAt M w I C Z H u b

/-- The system has refinements, and its nodes separate sequences from points. -/
@[mk_iff]
structure IsRefined (M : Set ZFSet.{u}) (w o I C L : ZFSet.{u}) : Prop where
  /-- Each node has at most one stage. -/
  stage_unique : ∀ s ∈ M, ∀ ρ ∈ M, ∀ σ ∈ M, ZFSet.pair s ρ ∈ L → ZFSet.pair s σ ∈ L → ρ = σ
  /-- Some node separates infinitely many terms of a sequence from a point. -/
  separate : ∀ Z ∈ M, ∀ Y ∈ M, ∀ i ∈ o, (∀ n ∈ w, ∃ ξ ∈ o, ¬ SameAt Z Y i n ξ) →
    ∃ a ∈ o, ∀ m ∈ w, ∃ n ∈ w, m ∈ n ∧ ¬ KeepsAt M C Z Y i n a
  /-- A family of nodes whose tests avoid one side has a refinement. -/
  refine : ∀ δ ∈ M, (δ = o ∨ δ ∈ o) → ∀ γ ∈ o, ∀ n ∈ w, ∀ i ∈ M, ∀ A ∈ M, ∀ Z ∈ M, ∀ f ∈ M,
    ∀ τ ∈ M, ∀ 𝒦 ∈ M, IsFam M o δ γ A f τ Z → TestDataAt M w o δ τ 𝒦 →
      (∀ u ∈ A, ∀ B ∈ M, TestAt τ A Z 𝒦 u B → ∀ a ∈ o, ZFSet.pair u a ∈ f →
        ∃ q ∈ B, AvoidsAt M w I C Z u a n i q) →
      ∃ A₁ ∈ M, ∃ 𝒦' ∈ M, ∃ H ∈ M, Refines M w o I C L δ n i A Z f τ A₁ 𝒦' H

/-- The model has a system of nodes with refinements. -/
def RefinedSplittingIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ I ∈ M, ∃ R ∈ M, ∃ C ∈ M, ∃ L ∈ M, IsSystem M ZFSet.omega (aleph1In M) I R C ∧
    IsRefined M ZFSet.omega (aleph1In M) I C L

/-! ### A sentence -/

open PureDelta0 MillerSyntax

private theorem testDataAt_def (w o δ τ 𝒦 : ℕ) :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦ TestDataAt M (ρ w) (ρ o) (ρ δ) (ρ τ) (ρ 𝒦)) := by
  simp only [testDataAt_iff, ne_eq]
  pure_formula [PureFormula.hasInjectionIn]

private theorem singleton_def (B q : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ B = {ρ q}) := by
  refine ((mem q B).and (ball B (eq 0 (q + 1)))).of_iff fun ρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨hq, h⟩
    ext z
    rw [ZFSet.mem_singleton]
    exact ⟨h z, fun e ↦ e.symm ▸ hq⟩
  · intro h
    simp [h]

private theorem testAt_def (τ A Z 𝒦 u L : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    TestAt (ρ τ) (ρ A) (ρ Z) (ρ 𝒦) (ρ u) (ρ L)) := by
  unfold TestAt
  pure_delta0 [sameAt_def, singleton_def]

private theorem avoidsAt_def (w I C Z u a n i q : ℕ) :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦
      AvoidsAt M (ρ w) (ρ I) (ρ C) (ρ Z) (ρ u) (ρ a) (ρ n) (ρ i) (ρ q)) := by
  unfold AvoidsAt
  pure_formula [rowCut_def, isLevel_def, delta0_tr]

private theorem earlierAt_def (L Z u b v c : ℕ) : PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦
    EarlierAt M (ρ L) (ρ Z) (ρ u) (ρ b) (ρ v) (ρ c)) := by
  unfold EarlierAt
  pure_formula [rowCut_def]

private theorem statAt_def (o A : ℕ) :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦ StatAt M (ρ o) (ρ A)) := by
  unfold StatAt
  simp only [ne_eq]
  pure_formula

private theorem givesPlaces_def (o f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ GivesPlaces (ρ o) (ρ f)) := by
  unfold GivesPlaces
  pure_delta0

private theorem splitsAt_def (w I C Z H u b : ℕ) :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦
      SplitsAt M (ρ w) (ρ I) (ρ C) (ρ Z) (ρ H) (ρ u) (ρ b)) := by
  unfold SplitsAt
  pure_formula [rowCut_def, isLevel_def, delta0_tr]

private theorem prefixes_def (o τ A Z : ℕ) :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦ Prefixes M (ρ o) (ρ τ) (ρ A) (ρ Z)) := by
  unfold Prefixes
  pure_formula [statAt_def, sameAt_def]

private theorem isFam_def (o δ γ A f τ Z : ℕ) : PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦
    IsFam M (ρ o) (ρ δ) (ρ γ) (ρ A) (ρ f) (ρ τ) (ρ Z)) := by
  simp only [isFam_iff]
  pure_formula [statAt_def, givesPlaces_def, prefixes_def]

private theorem refines_def (w o I C L δ n i A Z f τ A₁ 𝒦 H : ℕ) :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦ Refines M (ρ w) (ρ o) (ρ I) (ρ C) (ρ L) (ρ δ) (ρ n)
      (ρ i) (ρ A) (ρ Z) (ρ f) (ρ τ) (ρ A₁) (ρ 𝒦) (ρ H)) := by
  simp only [refines_iff]
  pure_formula [statAt_def, testDataAt_def, avoidsAt_def, testAt_def, earlierAt_def, splitsAt_def]

private theorem isRefined_def (w o I C L : ℕ) : PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦
    IsRefined M (ρ w) (ρ o) (ρ I) (ρ C) (ρ L)) := by
  simp only [isRefined_iff]
  pure_formula [sameAt_def, keepsAt_def, isFam_def, testDataAt_def, testAt_def, avoidsAt_def,
    refines_def]

private def Statement : Body.{0} := fun T w o _ _ _ _ ↦
  ∃ I ∈ T, ∃ R ∈ T, ∃ C ∈ T, ∃ L ∈ T, IsSystem T w o I R C ∧ IsRefined T w o I C L

private theorem statement_def : Expressible Statement :=
  .ex (.ex (.ex (.ex ((isSystem_def 9 8 3 2 1).and (isRefined_def 9 8 3 1 0)))))

/-- A closed sentence for systems of nodes with refinements. -/
theorem RefinedSplittingIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ RefinedSplittingIn M) :=
  MillerSyntax.closed statement_def RefinedSplittingIn fun _ ↦ Iff.rfl

end TopologyByExample.Forcing.EfimovSpace
