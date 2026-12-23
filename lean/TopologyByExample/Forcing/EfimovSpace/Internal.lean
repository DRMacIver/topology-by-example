/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Internal
import all TopologyByExample.Forcing.EfimovTree.Internal
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax
import all TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax

/-!
# Systems of nodes with refinements in a transitive model

The internal form of the two facts about the system of nodes in the last model of the iteration for
the independent splitting principle. Let `w` be the set of natural numbers and `o` the first
uncountable ordinal of a transitive model. A sequence of branches is a set `Z` of pairs, as in the
internal form of the tree splitting principle.

* A set `L` of pairs assigns to each node an ordinal, its stage. Only the comparison of stages is
  used.
* A family consists of a stationary set `A`, a sequence of branches `Z`, a function `f` which gives
  the lengths of the nodes, and a function `g` which gives further places. The drops of the branch
  with number `u` are the places where the branches with smaller numbers in `A` leave it, see
  `DropAt`.
* If the drops avoid one side, the family has a refinement: a stationary subset of `A` and sets of
  places which contain the drops, still avoid this side, and are split at each node whose stage is
  not less than that of an earlier member.

A closed sentence expresses this in all transitive models.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Runs EfimovTree

/-- The place `q` is a drop of the branch with number `u` from the branch with number `v`. Only
places in `δ` are considered. -/
def DropAt (δ Z g u v q : ZFSet.{u}) : Prop :=
  q ∈ u ∧ q ∈ δ ∧ ((q ∈ v ∧ ¬ SameAt Z Z u v q ∧ ∀ ξ ∈ q, SameAt Z Z u v ξ) ∨
    (ZFSet.pair v q ∈ g ∧ (∀ ξ ∈ v, ξ ∈ q) ∧ ∀ ξ ∈ v, SameAt Z Z u v ξ))

/-- At the restriction to `a` of the branch with number `u`, the place `q` is not on the side `i` if
its level is at least `n`. -/
def AvoidsAt (M : Set ZFSet.{u}) (w I C Z u a n i q : ZFSet.{u}) : Prop :=
  ∀ s ∈ M, RowCut Z u a s → ∀ m ∈ w, IsLevel M I C a s q m → (∀ k ∈ n, k ∈ m) →
    ¬ (Tr C a s q ↔ ∃ z ∈ i, z = ∅)

/-- The restriction to `b` of the branch with number `u` splits the row with number `u` of `H`. -/
def SplitsAt (M : Set ZFSet.{u}) (w o I C Z H u b : ZFSet.{u}) : Prop :=
  ∀ s ∈ M, RowCut Z u b s →
    (∀ k ∈ w, ∃ m ∈ w, k ∈ m ∧ ∃ q ∈ o, ZFSet.pair u q ∈ H ∧ IsLevel M I C b s q m) →
      ∀ k ∈ w, (∃ m ∈ w, k ∈ m ∧ ∃ q ∈ o, ZFSet.pair u q ∈ H ∧ IsLevel M I C b s q m ∧ Tr C b s q) ∧
        ∃ m ∈ w, k ∈ m ∧ ∃ q ∈ o, ZFSet.pair u q ∈ H ∧ IsLevel M I C b s q m ∧ ¬ Tr C b s q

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

/-- The data of a family of nodes. -/
structure IsFam (M : Set ZFSet.{u}) (o δ γ A f g : ZFSet.{u}) : Prop where
  stationary : StatAt M o A
  lengths : GivesPlaces o f
  places : GivesPlaces o g
  above : ∀ u ∈ A, ∀ a ∈ o, ZFSet.pair u a ∈ f → ∀ q ∈ u, q ∈ δ → q ∈ a
  bounded : δ = o ∨ ∀ u ∈ A, ∀ a ∈ o, ZFSet.pair u a ∈ f → ∀ z ∈ a, z ∈ γ

