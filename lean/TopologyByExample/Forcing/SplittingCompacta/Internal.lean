/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
import TopologyByExample.Forcing.Definability.PureNotions
import TopologyByExample.Forcing.Principles.Sentences

/-!
# Splitting reals with supports in a transitive model

The assumption that there are at least `𝔠` splitting reals with countable supports is stated for a
transitive model of ZFC, and expressed by a closed sentence of set theory.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel

/-- The set `E` consists of pairs of members of `κ`. -/
@[expose] def IsRel (κ E : ZFSet.{u}) : Prop := ∀ z ∈ E, ∃ x ∈ κ, ∃ y ∈ κ, z = ZFSet.pair x y

/-- The number `n` is the value under `L` of the first difference, below `δ`, of row `j` of `X`
from a row of `Y` before `γ`. -/
@[expose] def DiffAt (X L Y j γ δ n : ZFSet.{u}) : Prop :=
  ∃ d ∈ δ, ZFSet.pair d n ∈ L ∧ ∃ k ∈ γ, (ZFSet.pair j d ∈ X ↔ ZFSet.pair k d ∉ Y) ∧
    ∀ b ∈ d, (ZFSet.pair j b ∈ X ↔ ZFSet.pair k b ∈ Y)

/-- If the set of values of first differences is infinite, then row `i` of `r` splits it. -/
@[expose] def SplitsAt (w r i X L Y j γ δ : ZFSet.{u}) : Prop :=
  (∀ m ∈ w, ∃ n ∈ w, m ∈ n ∧ DiffAt X L Y j γ δ n) → ∀ m ∈ w,
    (∃ n ∈ w, m ∈ n ∧ DiffAt X L Y j γ δ n ∧ ZFSet.pair i n ∈ r) ∧
    ∃ n ∈ w, m ∈ n ∧ DiffAt X L Y j γ δ n ∧ ZFSet.pair i n ∉ r

/-- Rows of `r` with indices outside the supports split the sets read off from the data. -/
@[expose] def SplittingIn (M : Set ZFSet.{u}) (w o κ r N : ZFSet.{u}) : Prop :=
  ∀ A ∈ M, ∀ B ∈ M, ∀ C ∈ M, ∀ X ∈ M, ∀ L ∈ M, ∀ Y ∈ M,
    ZFSet.pair A X ∈ N → ZFSet.pair B L ∈ N → ZFSet.pair C Y ∈ N →
    ∀ i ∈ κ, i ∉ A → i ∉ B → i ∉ C → ∀ j ∈ o, ∀ γ ∈ o, ∀ δ ∈ o, SplitsAt w r i X L Y j γ δ

/-- The initial segment of `a` of length `δ` supports the restriction of `Z` to `δ`. -/
@[expose] def StageIn (M : Set ZFSet.{u}) (o N Z a f δ : ZFSet.{u}) : Prop :=
  (∃ ξ, ξ ∈ δ) ∧ (∀ ξ ∈ δ, ∀ η ∈ o, ZFSet.pair ξ η ∈ f → η ∈ δ) ∧
    ∃ A ∈ M, ∃ E ∈ M, ZFSet.pair A E ∈ N ∧ IsRel o E ∧ (∀ i ∈ A, ∃ ξ ∈ δ, ZFSet.pair ξ i ∈ a) ∧
      ∀ u ∈ δ, ∀ v ∈ δ, (ZFSet.pair u v ∈ E ↔ ZFSet.pair u v ∈ Z)

/-- Every binary relation on `ω₁` is supported by a sequence of indices. -/
@[expose] def SequenceIn (M : Set ZFSet.{u}) (o κ N : ZFSet.{u}) : Prop :=
  ∀ Z ∈ M, IsRel o Z → ∃ a ∈ M, ZFSet.IsFunc o κ a ∧ ∀ f ∈ M, ZFSet.IsFunc o o f →
    ∃ δ ∈ o, StageIn M o N Z a f δ

/-- The support requirements on the given family of splitting reals. -/
@[expose] def HasSupportsIn (M : Set ZFSet.{u}) (w o κ r N : ZFSet.{u}) : Prop :=
  (∀ E ∈ M, IsRel o E → HasInjectionIn M E w →
    ∃ A ∈ M, A ⊆ κ ∧ HasInjectionIn M A w ∧ ZFSet.pair A E ∈ N) ∧
  SplittingIn M w o κ r N ∧ SequenceIn M o κ N

/-- The model has at least `𝔠` splitting reals with countable supports. -/
@[expose] def SupportedSplittingIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ κ ∈ M, ∃ r ∈ M, ∃ N ∈ M, HasInjectionIn M (powersetIn M ZFSet.omega) κ ∧
    HasSupportsIn M ZFSet.omega (aleph1In M) κ r N

open PureDelta0 MillerSyntax

private theorem isRel_def (o E : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsRel (ρ o) (ρ E)) :=
  ball E (bex (o + 1) (bex (o + 2) (isPair 1 0 2)))

