/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiModels.Runs
import TopologyByExample.Forcing.Bridge.AgreementInSyntax
import TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# The tree splitting principle in a transitive model

The internal form of `TopologyByExample.EfimovTree.TreeSplitting`. Let `w` be the set of natural
numbers and `o` the first uncountable ordinal of a transitive model.

* A sequence of branches is a set `Z` of pairs. The branch with number `u` takes the value `1` at
  `ξ` if `(u, ξ)` belongs to `Z`. A node of length `a` is a subset of `a`.
* A system is given by three sets of triples. A triple `(a, b, n)` in `I` says that `n` is the
  number of `b` below `a`, and a triple `(a, s, n)` in `R` that the real of the node `s` of length
  `a` takes the value `1` at `n`. A triple `(a, s, d)` in `C` says that at this node the branches
  which leave `s` at `d` are on the side `1`. The set `C` is determined by `I` and `R`.
* A set `F` of pairs with finite rows gives a finite set of ordinals for each member of `o`.

A closed sentence expresses the principle in all transitive models.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Runs

/-- The set `t` is the restriction of `s` to `b`. -/
@[expose] def Cut (s b t : ZFSet.{u}) : Prop := t ⊆ b ∧ ∀ ξ ∈ b, ξ ∈ t ↔ ξ ∈ s

/-- The set `s` is the restriction to `a` of the branch with number `i` of `Z`. -/
@[expose] def RowCut (Z i a s : ZFSet.{u}) : Prop := s ⊆ a ∧ ∀ ξ ∈ a, ξ ∈ s ↔ ZFSet.pair i ξ ∈ Z

/-- The branches with numbers `i` of `Z` and `j` of `W` have the same value at `ξ`. -/
@[expose] def SameAt (Z W i j ξ : ZFSet.{u}) : Prop := ZFSet.pair i ξ ∈ Z ↔ ZFSet.pair j ξ ∈ W

/-- The branches which leave `s` at `d` are separated from `s` by the restriction to `b`. -/
@[expose] def Leaves (M : Set ZFSet.{u}) (C s d b : ZFSet.{u}) : Prop :=
  b = d ∨ d ∈ b ∧ ∃ t ∈ M, Cut s b t ∧ ¬ (Tr C b t d ↔ b ∈ s)

/-- The number `n` is the level at the node `s` of the branches which leave `s` at `d`. -/
@[expose] def IsLevel (M : Set ZFSet.{u}) (I C a s d n : ZFSet.{u}) : Prop :=
  ∃ b ∈ a, Tr I a b n ∧ Leaves M C s d b ∧ ∀ m ∈ n, ∀ b' ∈ a, Tr I a b' m → ¬ Leaves M C s d b'

/-- The sets `I`, `R` and `C` give a system. -/
structure IsSystem (M : Set ZFSet.{u}) (w o I R C : ZFSet.{u}) : Prop where
  /-- Every ordinal below `a` has one number. -/
  index : ∀ a ∈ o, ∀ b ∈ a, ∃ n ∈ w, Tr I a b n ∧ ∀ n' ∈ w, Tr I a b n' → n' = n
  /-- Different ordinals have different numbers. -/
  injective : ∀ a ∈ o, ∀ b ∈ a, ∀ b' ∈ a, ∀ n ∈ w, Tr I a b n → Tr I a b' n → b = b'
  /-- The sides are given by the reals at the levels. -/
  side : ∀ a ∈ o, ∀ s ∈ M, s ⊆ a → ∀ d ∈ a, ∃ n ∈ w, IsLevel M I C a s d n ∧
    (Tr C a s d ↔ Tr R a s n)

/-- The branch with number `j` of `W` is on the side of the branch with number `i` of `Z` at the
restriction of the latter to `a`. -/
@[expose] def KeepsAt (M : Set ZFSet.{u}) (C Z W i j a : ZFSet.{u}) : Prop :=
  ((∀ ξ ∈ a, SameAt Z W i j ξ) ∧ SameAt Z W i j a) ∨
    ∃ d ∈ a, (∀ ξ ∈ d, SameAt Z W i j ξ) ∧ ¬ SameAt Z W i j d ∧
      ∃ s ∈ M, RowCut Z i a s ∧ (Tr C a s d ↔ ZFSet.pair i a ∈ Z)

/-- The rows of `F` are finite sets of ordinals. -/
@[expose] def HasFiniteRows (M : Set ZFSet.{u}) (w o F : ZFSet.{u}) : Prop :=
  ∀ i ∈ o, ∃ r ∈ M, (∀ a ∈ o, a ∈ r ↔ ZFSet.pair i a ∈ F) ∧ ∃ n ∈ w, HasInjectionIn M r n

