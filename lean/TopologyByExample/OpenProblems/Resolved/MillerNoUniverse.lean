/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.MillerPrinciples
public import TopologyByExample.Forcing.Bridge.MillerPrinciplesBridge
public import TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
public import TopologyByExample.Forcing.Miller.Model
public import TopologyByExample.OpenProblems.Resolved.LeastUniverse

/-!
# Miller's principles in a model without universes

Reaping and grouping, in the form of the library's Miller principles, and `𝔡 ≠ ℵ₁` are statements
about sets of real numbers. So they are inherited by a Grothendieck universe of a transitive model.
Hence they hold in a countable transitive model without Grothendieck universes: either the Miller
extension has no universe, or its least universe is such a model.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.MillerNoUniverse

open Forcing LeastUniverse SelectionPrinciples

section Absoluteness

variable {M : Set ZFSet.{u}} [TransitiveModel M] {U : ZFSet.{u}} (hU : U ∈ M)
  (h : IsUniverseIn M U)
include hU h

omit [TransitiveModel M] in
omit hU in
/-- Members of the model that are subsets of members of a universe are in the universe. -/
theorem mem_of_subset {x y : ZFSet.{u}} (hy : y ∈ M) (hx : x ∈ U) (hyx : y ⊆ x) : y ∈ U :=
  (h.2 y hy).1 x hx hyx

omit h in
theorem mem_model {x : ZFSet.{u}} (hx : x ∈ U) : x ∈ M := TransitiveModel.trans hU hx

variable [TransitiveModel {x | x ∈ U}]

theorem powersetIn_eq {x : ZFSet.{u}} (hx : x ∈ U) :
    TransitiveModel.powersetIn {x | x ∈ U} x = TransitiveModel.powersetIn M x := by
  ext y
  rw [TransitiveModel.mem_powersetIn (M := {x | x ∈ U}) hx,
    TransitiveModel.mem_powersetIn (mem_model hU hx)]
  exact ⟨fun hy ↦ ⟨mem_model hU hy.1, hy.2⟩, fun hy ↦ ⟨mem_of_subset h hy.1 hx hy.2, hy.2⟩⟩

theorem omegaFunsIn_eq : omegaFunsIn {x | x ∈ U} = omegaFunsIn M := by
  have hW : ZFSet.omega.{u} ∈ {x | x ∈ U} := TransitiveModel.omega_mem
  rw [omegaFunsIn, omegaFunsIn, powersetIn_eq hU h (TransitiveModel.prod_mem hW hW)]

theorem hasInjectionIn_iff {a b : ZFSet.{u}} (ha : a ∈ U) (hb : b ∈ U) :
    HasInjectionIn {x | x ∈ U} a b ↔ HasInjectionIn M a b := by
  refine ⟨fun ⟨f, hf, hi⟩ ↦ ⟨f, mem_model hU hf, hi⟩, fun ⟨f, hf, hi⟩ ↦ ⟨f, ?_, hi⟩⟩
  have hp : ZFSet.prod a b ∈ {x | x ∈ U} := TransitiveModel.prod_mem ha hb
  exact mem_of_subset h hf hp hi.1.1

