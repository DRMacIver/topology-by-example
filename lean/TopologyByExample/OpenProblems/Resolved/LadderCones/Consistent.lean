/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.ModelTheory.Skolem
public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.Model.Countable
public import TopologyByExample.OpenProblems.Resolved.LadderCones.Poset
public import TopologyByExample.OpenProblems.Resolved.LadderCones.Transfer

/-!
# The ladder principle is consistent

The forcing statement of `LadderCones.Sentence` is a sentence which is true
in the universe. By the theorem of Löwenheim and Skolem and the Mostowski collapse there is a
countable transitive model satisfying the same sentences as the universe. A generic extension of
this model satisfies the ladder principle. Hence the ladder principle is consistent with ZFC.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.LadderCones

open Forcing

/-- There is a countable transitive model which satisfies the same sentences as the universe. -/
theorem exists_elementary_ctm : ∃ M : CTM.{0}, ∀ φ : ZFFormula, φ.IsSentence →
    (Satisfies M.carrier φ ↔ Satisfies (univ : Set ZFSet.{0}) φ) := by
  have hinf : Infinite ZFSet.{0} := Infinite.of_injective zfNat zfNat_injective
  have h₂ : Cardinal.lift.{0} #(∅ : Set ZFSet.{0}) ≤
      Cardinal.lift.{1} (Cardinal.aleph0 : Cardinal.{0}) := by simp
  have h₃ : Cardinal.lift.{0} setLang.card ≤
      Cardinal.lift.{0} (Cardinal.aleph0 : Cardinal.{0}) := by
    simpa using setLang_card_le_aleph0
  have h₄ : Cardinal.lift.{1} (Cardinal.aleph0 : Cardinal.{0}) ≤
      Cardinal.lift.{0} #ZFSet.{0} := by simp
  obtain ⟨S, -, hcard⟩ := FirstOrder.Language.exists_elementarySubstructure_card_eq
    (L := setLang) (M := ZFSet.{0}) ∅ Cardinal.aleph0 le_rfl h₂ h₃ h₄
  have hS : (S : Set ZFSet.{0}).Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable]
    have : #S = Cardinal.aleph0 := by simpa using hcard
    exact this.le
  have hM : TransitiveModel (mostowskiCollapse (S : Set ZFSet.{0}) '' (S : Set ZFSet.{0})) :=
    transitiveModel_mostowskiCollapse_elementarySubstructure S
  refine ⟨⟨mostowskiCollapse (S : Set ZFSet.{0}) '' (S : Set ZFSet.{0}), hS.image _⟩, fun φ hφ ↦ ?_⟩
  have hne : ∃ x, x ∈ (S : Set ZFSet.{0}) := by
    obtain ⟨_, x, hx, -⟩ := TransitiveModel.nonempty
      (M := mostowskiCollapse (S : Set ZFSet.{0}) '' (S : Set ZFSet.{0}))
    exact ⟨x, hx⟩
  obtain ⟨x, hx⟩ := hne
  have h₁ := realize_mostowskiCollapse_image (isExtensionalIn_elementarySubstructure S) φ
    (fun _ ↦ x) fun _ ↦ hx
  have h₂ := realize_elementarySubstructure_iff S φ (fun _ ↦ x) fun _ ↦ hx
  exact (realize_of_isSentence hφ _).symm.trans (h₁.trans (h₂.trans (realize_of_isSentence hφ _)))

/-- The ladder principle in the universe. -/
def LadderPrinciple : Prop := LadderIn (univ : Set ZFSet.{0})

/-- The ladder principle is consistent with ZFC. -/
theorem nonempty_consistent_ladderPrinciple : Nonempty (ConsistentWithZFC LadderPrinciple) := by
  obtain ⟨φ, hφ, h⟩ := exists_ladder_sentence
  obtain ⟨ψ, hψ, h'⟩ := exists_forcing_sentence
  obtain ⟨M, hM⟩ := exists_elementary_ctm
  have : TransitiveModel M.carrier := M.model
  obtain ⟨N, hN⟩ := exists_ladder_model M ((h' _).1 ((hM ψ hψ).2 ((h' _).2 forcingIn_univ)))
  have : TransitiveModel N.carrier := N.model
  exact ⟨⟨φ, hφ, h _, N, (h _).2 hN⟩⟩

/-- A certificate for the consistency of the ladder principle. -/
noncomputable def ladderPrincipleConsistentWithZFC : ConsistentWithZFC LadderPrinciple :=
  nonempty_consistent_ladderPrinciple.some

end TopologyByExample.LadderCones
