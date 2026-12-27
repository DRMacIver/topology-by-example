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
# The fan guessing principle in a transitive model

The internal form of `TopologyByExample.Capturing.FanGuessing`. Let `w` be the set of natural
numbers and `o` the first uncountable ordinal of a transitive model.

* The guesses are given by two sets `S` and `V` of triples. A triple `(a, k, (n, r))` in `S` says
  that `(n, r)` is the pair guessed at `a` for `k`, and a triple `(a, n, z)` in `V` that the finite
  set `z` is a member of the finite set with number `n` which is guessed at `a`.
* A task is a set of triples `(δ, h, (e, B))`, where `h` is the pair of the restrictions of `S` and
  `V` to `δ`. The function `e` serves for reading subsets of `δ`, and `B` consists of the triples
  `(k, (n, r), (i, z))` for which `z` is a forbidden part below `i`.

A closed sentence expresses the principle in all transitive models.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Capturing

open TransitiveModel Runs

/-- The first member of the pair `u` belongs to `δ`. -/
@[expose] def Starts (δ u : ZFSet.{u}) : Prop := ∃ a ∈ δ, ∃ t ∈ u, ∃ q ∈ t, u = ZFSet.pair a q

/-- The set `s` is the restriction of `S` to `δ`. -/
@[expose] def Restricts (δ S s : ZFSet.{u}) : Prop :=
  (∀ u ∈ s, u ∈ S ∧ Starts δ u) ∧ ∀ u ∈ S, Starts δ u → u ∈ s

/-- The set `y` is read from `f` by means of `e`. -/
@[expose] def Reads (w e δ f y : ZFSet.{u}) : Prop :=
  y ⊆ w ∧ ∀ i ∈ w, i ∈ y ↔ ∃ ξ ∈ δ, ZFSet.pair i ξ ∈ e ∧ ξ ∈ f

/-- The set `z` is the part of `y` below `n`. -/
@[expose] def PartAt (y n z : ZFSet.{u}) : Prop := z ⊆ n ∧ ∀ j ∈ n, j ∈ z ↔ j ∈ y

/-- No part of `y` is forbidden for `k` and `p`. -/
@[expose] def AdmitsAt (M : Set ZFSet.{u}) (w B k p y : ZFSet.{u}) : Prop :=
  ∀ i ∈ w, ∀ z ∈ M, ∀ c ∈ M, PartAt y i z → c = ZFSet.pair i z → ¬ Tr B k p c

/-- The sets `S` and `V` give a guess at each member of `o`. -/
structure IsGuess (M : Set ZFSet.{u}) (w o S V : ZFSet.{u}) : Prop where
  /-- There is one pair for each number. -/
  value : ∀ a ∈ o, ∀ k ∈ w, ∃ n ∈ w, ∃ r ∈ w, ∃ p ∈ M, p = ZFSet.pair n r ∧ Tr S a k p ∧
    ∀ p' ∈ M, Tr S a k p' → p' = p
  /-- The members of `S`. -/
  left : ∀ u ∈ S, ∃ a ∈ o, ∃ k ∈ w, ∃ n ∈ w, ∃ r ∈ w, ∃ p ∈ M, ∃ q ∈ M, p = ZFSet.pair n r ∧
    q = ZFSet.pair k p ∧ u = ZFSet.pair a q
  /-- The members of `V`. -/
  right : ∀ u ∈ V, ∃ a ∈ o, ∃ n ∈ w, ∃ z ∈ M, ∃ q ∈ M, z ⊆ n ∧ q = ZFSet.pair n z ∧
    u = ZFSet.pair a q

/-- The finite set with number `n` which is guessed at `δ` has at most `log₂ (log₂ k)` members. -/
@[expose] def SmallAt (M : Set ZFSet.{u}) (V δ n k : ZFSet.{u}) : Prop :=
  ∃ W ∈ M, ∃ X ∈ M, ∃ Y ∈ M, (∀ z ∈ M, z ∈ W ↔ Tr V δ n z) ∧ (∀ u ∈ M, u ∈ X ↔ u ⊆ W) ∧
    (∀ u ∈ M, u ∈ Y ↔ u ⊆ X) ∧ HasInjectionIn M Y k

/-- The guess at `δ` is correct for the subsets `f` and `x` of `o`. -/
structure IsCorrect (M : Set ZFSet.{u}) (w o S V e B δ f x : ZFSet.{u}) : Prop where
  /-- Infinitely many of the closed collections are guessed. -/
  event : ∀ y ∈ M, Reads w e δ f y →
    (∀ k ∈ w, ∃ n ∈ w, ∃ r ∈ w, ∃ p ∈ M, p = ZFSet.pair n r ∧ AdmitsAt M w B k p y) →
      ∀ m ∈ w, ∃ k ∈ w, m ∈ k ∧ ∃ p ∈ M, Tr S δ k p ∧ AdmitsAt M w B k p y
  /-- The initial parts are guessed. -/
  part_mem : ∀ y ∈ M, Reads w e δ x y → ∀ n ∈ w, ∃ z ∈ M, PartAt y n z ∧ Tr V δ n z
  /-- There are only few guesses for the initial parts. -/
  narrow : ∀ d ∈ o, (d ∈ δ ∨ d = δ) → ∃ m ∈ w, ∀ k ∈ w, m ∈ k → ∀ n ∈ w, ∀ r ∈ w, ∀ p ∈ M,
    p = ZFSet.pair n r → Tr S d k p → (k ∈ n ∨ k = n) → SmallAt M V δ n k