/-- The set `H` gives a refinement of a family on the stationary set `A₁`. -/
structure Refines (M : Set ZFSet.{u}) (w o I C L δ n i A Z f g A₁ H : ZFSet.{u}) : Prop where
  subset : A₁ ⊆ A
  stationary : StatAt M o A₁
  below : ∀ u ∈ A₁, ∀ q ∈ o, ZFSet.pair u q ∈ H → q ∈ u ∧ q ∈ δ
  avoids : ∀ u ∈ A₁, ∀ a ∈ o, ZFSet.pair u a ∈ f → ∀ q ∈ o, ZFSet.pair u q ∈ H →
    AvoidsAt M w I C Z u a n i q
  drops : ∀ u ∈ A₁, ∀ v ∈ A₁, v ∈ u → ∀ q ∈ o, DropAt δ Z g u v q → ZFSet.pair u q ∈ H
  good : ∀ u ∈ A₁, ∀ a ∈ o, ZFSet.pair u a ∈ f → ∀ b ∈ o, (b = a ∨ b ∈ a) →
    (∀ q ∈ u, q ∈ δ → q ∈ b) →
      (∃ v ∈ u, v ∈ A ∧ ∃ c ∈ o, ZFSet.pair v c ∈ f ∧ EarlierAt M L Z u b v c) ∨
        SplitsAt M w o I C Z H u b

/-- The system has refinements, and its nodes separate sequences from points. -/
structure IsRefined (M : Set ZFSet.{u}) (w o I C L : ZFSet.{u}) : Prop where
  /-- Each node has at most one stage. -/
  stage_unique : ∀ s ∈ M, ∀ ρ ∈ M, ∀ σ ∈ M, ZFSet.pair s ρ ∈ L → ZFSet.pair s σ ∈ L → ρ = σ
  /-- Some node separates infinitely many terms of a sequence from a point. -/
  separate : ∀ Z ∈ M, ∀ Y ∈ M, ∀ i ∈ o, (∀ n ∈ w, ∃ ξ ∈ o, ¬ SameAt Z Y i n ξ) →
    ∃ a ∈ o, ∀ m ∈ w, ∃ n ∈ w, m ∈ n ∧ ¬ KeepsAt M C Z Y i n a
  /-- A family of nodes whose drops avoid one side has a refinement. -/
  refine : ∀ δ ∈ M, (δ = o ∨ δ ∈ o) → ∀ γ ∈ o, ∀ n ∈ w, ∀ i ∈ M, ∀ A ∈ M, ∀ Z ∈ M, ∀ f ∈ M,
    ∀ g ∈ M, IsFam M o δ γ A f g →
      (∀ u ∈ A, ∀ v ∈ A, v ∈ u → ∀ q ∈ o, DropAt δ Z g u v q → ∀ a ∈ o, ZFSet.pair u a ∈ f →
        AvoidsAt M w I C Z u a n i q) →
      ∃ A₁ ∈ M, ∃ H ∈ M, Refines M w o I C L δ n i A Z f g A₁ H

/-- The model has a system of nodes with refinements. -/
def RefinedSplittingIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ I ∈ M, ∃ R ∈ M, ∃ C ∈ M, ∃ L ∈ M, IsSystem M ZFSet.omega (aleph1In M) I R C ∧
    IsRefined M ZFSet.omega (aleph1In M) I C L

/-! ### A sentence -/

open PureDelta0 MillerSyntax SparseAgreementIn

private theorem dropAt_def (δ Z g u v q : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    DropAt (ρ δ) (ρ Z) (ρ g) (ρ u) (ρ v) (ρ q)) :=
  (mem q u).and ((mem q δ).and (((mem q v).and ((sameAt_def Z Z u v q).not.and
    (ball q (sameAt_def (Z + 1) (Z + 1) (u + 1) (v + 1) 0)))).or ((pair_mem v q g).and
      ((ball v (mem 0 (q + 1))).and (ball v (sameAt_def (Z + 1) (Z + 1) (u + 1) (v + 1) 0))))))

private theorem avoidsAt_def (w I C Z u a n i q : ℕ) :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦
      AvoidsAt M (ρ w) (ρ I) (ρ C) (ρ Z) (ρ u) (ρ a) (ρ n) (ρ i) (ρ q)) :=
  .all ((rowCut_def (Z + 1) (u + 1) (a + 1) 0).toPureFormula.imp (.ball (w + 1)
    ((isLevel_def (I + 2) (C + 2) (a + 2) 1 (q + 2) 0).imp
      ((ball (n + 2) (mem 0 1)).imp ((delta0_tr (C + 2) (a + 2) 1 (q + 2)).iff
        (bex (i + 2) (isEmpty 0))).not).toPureFormula)))

