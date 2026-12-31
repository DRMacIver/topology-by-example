/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Heavy

/-!
# No Souslin tree in a measure extension of a model of Martin's axiom

For a name for a Souslin relation, the alternative of a heavy pair of functions
contradicts the absence of uncountable chains. Thus acceptable sequences satisfy
the countable chain condition. Martin's axiom now gives an unbounded set covered
on finite parts by acceptable sequences. The resulting free set contradicts the
absence of uncountable antichains.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {p₀ E : ZFSet.{u}}

/-- Forget the Souslin hypothesis, retaining the regular name. -/
theorem IsForcedRelation.toRelationName (h₀ : IsForcedRelation M P p₀ E) :
    IsRelationName M P p₀ E :=
  ⟨h₀.mem_P, h₀.mem, h₀.regular⟩

include m

/-- For a Souslin relation, acceptable sequences satisfy the countable chain condition. -/
theorem IsForcedRelation.acceptableCCC (h₀ : IsForcedRelation M P p₀ E)
    (hP : HasCCC M.carrier P) : AcceptableCCC m p₀ E := by
  by_contra h
  obtain ⟨f, g, U, J, R, hh⟩ := h₀.toRelationName.exists_isHeavy m h
  exact h₀.false_of_large m hP hh.f_mem hh.f_func hh.g_mem hh.g_func hh.ultra hh.J_mem
    hh.J_subset hh.J_unbounded hh.f_tendsto R hh.heavy

/-- A family of pairwise incompatible acceptable sequences is countable. -/
theorem isCountableIn_of_acceptable (h₀ : IsForcedRelation M P p₀ E)
    (hP : HasCCC M.carrier P) {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hAa : ∀ s ∈ A, Acceptable m p₀ E s)
    (hno : ∀ s ∈ A, ∀ t ∈ A, s ≠ t → ∀ v, Acceptable m p₀ E v → ran s ⊆ ran v → ¬ ran t ⊆ ran v) :
    IsCountableIn M.carrier A :=
  h₀.acceptableCCC m hP A hA hAa hno

/-- Martin's axiom gives an unbounded set whose finite subsets are contained in ranges of
acceptable sequences. -/
theorem IsForcedRelation.exists_unbounded_acceptable (h₀ : IsForcedRelation M P p₀ E)
    (hP : HasCCC M.carrier P) (hMA : MartinAxiomAleph1In M.carrier) :
    ∃ A ∈ M.carrier, A ⊆ aleph1In M.carrier ∧ IsCofinalAleph1In M.carrier A ∧
      ∀ F : Finset ZFSet.{u}, (∀ a ∈ F, a ∈ A) → ∃ s, Acceptable m p₀ E s ∧ ∀ a ∈ F, a ∈ ran s :=
  h₀.toRelationName.exists_unbounded_acceptable m (h₀.acceptableCCC m hP) hMA

/-- A Souslin relation admits no unbounded set whose finite subsets are contained in
ranges of acceptable sequences. -/
theorem IsForcedRelation.false_of_unbounded_acceptable (h₀ : IsForcedRelation M P p₀ E)
    (hP : HasCCC M.carrier P) {A : ZFSet.{u}} (hA : A ∈ M.carrier) (hAs : A ⊆ aleph1In M.carrier)
    (hAu : IsCofinalAleph1In M.carrier A) (hfin : ∀ F : Finset ZFSet.{u}, (∀ a ∈ F, a ∈ A) →
      ∃ s, Acceptable m p₀ E s ∧ ∀ a ∈ F, a ∈ ran s) : False := by
  obtain ⟨G, hG, hp, Y, hY, hs, hu, hf⟩ :=
    h₀.toRelationName.exists_free_of_unbounded m hP hA hAs hAu hfin
  have hrel := h₀.souslin G hG hp
  have hw := ccc_aleph1In_eq M P hP hG
  obtain ⟨a, ha, b, hb, hr⟩ := hrel.exists_rel Y hY (hw.symm ▸ hs) hu
  exact hf a ha b hb (hrel.lt a b hr) hr

/-- Under Martin's axiom for `ℵ₁`, no condition of a ccc poset represented by sets of
positive measure forces a relation to be a Souslin relation. -/
theorem IsForcedRelation.false_of_martinAxiom (h₀ : IsForcedRelation M P p₀ E)
    (hP : HasCCC M.carrier P) (hMA : MartinAxiomAleph1In M.carrier) : False :=
  let ⟨_, hA, hAs, hAu, hfin⟩ := h₀.exists_unbounded_acceptable m hP hMA
  h₀.false_of_unbounded_acceptable m hP hA hAs hAu hfin

/-- An extension of a model of Martin's axiom for `ℵ₁` by a ccc poset represented
by sets of positive measure has no Souslin tree. -/
theorem MeasureRep.not_existsBinarySouslinTreeIn (hP : HasCCC M.carrier P)
    (hMA : MartinAxiomAleph1In M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier := fun h ↦ by
  obtain ⟨p₀, hp₀, E, hE, hreg, hsou⟩ := exists_forced_relation M P hP hG h
  exact IsForcedRelation.false_of_martinAxiom m ⟨hp₀, hE, hreg, hsou⟩ hP hMA

end TopologyByExample.Forcing