/-- The branch with number `j` of `W` belongs to the neighbourhood of the branch with number `i` of
`Z` which is given by the row with number `i` of `F`. -/
@[expose] def InHood (M : Set ZFSet.{u}) (o C F Z W i j : ZFSet.{u}) : Prop :=
  ∀ a ∈ o, ZFSet.pair i a ∈ F → KeepsAt M C Z W i j a

/-- The splittings are cohesive. -/
structure IsCohesive (M : Set ZFSet.{u}) (w o C : ZFSet.{u}) : Prop where
  /-- The neighbourhood of a later point contains an earlier point. -/
  earlier : ∀ Z ∈ M, ∀ W ∈ M, ∀ F ∈ M, HasFiniteRows M w o F →
    (∀ i ∈ o, ∀ ξ ∈ i, SameAt Z W i i ξ) →
      (∀ x ∈ M, ∃ b ∈ o, ∀ j ∈ o, j ∉ b → ∃ ξ ∈ o, ¬ (ZFSet.pair j ξ ∈ W ↔ ξ ∈ x)) →
        ∃ i ∈ o, ∃ j ∈ i, InHood M o C F Z W i j
  /-- A neighbourhood of bounded height of an earlier point contains a later point. -/
  later : ∀ Z ∈ M, ∀ F ∈ M, HasFiniteRows M w o F →
    (∃ d ∈ o, ∀ i ∈ o, ∀ a ∈ o, ZFSet.pair i a ∈ F → a ∈ d) →
      ∃ j ∈ o, ∃ i ∈ j, InHood M o C F Z Z i j
  /-- Some node separates infinitely many terms of a sequence from a point. -/
  separate : ∀ Z ∈ M, ∀ Y ∈ M, ∀ i ∈ o, (∀ n ∈ w, ∃ ξ ∈ o, ¬ SameAt Z Y i n ξ) →
    ∃ a ∈ o, ∀ m ∈ w, ∃ n ∈ w, m ∈ n ∧ ¬ KeepsAt M C Z Y i n a

/-- The tree splitting principle holds in the model. -/
@[expose] def TreeSplittingIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ I ∈ M, ∃ R ∈ M, ∃ C ∈ M, IsSystem M ZFSet.omega (aleph1In M) I R C ∧
    IsCohesive M ZFSet.omega (aleph1In M) C

/-! ### A sentence -/

open PureDelta0 MillerSyntax SparseAgreementIn

private theorem cut_def (s b t : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Cut (ρ s) (ρ b) (ρ t)) :=
  (subset t b).and (ball b ((mem 0 (t + 1)).iff (mem 0 (s + 1))))

theorem rowCut_def (Z i a s : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ RowCut (ρ Z) (ρ i) (ρ a) (ρ s)) :=
  (subset s a).and (ball a ((mem 0 (s + 1)).iff (pair_mem (i + 1) 0 (Z + 1))))

theorem sameAt_def (Z W i j ξ : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ SameAt (ρ Z) (ρ W) (ρ i) (ρ j) (ρ ξ)) :=
  (pair_mem i ξ Z).iff (pair_mem j ξ W)

private theorem leaves_def (C s d b : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    Leaves T (ρ C) (ρ s) (ρ d) (ρ b)) :=
  (eq b d).toPureFormula.or ((mem d b).toPureFormula.and (.ex ((cut_def (s + 1) (b + 1) 0).and
    ((delta0_tr (C + 1) (b + 1) 0 (d + 1)).iff (mem (b + 1) (s + 1))).not).toPureFormula))

theorem isLevel_def (I C a s d n : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    IsLevel T (ρ I) (ρ C) (ρ a) (ρ s) (ρ d) (ρ n)) :=
  .bex a ((delta0_tr (I + 1) (a + 1) 0 (n + 1)).toPureFormula.and
    ((leaves_def (C + 1) (s + 1) (d + 1) 0).and (.ball (n + 1) (.ball (a + 2)
      ((delta0_tr (I + 3) (a + 3) 0 1).toPureFormula.imp
        (leaves_def (C + 3) (s + 3) (d + 3) 0).not)))))

theorem isSystem_def (w o I R C : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    IsSystem T (ρ w) (ρ o) (ρ I) (ρ R) (ρ C)) := by
  have h₁ := ball.{u} o (ball 0 (bex (w + 2) ((delta0_tr (I + 3) 2 1 0).and
    (ball (w + 3) ((delta0_tr (I + 4) 3 2 0).imp (eq 0 1))))))
  have h₂ := ball.{u} o (ball 0 (ball 1 (ball (w + 3) ((delta0_tr (I + 4) 3 2 0).imp
    ((delta0_tr (I + 4) 3 1 0).imp (eq 2 1))))))
  have h₃ := PureFormula.ball.{u} o (.all ((subset 0 1).toPureFormula.imp (.ball 1 (.bex (w + 3)
    ((isLevel_def (I + 4) (C + 4) 3 2 1 0).and
      ((delta0_tr (C + 4) 3 2 1).iff (delta0_tr (R + 4) 3 2 0)).toPureFormula)))))
  exact (h₁.toPureFormula.and (h₂.toPureFormula.and h₃)).of_iff fun _ _ _ _ ↦
    ⟨fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, h₂, h₃⟩, fun h ↦ ⟨h.index, h.injective, h.side⟩⟩

