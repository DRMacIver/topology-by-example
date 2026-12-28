/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ByRecipe
public import TopologyByExample.Forcing.Boolean.ChainCondition
public import TopologyByExample.Forcing.Cichon.Diagram.Maximum
public import TopologyByExample.Forcing.Cichon.Maximum.Strict
public import TopologyByExample.Forcing.Cichon.Maximum.Transfer

/-!
# Cichoń’s maximum over countable transitive grounds

The forcing is ccc in the collapsed model, adds a real and gives
the specified diagram for every generic. It can be replaced by the
positive part of its internal completion with the same properties.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Filter

open Reflection Thinning

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]
variable {A : CompleteSubalgebra B} {p : Targets.{u} 4}

theorem Realization.extensions (h : Realization A p) (hc : BooleanCCC B) :
    ∀ᶠ s in hulls, ∀ P : ForcingPoset s.model.carrier,
      Restriction s (BooleanForcing.poset A) P → HasCCC s.model.carrier P →
        ∀ G, ∀ hG : IsGeneric P G, let N := (s.model.extend P hG).carrier
          AddsReal s.model.carrier N ∧ ExactIn N (entries s p) := by
  obtain ⟨x, hx⟩ := h.adds
  have hc' := A.ccc hc
  filter_upwards [h.values.all_generics hc', eventually_all_generics (hx.reflect hc')]
    with s hv hr P hP hp G hg
  obtain ⟨_, _, ha⟩ := hr P hP hp G hg
  exact ⟨ha, hv P hP hp G hg⟩

/-- A ccc forcing over a countable transitive ground. All entries in the
diagram are already cardinals of that ground. -/
theorem maximum_ctm (p : Targets.{u} 4) :
    ∀ᶠ s in hulls, (∀ i, entries s p i ∈ s.model.carrier ∧
      IsCardinalIn s.model.carrier (entries s p i)) ∧
      ∃ P : ForcingPoset s.model.carrier, HasCCC s.model.carrier P ∧
        ∀ G, ∀ hG : IsGeneric P G, let N := (s.model.extend P hG).carrier
          AddsReal s.model.carrier N ∧ ExactIn N (entries s p) := by
  obtain ⟨B, _, hB, hc, hu⟩ := universal p.c
  obtain ⟨A, _, h⟩ := hu p le_rfl ∅ (by simp)
  filter_upwards [eventually_entries p, h.extensions hc,
    eventually_restrict _ (BooleanForcing.hasCCC (A.ccc hc))] with s he ht hr
  obtain ⟨P, hP, hp⟩ := hr
  exact ⟨he, P, hp, ht P hP hp⟩

/-- A version in the recipe language which keeps the poset and both
presentations, with strictness witnessed by a new real. -/
theorem maximum_boolean (p : Targets.{u} 4) :
    ∀ᶠ s in hulls, ∃ P : ForcingPoset s.model.carrier, HasCCC s.model.carrier P.booleanPoset ∧
      s.model.ForcesStrict P.booleanPoset fun N =>
        AddsReal s.model.carrier N.carrier ∧ ExactIn N.carrier (entries s p) := by
  filter_upwards [maximum_ctm p] with s hs
  obtain ⟨_, P, hp, h⟩ := hs
  refine ⟨P, P.boolean_hasCCC_iff.mpr hp, (s.model.forcesStrict_boolean_iff P _).mpr ?_⟩
  exact fun G hG => ⟨(h G hG).1.strict (subset_genericExtension _ hG.one_mem), h G hG⟩

/-- Every admissible request has a strict recipe, uniform across the generics. -/
theorem byRecipe (e : Pattern 4) (he : Pattern.Admissible.{u} e) :
    CTM.ByRecipe fun N : CTM.{u} => PatternIn N.carrier e := by
  obtain ⟨s, ⟨P, _, hP⟩, hg⟩ := ((maximum_boolean (Pattern.targets e he)).and
    (eventually_gaps (Pattern.matches_targets e he))).exists
  exact CTM.Next.byRecipe (M := s.model)
    ⟨P.booleanPoset, fun G hG => ⟨(hP G hG).1, _, (hP G hG).2.2, hg⟩⟩

end TopologyByExample.Forcing.Cichon