private theorem splitsAt_def (w o I C Z H u b : ℕ) :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦
      SplitsAt M (ρ w) (ρ o) (ρ I) (ρ C) (ρ Z) (ρ H) (ρ u) (ρ b)) := by
  have hl := isLevel_def.{u} (I + 4) (C + 4) (b + 4) 3 0 1
  have hp := (pair_mem.{u} (u + 4) 0 (H + 4)).toPureFormula
  have ht := delta0_tr.{u} (C + 4) (b + 4) 3 0
  have hm := (mem.{u} 1 0).toPureFormula
  exact .all ((rowCut_def (Z + 1) (u + 1) (b + 1) 0).toPureFormula.imp
    ((PureFormula.ball (w + 1) (.bex (w + 2) (hm.and (.bex (o + 3) (hp.and hl))))).imp
      (.ball (w + 1) ((PureFormula.bex (w + 2) (hm.and (.bex (o + 3)
        (hp.and (hl.and ht.toPureFormula))))).and (PureFormula.bex (w + 2) (hm.and (.bex (o + 3)
          (hp.and (hl.and ht.not.toPureFormula)))))))))

private theorem earlierAt_def (L Z u b v c : ℕ) : PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦
    EarlierAt M (ρ L) (ρ Z) (ρ u) (ρ b) (ρ v) (ρ c)) :=
  .ex (.ex ((rowCut_def (Z + 2) (u + 2) (b + 2) 1).toPureFormula.and
    ((rowCut_def (Z + 2) (v + 2) (c + 2) 0).toPureFormula.and (.ex (.ex
      ((pair_mem 3 1 (L + 4)).and ((pair_mem 2 0 (L + 4)).and (mem 1 0))).toPureFormula)))))

private theorem statAt_def (o A : ℕ) :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦ StatAt M (ρ o) (ρ A)) :=
  (subset A o).toPureFormula.and (.all ((((subset 0 (o + 1)).and
    ((ball (o + 1) (bex 1 (mem 1 0))).and (ball (o + 1) ((isEmpty 0).not.imp
      ((ball 0 (bex 2 ((mem 1 0).and (mem 0 2)))).imp (mem 0 1)))))).imp
        (bex (A + 1) (mem 0 1))).toPureFormula))

private theorem givesPlaces_def (o f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ GivesPlaces (ρ o) (ρ f)) :=
  ball o (bex (o + 1) ((pair_mem 1 0 (f + 2)).and (ball (o + 2)
    ((pair_mem 2 0 (f + 3)).imp (eq 0 1)))))

private theorem isFam_def (o δ γ A f g : ℕ) : PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦
    IsFam M (ρ o) (ρ δ) (ρ γ) (ρ A) (ρ f) (ρ g)) := by
  have h₁ := ball.{u} A (ball (o + 1) ((pair_mem 1 0 (f + 2)).imp (ball 1 ((mem 0 (δ + 3)).imp
    (mem 0 1)))))
  have h₂ := (eq.{u} δ o).or (ball A (ball (o + 1) ((pair_mem 1 0 (f + 2)).imp
    (ball 0 (mem 0 (γ + 3))))))
  exact ((statAt_def o A).and ((givesPlaces_def o f).and ((givesPlaces_def o g).and
    (h₁.and h₂))).toPureFormula).of_iff fun _ _ _ _ ↦
      ⟨fun ⟨h₁, h₂, h₃, h₄, h₅⟩ ↦ ⟨h₁, h₂, h₃, h₄, h₅⟩, fun h ↦
        ⟨h.stationary, h.lengths, h.places, h.above, h.bounded⟩⟩