theorem keepsAt_def (C Z W i j a : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    KeepsAt T (ρ C) (ρ Z) (ρ W) (ρ i) (ρ j) (ρ a)) :=
  ((ball a (sameAt_def (Z + 1) (W + 1) (i + 1) (j + 1) 0)).and
    (sameAt_def Z W i j a)).toPureFormula.or
    (.bex a ((ball 0 (sameAt_def (Z + 2) (W + 2) (i + 2) (j + 2) 0)).toPureFormula.and
      ((sameAt_def (Z + 1) (W + 1) (i + 1) (j + 1) 0).not.toPureFormula.and
        (.ex ((rowCut_def (Z + 2) (i + 2) (a + 2) 0).and ((delta0_tr (C + 2) (a + 2) 0 1).iff
          (pair_mem (i + 2) (a + 2) (Z + 2)))).toPureFormula))))

private theorem hasFiniteRows_def (w o F : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    HasFiniteRows T (ρ w) (ρ o) (ρ F)) :=
  .ball o (.ex ((ball (o + 2) ((mem 0 1).iff (pair_mem 2 0 (F + 3)))).toPureFormula.and
    (.bex (w + 2) (PureFormula.hasInjectionIn 1 0))))

private theorem inHood_def (o C F Z W i j : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    InHood T (ρ o) (ρ C) (ρ F) (ρ Z) (ρ W) (ρ i) (ρ j)) :=
  .ball o ((pair_mem (i + 1) 0 (F + 1)).toPureFormula.imp
    (keepsAt_def (C + 1) (Z + 1) (W + 1) (i + 1) (j + 1) 0))

private theorem isCohesive_def (w o C : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    IsCohesive T (ρ w) (ρ o) (ρ C)) := by
  have hx := PureFormula.all.{u} (bex (o + 4) (ball (o + 5) ((mem 0 1).not.imp (bex (o + 6)
    ((pair_mem 1 0 5).iff (mem 0 3)).not)))).toPureFormula
  have h₁ := PureFormula.all.{u} (.all (.all ((hasFiniteRows_def (w + 3) (o + 3) 0).imp
    ((ball (o + 3) (ball 0 (sameAt_def 4 3 1 1 0))).toPureFormula.imp (hx.imp
      (.bex (o + 3) (.bex 0 (inHood_def (o + 5) (C + 5) 2 4 3 1 0))))))))
  have h₂ := PureFormula.all.{u} (.all ((hasFiniteRows_def (w + 2) (o + 2) 0).imp
    ((bex (o + 2) (ball (o + 3) (ball (o + 4)
      ((pair_mem 1 0 3).imp (mem 0 2))))).toPureFormula.imp
        (.bex (o + 2) (.bex 0 (inHood_def (o + 4) (C + 4) 2 3 3 0 1))))))
  have h₃ := PureFormula.all.{u} (.all (.ball (o + 2)
    ((ball (w + 3) (bex (o + 4) (sameAt_def 4 3 2 1 0).not)).toPureFormula.imp
      (.bex (o + 3) (.ball (w + 4) (.bex (w + 5) ((mem 1 0).toPureFormula.and
        (keepsAt_def (C + 6) 5 4 3 0 2).not)))))))
  exact (h₁.and (h₂.and h₃)).of_iff fun _ _ _ _ ↦
    ⟨fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, h₂, h₃⟩, fun h ↦ ⟨h.earlier, h.later, h.separate⟩⟩

private def Statement : Body.{0} := fun T w o _ _ _ _ ↦
  ∃ I ∈ T, ∃ R ∈ T, ∃ C ∈ T, IsSystem T w o I R C ∧ IsCohesive T w o C

private theorem statement_def : Expressible Statement :=
  .ex (.ex (.ex ((isSystem_def 8 7 2 1 0).and (isCohesive_def 8 7 0))))

/-- A closed sentence for the tree splitting principle. -/
theorem TreeSplittingIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ TreeSplittingIn M) :=
  MillerSyntax.closed statement_def TreeSplittingIn fun _ ↦ Iff.rfl

end TopologyByExample.Forcing.EfimovTree
