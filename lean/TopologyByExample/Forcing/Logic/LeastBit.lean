/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Selections
public import TopologyByExample.Forcing.Logic.Zermelo
public import TopologyByExample.Forcing.Logic.SentenceRules

/-!
# Selecting reals with a prescribed least element

If every natural number is the least member of some real
in X, countable choice for sets of reals produces one graph
choosing such a real for each number. Only one direction of
this reduction will be used in the forcing argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


/-- The least set bit, using the order on von Neumann ordinals. -/
def LeastBit (M : MembershipModel.{u}) (n x : M.Domain) : Prop :=
  n ∈ x ∧ ∀ k ∈ n, k ∉ x

derive_membership LeastBit

/-- A selector that can be tested on names one input at a time. -/
def SelectLeast (M : MembershipModel.{u}) : Prop :=
  ∀ w, M.Naturals w → ∀ X : M.Domain, (∀ x ∈ X, x ⊆ w) →
    (∀ n ∈ w, ∃ x ∈ X, M.LeastBit n x) →
    ∃ f, M.Maps w X f ∧ ∀ n ∈ w, ∀ x, M.Edge f n x → M.LeastBit n x

derive_membership SelectLeast

theorem SelectLeast.of_realChoice :
    Provable AxiomSystem.zermeloWithoutFoundation.theory
      (countableRealChoice.imp SelectLeast.formula) := by
  apply AxiomSystem.prove_zermelo
  intro V _ _ _ _ _ _ _
  apply (V.holds_imp _ _).mpr
  intro hc
  apply (SelectLeast.holds V).mpr
  intro w hw X hx ht
  have sel := hw.profile_real.mp (V.profile_realChoice.mpr hc) X hx
  exact sel.graph (P := V.LeastBit) ht

end TopologyByExample.Forcing.MembershipModel