private theorem refines_def (w o I C L δ n i A Z f g A₁ H : ℕ) :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦ Refines M (ρ w) (ρ o) (ρ I) (ρ C) (ρ L) (ρ δ) (ρ n)
      (ρ i) (ρ A) (ρ Z) (ρ f) (ρ g) (ρ A₁) (ρ H)) := by
  have h₁ := (ball.{u} A₁ (ball (o + 1) ((pair_mem 1 0 (H + 2)).imp
    ((mem 0 1).and (mem 0 (δ + 2)))))).toPureFormula
  have h₂ := PureFormula.ball.{u} A₁ (.ball (o + 1) ((pair_mem 1 0 (f + 2)).toPureFormula.imp
    (.ball (o + 2) ((pair_mem 2 0 (H + 3)).toPureFormula.imp
      (avoidsAt_def (w + 3) (I + 3) (C + 3) (Z + 3) 2 1 (n + 3) (i + 3) 0)))))
  have h₃ := (ball.{u} A₁ (ball (A₁ + 1) ((mem 0 1).imp (ball (o + 2)
    ((dropAt_def (δ + 3) (Z + 3) (g + 3) 2 1 0).imp (pair_mem 2 0 (H + 3))))))).toPureFormula
  have h₄ := PureFormula.ball.{u} A₁ (.ball (o + 1) ((pair_mem 1 0 (f + 2)).toPureFormula.imp
    (.ball (o + 2) (((eq 0 1).or (mem 0 1)).toPureFormula.imp
      ((ball 2 ((mem 0 (δ + 4)).imp (mem 0 1))).toPureFormula.imp
        ((PureFormula.bex 2 ((mem 0 (A + 4)).toPureFormula.and (.bex (o + 4)
          ((pair_mem 1 0 (f + 5)).toPureFormula.and
            (earlierAt_def (L + 5) (Z + 5) 4 2 1 0))))).or
              (splitsAt_def (w + 3) (o + 3) (I + 3) (C + 3) (Z + 3) (H + 3) 2 0)))))))
  exact ((subset A₁ A).toPureFormula.and ((statAt_def o A₁).and (h₁.and (h₂.and
    (h₃.and h₄))))).of_iff fun _ _ _ _ ↦
      ⟨fun ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ ↦ ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩, fun h ↦
        ⟨h.subset, h.stationary, h.below, h.avoids, h.drops, h.good⟩⟩

private theorem isRefined_def (w o I C L : ℕ) : PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦
    IsRefined M (ρ w) (ρ o) (ρ I) (ρ C) (ρ L)) := by
  have h₁ := PureFormula.all.{u} (.all (.all ((pair_mem 2 1 (L + 3)).imp
    ((pair_mem 2 0 (L + 3)).imp (eq 1 0))).toPureFormula))
  have h₂ := PureFormula.all.{u} (.all (.ball (o + 2)
    ((ball (w + 3) (bex (o + 4) (sameAt_def 4 3 2 1 0).not)).toPureFormula.imp
      (.bex (o + 3) (.ball (w + 4) (.bex (w + 5) ((mem 1 0).toPureFormula.and
        (keepsAt_def (C + 6) 5 4 3 0 2).not)))))))
  have h₃ := PureFormula.all.{u} (((eq 0 (o + 1)).or (mem 0 (o + 1))).toPureFormula.imp
    (.ball (o + 1) (.ball (w + 2) (.all (.all (.all (.all (.all
      ((isFam_def (o + 8) 7 6 3 1 0).imp
        ((PureFormula.ball 3 (.ball 4 ((mem 0 1).toPureFormula.imp (.ball (o + 10)
          ((dropAt_def 10 5 3 2 1 0).toPureFormula.imp (.ball (o + 11)
            ((pair_mem 3 0 5).toPureFormula.imp
              (avoidsAt_def (w + 12) (I + 12) (C + 12) 6 3 0 9 8 1)))))))).imp
                (.ex (.ex (refines_def (w + 10) (o + 10) (I + 10) (C + 10) (L + 10)
                  9 7 6 5 4 3 2 1 0)))))))))))))
  exact (h₁.and (h₂.and h₃)).of_iff fun _ _ _ _ ↦
    ⟨fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, h₂, h₃⟩, fun h ↦ ⟨h.stage_unique, h.separate, h.refine⟩⟩

private def Statement : Body.{0} := fun T w o _ _ _ _ ↦
  ∃ I ∈ T, ∃ R ∈ T, ∃ C ∈ T, ∃ L ∈ T, IsSystem T w o I R C ∧ IsRefined T w o I C L

private theorem statement_def : Expressible Statement :=
  .ex (.ex (.ex (.ex ((isSystem_def 9 8 3 2 1).and (isRefined_def 9 8 3 1 0)))))

/-- A closed sentence for systems of nodes with refinements. -/
theorem RefinedSplittingIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ RefinedSplittingIn M) :=
  MillerSyntax.closed statement_def RefinedSplittingIn fun _ ↦ Iff.rfl

end TopologyByExample.Forcing.EfimovSpace
