/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MpTr
public import TopologyByExample.Forcing.Internal.Reals.Stability
public import TopologyByExample.Forcing.Logic.ChoiceStatements
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Menger productivity and triviality without Choice

Each pair of values realised at continuum ℵ₂ with Choice can be kept while
removing Choice and retaining dependent choice. The negative result transfers
to every such intermediate model that has an upper model with Choice agreeing
on sets of reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

/-- A counterexample to the obstruction in ZF would have to lack a suitable
extension to a model of Choice. -/
theorem Mp.not_tr_of_agreement {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveModel N]
    (e : Agreement M N) (hr : e.Bounded (powersetIn M ZFSet.omega))
    (h : Mp M) (hc : ContinuumEqAleph2In M) : ¬ Tr M := by
  have hs := SameRealSets.of_agreement hr
  exact fun ht ↦ Mp.not_tr ((Mp.sameRealSets_iff hs).mpr h)
    ((e.continuum_eq_aleph2 hr).mpr hc) ((Tr.sameRealSets_iff hs).mpr ht)

/-- Keep both signs, the value of the continuum and DC while removing Choice. -/
theorem Mp.exists_pair_without_choice (productive trivial : Bool) (h : ¬ (productive ∧ trivial)) :
    ∃ N : CTMOf.{u} DependentChoiceIn, ¬ ChoiceIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      (Mp N.carrier ↔ productive) ∧ (Tr N.carrier ↔ trivial) := by
  obtain ⟨M, hc, hp, ht⟩ := (Mp.exists_pair_iff.{u} productive trivial).mpr h
  obtain ⟨N, _, hn, hs⟩ := (hc.stable.and ((Mp.stable hp).and (Tr.stable ht))).no_choice
  exact ⟨N, hn, hs⟩

/-- Independence over ZF with DC and the failure of Choice, using the same
two closed sentences in the two models. -/
theorem independent_mp_tr_without_choice :
    AxiomSystem.zfDCNotChoice.Independent Mp.statement.{0}.sentence ∧
    AxiomSystem.zfDCNotChoice.Independent Tr.statement.{0}.sentence := by
  obtain ⟨M, hm, _, hp, ht⟩ := Mp.exists_pair_without_choice.{0} true false (by decide)
  obtain ⟨N, hn, _, hp', ht'⟩ := Mp.exists_pair_without_choice.{0} false true (by decide)
  have m := (AxiomSystem.zfDCNotChoice_iff _).mpr ⟨M.holds, hm⟩
  have n := (AxiomSystem.zfDCNotChoice_iff _).mpr ⟨N.holds, hn⟩
  exact ⟨Mp.statement.independent m (hp.mpr rfl) n
      (fun h ↦ Bool.false_ne_true (hp'.mp h)),
    Tr.statement.independent n (ht'.mpr rfl) m
      (fun h ↦ Bool.false_ne_true (ht.mp h))⟩

assert_standard_axioms Mp.exists_pair_without_choice
assert_standard_axioms independent_mp_tr_without_choice

end TopologyByExample.Forcing.Internal