/-- The guesses solve the task `Q`. -/
@[expose] def Solves (M : Set ZFSet.{u}) (w o Q S V : ZFSet.{u}) : Prop :=
  ∀ f ∈ M, f ⊆ o → ∀ x ∈ M, x ⊆ o → ∀ g ∈ M, ZFSet.IsFunc o o g → ∃ δ ∈ o, (∃ ξ ∈ δ, ξ = ξ) ∧
    (∀ ξ ∈ δ, ∀ η ∈ o, ZFSet.pair ξ η ∈ g → η ∈ δ) ∧
    ∀ s ∈ M, ∀ v ∈ M, ∀ e ∈ M, ∀ B ∈ M, ∀ h ∈ M, ∀ c ∈ M, Restricts δ S s → Restricts δ V v →
      h = ZFSet.pair s v → c = ZFSet.pair e B → Tr Q δ h c → IsCorrect M w o S V e B δ f x

/-- The fan guessing principle holds in the model. -/
@[expose] def FanGuessingIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ Q ∈ M, (∀ δ ∈ aleph1In M, ∀ h ∈ M, ∀ c ∈ M, ∀ c' ∈ M, Tr Q δ h c → Tr Q δ h c' → c = c') →
    ∃ S ∈ M, ∃ V ∈ M, IsGuess M ZFSet.omega (aleph1In M) S V ∧
      Solves M ZFSet.omega (aleph1In M) Q S V

/-! ### A sentence -/

open PureDelta0 MillerSyntax SparseAgreementIn

private theorem starts_def (δ u : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Starts (ρ δ) (ρ u)) :=
  bex δ (bex (u + 1) (bex 0 (isPair 2 0 (u + 3))))

private theorem restricts_def (δ S s : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Restricts (ρ δ) (ρ S) (ρ s)) :=
  (ball s ((mem 0 (S + 1)).and (starts_def (δ + 1) 0))).and
    (ball S ((starts_def (δ + 1) 0).imp (mem 0 (s + 1))))

private theorem reads_def (w e δ f y : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Reads (ρ w) (ρ e) (ρ δ) (ρ f) (ρ y)) :=
  (subset y w).and (ball w ((mem 0 (y + 1)).iff
    (bex (δ + 1) ((pair_mem 1 0 (e + 2)).and (mem 0 (f + 2))))))

theorem partAt_def (y n z : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ PartAt (ρ y) (ρ n) (ρ z)) :=
  (subset z n).and (ball n ((mem 0 (z + 1)).iff (mem 0 (y + 1))))

private theorem admitsAt_def (w B k p y : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    AdmitsAt T (ρ w) (ρ B) (ρ k) (ρ p) (ρ y)) :=
  .ball w (.all (.all ((partAt_def (y + 3) 2 1).imp ((isPair 2 1 0).imp
    (delta0_tr (B + 3) (k + 3) (p + 3) 0).not)).toPureFormula))

private theorem isGuess_def (w o S V : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    IsGuess T (ρ w) (ρ o) (ρ S) (ρ V)) := by
  have h₁ := PureFormula.ball.{u} o (.ball (w + 1) (.bex (w + 2) (.bex (w + 3) (.ex
    ((isPair 2 1 0).toPureFormula.and ((delta0_tr (S + 5) 4 3 0).toPureFormula.and
      (.all ((delta0_tr (S + 6) 5 4 0).imp (eq 0 1)).toPureFormula)))))))
  have h₂ := PureFormula.ball.{u} S (.bex (o + 1) (.bex (w + 2) (.bex (w + 3) (.bex (w + 4)
    (.ex (.ex ((isPair 3 2 1).and ((isPair 4 1 0).and (isPair 5 0 6))).toPureFormula))))))
  have h₃ := PureFormula.ball.{u} V (.bex (o + 1) (.bex (w + 2)
    (.ex (.ex ((subset 1 2).and ((isPair 2 1 0).and (isPair 3 0 4))).toPureFormula))))
  exact (h₁.and (h₂.and h₃)).of_iff fun _ _ _ _ ↦
    ⟨fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, h₂, h₃⟩, fun h ↦ ⟨h.value, h.left, h.right⟩⟩

private theorem smallAt_def (V δ n k : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    SmallAt T (ρ V) (ρ δ) (ρ n) (ρ k)) :=
  .ex (.ex (.ex ((PureFormula.all
    ((mem 0 3).iff (delta0_tr (V + 4) (δ + 4) (n + 4) 0)).toPureFormula).and
      ((PureFormula.all ((mem 0 2).iff (subset 0 3)).toPureFormula).and
        ((PureFormula.all ((mem 0 1).iff (subset 0 2)).toPureFormula).and
          (PureFormula.hasInjectionIn 0 (k + 3)))))))

theorem isCorrect_def (w o S V e B δ f x : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      IsCorrect T (ρ w) (ρ o) (ρ S) (ρ V) (ρ e) (ρ B) (ρ δ) (ρ f) (ρ x)) := by
  have h₁ := PureFormula.all.{u} ((reads_def (w + 1) (e + 1) (δ + 1) (f + 1) 0).toPureFormula.imp
    ((PureFormula.ball (w + 1) (.bex (w + 2) (.bex (w + 3) (.ex ((isPair 2 1 0).toPureFormula.and
      (admitsAt_def (w + 5) (B + 5) 3 0 4)))))).imp (.ball (w + 1) (.bex (w + 2)
        ((mem 1 0).toPureFormula.and (.ex ((delta0_tr (S + 4) (δ + 4) 1 0).toPureFormula.and
          (admitsAt_def (w + 4) (B + 4) 1 0 3))))))))
  have h₂ := PureFormula.all.{u} ((reads_def (w + 1) (e + 1) (δ + 1) (x + 1) 0).toPureFormula.imp
    (.ball (w + 1) (.ex ((partAt_def 2 1 0).and
      (delta0_tr (V + 3) (δ + 3) 1 0)).toPureFormula)))
  have h₃ := PureFormula.ball.{u} o (((mem 0 (δ + 1)).or (eq 0 (δ + 1))).toPureFormula.imp
    (.bex (w + 1) (.ball (w + 2) ((mem 1 0).toPureFormula.imp (.ball (w + 3) (.ball (w + 4)
      (.all ((isPair 2 1 0).toPureFormula.imp ((delta0_tr (S + 6) 5 3 0).toPureFormula.imp
        (((mem 3 2).or (eq 3 2)).toPureFormula.imp (smallAt_def (V + 6) (δ + 6) 2 3)))))))))))
  exact (h₁.and (h₂.and h₃)).of_iff fun _ _ _ _ ↦
    ⟨fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, h₂, h₃⟩, fun h ↦ ⟨h.event, h.part_mem, h.narrow⟩⟩

private theorem solves_def (w o Q S V : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    Solves T (ρ w) (ρ o) (ρ Q) (ρ S) (ρ V)) := by
  -- the variables are f, x, g, δ, s, v, e, B, h, c
  have h := PureFormula.all.{u} (.all (.all (.all (.all (.all
    ((restricts_def 6 (S + 10) 5).toPureFormula.imp ((restricts_def 6 (V + 10) 4).toPureFormula.imp
      ((isPair 5 4 1).toPureFormula.imp ((isPair 3 2 0).toPureFormula.imp
        ((delta0_tr (Q + 10) 6 1 0).toPureFormula.imp
          (isCorrect_def (w + 10) (o + 10) (S + 10) (V + 10) 3 2 6 9 8)))))))))))
  have h' := (bex.{u} 0 (eq 0 0)).toPureFormula.and
    ((ball 0 (ball (o + 5) ((pair_mem 1 0 3).imp (mem 0 2)))).toPureFormula.and h)
  exact .all ((subset 0 (o + 1)).toPureFormula.imp (.all ((subset 0 (o + 2)).toPureFormula.imp
    (.all ((isFunc (o + 3) (o + 3) 0).toPureFormula.imp (.bex (o + 3) h'))))))

private def Statement : Body.{0} := fun T w o _ _ _ _ ↦
  ∀ Q ∈ T, (∀ δ ∈ o, ∀ h ∈ T, ∀ c ∈ T, ∀ c' ∈ T, Tr Q δ h c → Tr Q δ h c' → c = c') →
    ∃ S ∈ T, ∃ V ∈ T, IsGuess T w o S V ∧ Solves T w o Q S V

private theorem statement_def : Expressible Statement := by
  have h := PureFormula.ball.{0} 5 (.all (.all (.all ((delta0_tr 4 3 2 1).imp
    ((delta0_tr 4 3 2 0).imp (eq 1 0))).toPureFormula)))
  exact .all (h.imp (.ex (.ex ((isGuess_def 8 7 1 0).and (solves_def 8 7 2 1 0)))))

/-- A closed sentence for the fan guessing principle. -/
theorem FanGuessingIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ FanGuessingIn M) :=
  MillerSyntax.closed statement_def FanGuessingIn fun _ ↦ Iff.rfl

end TopologyByExample.Forcing.Capturing