private theorem diffAt_def (X L Y j γ δ n : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    DiffAt (ρ X) (ρ L) (ρ Y) (ρ j) (ρ γ) (ρ δ) (ρ n)) :=
  bex δ ((pair_mem 0 (n + 1) (L + 1)).and (bex (γ + 1)
    (((pair_mem (j + 2) 1 (X + 2)).iff (pair_mem 0 1 (Y + 2)).not).and
      (ball 1 ((pair_mem (j + 3) 0 (X + 3)).iff (pair_mem 1 0 (Y + 3)))))))

private theorem splitsAt_def (w r i X L Y j γ δ : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    SplitsAt (ρ w) (ρ r) (ρ i) (ρ X) (ρ L) (ρ Y) (ρ j) (ρ γ) (ρ δ)) := by
  have h (k : ℕ) := diffAt_def.{u} (X + k) (L + k) (Y + k) (j + k) (γ + k) (δ + k) 0
  exact (ball w (bex (w + 1) ((mem 1 0).and (h 2)))).imp (ball w
    ((bex (w + 1) ((mem 1 0).and ((h 2).and (pair_mem (i + 2) 0 (r + 2))))).and
      (bex (w + 1) ((mem 1 0).and ((h 2).and (pair_mem (i + 2) 0 (r + 2)).not)))))

private theorem splittingIn_def (w o κ r N : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      SplittingIn T (ρ w) (ρ o) (ρ κ) (ρ r) (ρ N)) := by
  have h := ball (κ + 6) ((mem 0 6).not.imp ((mem 0 5).not.imp ((mem 0 4).not.imp
    (ball (o + 7) (ball (o + 8) (ball (o + 9)
      (splitsAt_def.{u} (w + 10) (r + 10) 3 6 5 4 2 1 0)))))))
  exact .all (.all (.all (.all (.all (.all ((pair_mem 5 2 (N + 6)).imp
    ((pair_mem 4 1 (N + 6)).imp ((pair_mem 3 0 (N + 6)).imp h))).toPureFormula)))))

private theorem stageIn_def (o N Z a f δ : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      StageIn T (ρ o) (ρ N) (ρ Z) (ρ a) (ρ f) (ρ δ)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ, ξ ∈ ρ δ) :=
    (bex δ (eq 0 0)).of_iff fun ρ ↦ ⟨fun ⟨x, hx, _⟩ ↦ ⟨x, hx⟩, fun ⟨x, hx⟩ ↦ ⟨x, hx, rfl⟩⟩
  have h₁ := ball.{u} δ (ball (o + 1) ((pair_mem 1 0 (f + 2)).imp (mem 0 (δ + 2))))
  have h₂ := ball.{u} 1 (bex (δ + 3) (pair_mem 0 1 (a + 4)))
  have h₃ := ball.{u} (δ + 2) (ball (δ + 3) ((pair_mem 1 0 2).iff (pair_mem 1 0 (Z + 4))))
  exact h.toPureFormula.and (h₁.toPureFormula.and (.ex (.ex ((pair_mem 1 0 (N + 2)).and
    ((isRel_def (o + 2) 0).and (h₂.and h₃))).toPureFormula)))

private theorem sequenceIn_def (o κ N : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ SequenceIn T (ρ o) (ρ κ) (ρ N)) :=
  .all ((isRel_def (o + 1) 0).toPureFormula.imp (.ex
    ((isFunc (o + 2) (κ + 2) 0).toPureFormula.and (.all
      ((isFunc (o + 3) (o + 3) 0).toPureFormula.imp
        (.bex (o + 3) (stageIn_def (o + 4) (N + 4) 3 2 1 0)))))))

/-- The support requirements are expressible with the family and relation as parameters. -/
theorem HasSupportsIn.pureFormula (w o κ r N : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      HasSupportsIn T (ρ w) (ρ o) (ρ κ) (ρ r) (ρ N)) := by
  have h := PureFormula.all ((isRel_def.{u} (o + 1) 0).toPureFormula.imp
    ((PureFormula.hasInjectionIn 0 (w + 1)).imp
    (.ex ((subset 0 (κ + 2)).toPureFormula.and
      ((PureFormula.hasInjectionIn 0 (w + 2)).and (pair_mem 0 1 (N + 2)).toPureFormula)))))
  exact h.and ((splittingIn_def w o κ r N).and (sequenceIn_def o κ N))

private def Statement : Body.{0} := fun T w o P _ _ _ ↦
  ∃ κ ∈ T, ∃ r ∈ T, ∃ N ∈ T, HasInjectionIn T P κ ∧ HasSupportsIn T w o κ r N

private theorem statement_def : Expressible Statement :=
  .ex (.ex (.ex ((PureFormula.hasInjectionIn 6 2).and (HasSupportsIn.pureFormula 8 7 2 1 0))))

/-- A closed sentence for the existence of at least `𝔠` splitting reals with supports. -/
theorem SupportedSplittingIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ SupportedSplittingIn M) :=
  MillerSyntax.closed statement_def SupportedSplittingIn fun _ ↦ Iff.rfl

end TopologyByExample.Forcing.SplittingCompacta
