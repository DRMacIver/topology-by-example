/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.BaseSyntax
import TopologyByExample.Forcing.Bridge.AgreementInSyntax
import TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax

/-!
# A sentence for the small-space discrete-subspace principle

A convergent subsequence is specified by two graphs and its limit.
This states the weak conclusion used from the revised Dow–Tall construction
without any countability assumption on local bases.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SmallCompact

open PureDelta0 SparseAgreementIn

/-- Strict increase of a map on the natural numbers. -/
def IncreasingAt (w r : ZFSet.{u}) : Prop :=
  ∀ n ∈ w, ∀ m ∈ w, n ∈ m → ∀ i ∈ w, ZFSet.pair n i ∈ r →
    ∀ j ∈ w, ZFSet.pair m j ∈ r → i ∈ j

/-- The subsequence specified by r converges to x. -/
def ConvergesAt (w X B f x r : ZFSet.{u}) : Prop :=
  ∀ U ∈ B, x ∈ U → ∃ m ∈ w, ∀ n ∈ w, m ∈ n →
    ∀ j ∈ w, ZFSet.pair n j ∈ r → ∀ y ∈ X, ZFSet.pair j y ∈ f → y ∈ U

/-- Every sequence has a converging subsequence. -/
def SequentialAt (T : Set ZFSet.{u}) (w X B : ZFSet.{u}) : Prop :=
  ∀ f ∈ T, ZFSet.IsFunc w X f → ∃ x ∈ X, ∃ r ∈ T, ZFSet.IsFunc w w r ∧
    IncreasingAt w r ∧ ConvergesAt w X B f x r

/-- The small-space principle with explicit ordinal parameters. -/
def Principle (T : Set ZFSet.{u}) (w κ : ZFSet.{u}) : Prop :=
  ∀ X ∈ T, ∀ B ∈ T, HasInjectionIn T B κ →
    (BaseAt X B ∧ SeparatedAt X B ∧ RegularAt X B) →
    SequentialAt T w X B → ThinAt T w X B → CompactAt T w X B

/-- The internal reading of the small-space principle. -/
def InModel (T : Set ZFSet.{u}) [TransitiveModel T] : Prop :=
  Principle T ZFSet.omega (aleph1In T)

private theorem inc_def (w r : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IncreasingAt (ρ w) (ρ r)) :=
  ball w (ball (w+1) ((mem 1 0).imp (ball (w+2) ((pair_mem 2 0 (r+3)).imp
    (ball (w+3) ((pair_mem 2 0 (r+4)).imp (mem 1 0)))))))

private theorem conv_def (w X B f x r : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ConvergesAt (ρ w) (ρ X) (ρ B) (ρ f) (ρ x) (ρ r)) :=
  ball B ((mem (x+1) 0).imp (bex (w+1) (ball (w+2) ((mem 1 0).imp
    (ball (w+3) ((pair_mem 1 0 (r+4)).imp
      (ball (X+4) ((pair_mem 1 0 (f+5)).imp (mem 0 4)))))))))

private theorem seq_def (w X B : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦ SequentialAt T (ρ w) (ρ X) (ρ B)) :=
  PureFormula.all ((isFunc (w+1) (X+1) 0).toPureFormula.imp
    (PureFormula.bex (X+1) (PureFormula.ex ((isFunc (w+3) (w+3) 0).and
      ((inc_def (w+3) 0).and (conv_def (w+3) (X+3) (B+3) 2 1 0))).toPureFormula)))

/-- A closed first-order sentence in the language of set theory. -/
theorem sentence_exists : ∃ σ : ZFFormula, σ.IsSentence ∧
    ∀ T : Set ZFSet.{0}, ∀ [TransitiveModel T], Satisfies T σ ↔ InModel T :=
  MillerSyntax.closed (E := fun T w κ _ _ _ _ ↦ Principle T w κ)
    (PureFormula.all (PureFormula.all ((PureFormula.hasInjectionIn 0 6).imp
      ((tests_def 1 0).toPureFormula.imp ((seq_def 7 1 0).imp
        ((thin_def 7 1 0).imp (compact_def 7 1 0)))))))
    InModel fun _ ↦ Iff.rfl

end TopologyByExample.Forcing.SmallCompact
