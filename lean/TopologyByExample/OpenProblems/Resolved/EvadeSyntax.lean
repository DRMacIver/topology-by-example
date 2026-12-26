/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.EvadeModel
import all TopologyByExample.Forcing.CohenEscape.Syntax
import all TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax

/-!
# A closed sentence for the evasion principle

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenEvade

open PureDelta0 MillerSyntax CohenEscape

private def EvadeAt (T : Set ZFSet.{u}) (w W R g X a t : ZFSet.{u}) : Prop :=
  (∀ n ∈ w, ∃ k ∈ w, OfferAt T w R X t n k) →
    ∀ N ∈ w, ∃ n ∈ w, n ∉ N ∧ ∃ k ∈ w, OfferAt T w R X t n k ∧ AboveAt w W g a n k

private theorem evade_def (w W R g X a t : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      EvadeAt T (ρ w) (ρ W) (ρ R) (ρ g) (ρ X) (ρ a) (ρ t)) := by
  have ht := PureFormula.ball w (PureFormula.bex (w + 1)
    (offer_def (w + 2) (R + 2) (X + 2) (t + 2) 1 0))
  have he := PureFormula.ball w (PureFormula.bex (w + 1)
    ((mem 0 1).not.toPureFormula.and (PureFormula.bex (w + 2)
      ((offer_def (w + 3) (R + 3) (X + 3) (t + 3) 1 0).and
        (above_def (w + 3) (W + 3) (g + 3) (a + 3) 1 0).toPureFormula))))
  exact ht.imp he

private def Statement : Body.{0} := fun T w κ _ W _ _ ↦
  ∀ R ∈ T, ∃ g ∈ T, ZFSet.IsFunc κ W g ∧
    ∀ X ∈ T, ∀ δ ∈ κ, X ⊆ δ → ∃ a ∈ κ, ∀ t ∈ κ, EvadeAt T w W R g X a t

private theorem statement_def : Expressible Statement :=
  PureFormula.all (PureFormula.ex ((isFunc 6 4 0).toPureFormula.and
    (PureFormula.all (PureFormula.ball 7 ((subset 1 0).toPureFormula.imp
      (PureFormula.bex 8 (PureFormula.ball 9 (evade_def 11 8 5 4 3 1 0))))))))

private theorem statement_iff (T : Set ZFSet.{0}) [TransitiveModel T] :
    Interpreted Statement T ↔ EvadeIn T := by
  unfold Interpreted Statement EvadeIn
  refine forall_congr' fun R ↦ imp_congr_right fun _ ↦ exists_congr fun g ↦ ?_
  rw [TransitiveModel.mem_funsIn aleph1In_mem omegaFunsIn_mem, and_assoc]
  refine and_congr_right fun _ ↦ and_congr_right fun hg ↦ forall_congr' fun X ↦
    imp_congr_right fun _ ↦ forall_congr' fun δ ↦ imp_congr_right fun _ ↦
    imp_congr_right fun _ ↦ exists_congr fun a ↦ and_congr_right fun ha ↦
    forall_congr' fun t ↦ imp_congr_right fun ht ↦ ?_
  simp only [EvadeAt, offer_iff ht]
  refine imp_congr_right fun _ ↦ forall_congr' fun N ↦
    imp_congr_right fun _ ↦ exists_congr fun n ↦ and_congr_right fun hn ↦
    and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ above_iff hg ha hn

/-- A single first-order sentence expresses the evasion principle in every transitive model. -/
public theorem exists_sentence : ∃ σ : ZFFormula, σ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M σ ↔ EvadeIn M) :=
  MillerSyntax.closed statement_def EvadeIn statement_iff

end TopologyByExample.Forcing.CohenEvade
