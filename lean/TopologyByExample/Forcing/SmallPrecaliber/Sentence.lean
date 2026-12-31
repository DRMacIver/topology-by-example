/-
Copyright (c) 2026 Deklan Webster, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
public import TopologyByExample.Forcing.Sentences.Closed
import TopologyByExample.Forcing.FormulaMeta.HTheta
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# The small precaliber principle

The small precaliber principle speaks about forcing posets of size at most `ℵ₁` with the countable
chain condition in which compatible conditions have a weakest common extension. If every condition
is compatible with members of a set `A` outside every countable part of `A`, then some filter
contains uncountably many members of `A`. The file defines the principle in a transitive model and
gives a sentence which expresses it.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
The sentence proof was refactored by Codex (OpenAI's AI model) under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- The small precaliber principle in `M`: in every ccc forcing poset of size at most `ℵ₁` with
weakest common extensions of compatible conditions, every set `A` of conditions that meets the
compatibility class of every condition outside every countable subset of `A` has an uncountable
subset contained in a filter. -/
def SmallPrecaliberIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ (poset : ForcingPoset M), HasCCC M poset → HasInjectionIn M poset.P (aleph1In M) →
    (∀ p ∈ poset.P, ∀ q ∈ poset.P, poset.Compat p q →
      ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q ∧
        ∀ s ∈ poset.P, poset.Le s p → poset.Le s q → poset.Le s r) →
    ∀ A ∈ M, A ⊆ poset.P →
      (∀ p ∈ poset.P, ∀ Z ∈ M, Z ⊆ A → IsCountableIn M Z →
        ∃ a ∈ A, a ∉ Z ∧ poset.Compat a p) →
      ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
        (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
        ∃ Z ∈ M, Z ⊆ A ∧ Z ⊆ H ∧ ¬ IsCountableIn M Z

variable {M : Set ZFSet.{u}} [TransitiveModel M]

open FormulaMeta

/-- Quantify over the data of the order. The subset hypothesis bounds the variables
in the transitivity clause, even though `ForcingPoset.le_trans` is unrestricted. -/
private theorem smallPrecaliber_iff : SmallPrecaliberIn M ↔
    ∀ P ∈ M, ∀ le ∈ M, ∀ one ∈ P, le ⊆ ZFSet.prod P P →
      (∀ p ∈ P, ZFSet.pair p p ∈ le) →
      (∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P,
        ZFSet.pair p q ∈ le → ZFSet.pair q r ∈ le → ZFSet.pair p r ∈ le) →
      (∀ p ∈ P, ZFSet.pair p one ∈ le) →
      HasCCCRel M P le → HasInjectionIn M P (aleph1In M) →
      (∀ p ∈ P, ∀ q ∈ P, (∃ r ∈ P, ZFSet.pair r p ∈ le ∧ ZFSet.pair r q ∈ le) →
        ∃ r ∈ P, ZFSet.pair r p ∈ le ∧ ZFSet.pair r q ∈ le ∧
          ∀ s ∈ P, ZFSet.pair s p ∈ le → ZFSet.pair s q ∈ le → ZFSet.pair s r ∈ le) →
      ∀ A ∈ M, A ⊆ P →
        (∀ p ∈ P, ∀ Z ∈ M, Z ⊆ A → IsCountableIn M Z →
          ∃ a ∈ A, a ∉ Z ∧ ∃ r ∈ P, ZFSet.pair r a ∈ le ∧ ZFSet.pair r p ∈ le) →
        ∃ H ∈ M, H ⊆ P ∧ one ∈ H ∧
          (∀ p ∈ H, ∀ q ∈ P, ZFSet.pair p q ∈ le → q ∈ H) ∧
          (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, ZFSet.pair r p ∈ le ∧ ZFSet.pair r q ∈ le) ∧
          ∃ Z ∈ M, Z ⊆ A ∧ Z ⊆ H ∧ ¬ IsCountableIn M Z := by
  constructor
  · intro h P hP le hle one hone hsub hrefl htrans htop
    exact h {
      P := P
      le := le
      one := one
      P_mem := hP
      le_mem := hle
      one_mem := TransitiveModel.trans hP hone
      one_mem_P := hone
      le_subset := hsub
      le_refl := hrefl
      le_trans := fun _ _ _ hpq hqr ↦ htrans _ (ZFSet.pair_mem_prod.mp (hsub hpq)).1
        _ (ZFSet.pair_mem_prod.mp (hsub hpq)).2 _ (ZFSet.pair_mem_prod.mp (hsub hqr)).2 hpq hqr
      le_one := htop }
  · intro h Q
    exact h Q.P Q.P_mem Q.le Q.le_mem Q.one Q.one_mem_P Q.le_subset Q.le_refl
      (fun _ _ _ _ _ _ hpq hqr ↦ Q.le_trans hpq hqr) Q.le_one

/-- One closed sentence expresses small precaliber in every transitive model. -/
theorem SmallPrecaliberIn.exists_sentence : HasSentence.{u} SmallPrecaliberIn := by
  refine HasSentence.of_realize ?_
  simp_rw [smallPrecaliber_iff]
  zf_sentence

/-- The sentence used in certificates over `ZFSet.{0}`. At higher universes use
`SmallPrecaliberIn.exists_sentence.{u}.choose`. -/
abbrev smallPrecaliberSentence : ZFFormula := SmallPrecaliberIn.exists_sentence.{0}.choose

theorem isSentence_smallPrecaliberSentence : smallPrecaliberSentence.IsSentence :=
  SmallPrecaliberIn.exists_sentence.{0}.choose_spec.1

theorem satisfies_smallPrecaliberSentence_iff :
    Satisfies M SmallPrecaliberIn.exists_sentence.{u}.choose ↔ SmallPrecaliberIn M :=
  SmallPrecaliberIn.exists_sentence.{u}.choose_spec.2 M

end TopologyByExample.Forcing