theorem aleph1In_eq : aleph1In {x | x ∈ U} = aleph1In M := by
  have hW : ZFSet.omega.{u} ∈ {x | x ∈ U} := TransitiveModel.omega_mem
  have h1 : aleph1In {x | x ∈ U} ∈ U := aleph1In_mem
  have h2 : aleph1In {x | x ∈ U} ∈ M := mem_model hU h1
  have ho : (aleph1In {x | x ∈ U}).IsOrdinal := isOrdinal_aleph1In
  have h3 : ¬ HasInjectionIn M (aleph1In {x | x ∈ U}) ZFSet.omega := fun h' ↦
    not_hasInjectionIn_cardSuccIn hW ((hasInjectionIn_iff hU h h1 hW).2 h')
  rcases ZFSet.IsOrdinal.mem_trichotomous ho (isOrdinal_aleph1In (M := M)) with h' | h' | h'
  · exact (h3 (hasInjectionIn_of_mem_cardSuccIn TransitiveModel.omega_mem h')).elim
  · exact h'
  · obtain ⟨f, hf, hi⟩ := hasInjectionIn_of_mem_cardSuccIn hW h'
    exact (not_hasInjectionIn_cardSuccIn (M := M) TransitiveModel.omega_mem
      ⟨f, mem_model hU hf, hi⟩).elim

theorem millerReapingIn (H : MillerReapingIn M) : MillerReapingIn {x | x ∈ U} := by
  have hW : ZFSet.omega.{u} ∈ {x | x ∈ U} := TransitiveModel.omega_mem
  obtain ⟨B, hB, hi, h1, h2⟩ := H
  have hBU : B ∈ U := by
    refine mem_of_subset h hB
      (TransitiveModel.powersetIn_mem (M := {x | x ∈ U}) hW) fun b hb ↦ ?_
    rw [powersetIn_eq hU h hW, TransitiveModel.mem_powersetIn TransitiveModel.omega_mem]
    exact ⟨TransitiveModel.trans hB hb, (h1 b hb).1⟩
  refine ⟨B, hBU, ?_, h1, ?_⟩
  · rw [hasInjectionIn_iff hU h hBU (aleph1In_mem (M := {x | x ∈ U})), aleph1In_eq hU h]
    exact hi
  · rw [powersetIn_eq hU h hW]
    exact h2

theorem millerGroupingIn (H : MillerGroupingIn M) : MillerGroupingIn {x | x ∈ U} := by
  have hW : ZFSet.omega.{u} ∈ {x | x ∈ U} := TransitiveModel.omega_mem
  intro D hD hi h1
  rw [hasInjectionIn_iff hU h hD (aleph1In_mem (M := {x | x ∈ U})), aleph1In_eq hU h] at hi
  rw [powersetIn_eq hU h hW, omegaFunsIn_eq hU h] at h1
  obtain ⟨b, hb, hbi, h2⟩ := H D (mem_model hU hD) hi h1
  exact ⟨b, mem_of_subset h hb hW hbi.1, hbi, h2⟩

theorem not_dominatingNumberEqAleph1In (H : ¬ DominatingNumberEqAleph1In M) :
    ¬ DominatingNumberEqAleph1In {x | x ∈ U} := by
  rintro ⟨D, hD, hi, hd⟩
  rw [hasInjectionIn_iff hU h hD (aleph1In_mem (M := {x | x ∈ U})), aleph1In_eq hU h] at hi
  refine H ⟨D, mem_model hU hD, hi, ?_⟩
  rw [IsDominatingIn, omegaFunsIn_eq hU h] at hd
  exact hd

end Absoluteness

/-- Some countable transitive model without universes satisfies the principles. -/
theorem exists_model : ∃ M : CTM.{u}, (MillerReapingIn M.carrier ∧ MillerGroupingIn M.carrier ∧
    ¬ DominatingNumberEqAleph1In M.carrier) ∧ ¬∃ U ∈ M.carrier, IsUniverseIn M.carrier U := by
  obtain ⟨M, h1, h2, h3⟩ := exists_ctm_millerPrinciples.{u}
  have h3' := h3.not_dominatingNumberEqAleph1In
  by_cases h : ∃ U ∈ M.carrier, IsUniverseIn M.carrier U
  · obtain ⟨U, ⟨hU, hUu⟩, hmin⟩ := ZFSet.mem_wf.has_min
      {U | U ∈ M.carrier ∧ IsUniverseIn M.carrier U} h
    have := transitiveModel hU hUu
    refine ⟨⟨{x | x ∈ U}, M.countable.mono fun x hx ↦ TransitiveModel.trans hU hx⟩,
      ⟨millerReapingIn hU hUu h1, millerGroupingIn hU hUu h2,
        not_dominatingNumberEqAleph1In hU hUu h3'⟩, ?_⟩
    rintro ⟨V, hV, hVu⟩
    exact hmin V ⟨TransitiveModel.trans hU hV, universe_of_universe hU hUu hV hVu⟩ hV
  · exact ⟨M, ⟨h1, h2, h3'⟩, h⟩

/-- Reaping, grouping and `𝔡 ≠ ℵ₁` are together consistent with the nonexistence of Grothendieck
universes. -/
def millerNoUniverseConsistentWithZFC :
    ConsistentWithZFC ((MillerReaping ∧ MillerGrouping ∧
      ¬ CardinalCharacteristics.dominatingNumber = Cardinal.aleph 1) ∧
        ¬∃ U : ZFSet.{0}, IsUniverseIn Set.univ U) where
  sentence := .and (.and MillerReapingIn.exists_sentence.choose
    (.and MillerGroupingIn.exists_sentence.choose (.not dominatingNumberEqAleph1Sentence)))
      LeastUniverse.exists_sentence.choose
  isSentence := by
    change max (max _ (max _ dominatingNumberEqAleph1Sentence.freeBound)) _ = 0
    rw [MillerReapingIn.exists_sentence.choose_spec.1,
      MillerGroupingIn.exists_sentence.choose_spec.1, isSentence_dominatingNumberEqAleph1Sentence,
      LeastUniverse.exists_sentence.choose_spec.1]
    rfl
  faithful := by
    refine and_congr (and_congr ((MillerReapingIn.exists_sentence.choose_spec.2 _).trans
      MillerReapingIn.univ_iff) (and_congr ((MillerGroupingIn.exists_sentence.choose_spec.2 _).trans
        MillerGroupingIn.univ_iff) (not_congr satisfies_dominatingNumberEqAleph1Sentence_univ_iff)))
      ?_
    refine (LeastUniverse.exists_sentence.choose_spec.2 Set.univ
      (fun _ _ _ _ ↦ trivial) trivial).trans ?_
    simp only [Set.mem_univ, true_and]
  model := by
    obtain ⟨M, ⟨h1, h2, h3⟩, h4⟩ := exists_model.{0}
    exact ⟨M, ⟨(MillerReapingIn.exists_sentence.choose_spec.2 _).2 h1,
      (MillerGroupingIn.exists_sentence.choose_spec.2 _).2 h2,
      fun h ↦ h3 (satisfies_dominatingNumberEqAleph1Sentence_iff.1 h)⟩,
      (LeastUniverse.exists_sentence.choose_spec.2 M.carrier TransitiveModel.trans
        (TransitiveModel.empty_mem _)).mpr h4⟩

end TopologyByExample.OpenProblems.Resolved.MillerNoUniverse
