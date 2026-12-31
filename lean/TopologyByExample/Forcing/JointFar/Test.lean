/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointFar.Append
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.Definability.Uniform
import TopologyByExample.Forcing.CompactPoints.Preserve
import TopologyByExample.Forcing.FormulaMeta.Combinators

/-!
# Combining requirements for free sequences

A test on relations is suitable if it is definable and passes to models
with the same reals. If each of two tests admits a totally proper forcing
with the isomorphism condition adding all the required free sequences,
then so does their disjunction. Indeed we can force successively, since
the first forcing preserves CH and the second forcing preserves the free
sequences added by the first.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset ProperIteration RowHitting

/-- A definable test which passes to larger models with the same reals. -/
structure Test where
  /-- The property of a relation. -/
  holds : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → Prop
  /-- One formula works in every model. -/
  uniform : Uniform fun V _ ρ ↦ holds V (ρ 0)
  /-- Stability when no reals are added. -/
  lift {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {R : ZFSet.{u}} :
    V ⊆ W → realsIn W = realsIn V → R ∈ V → holds V R → holds W R

namespace Test

/-- The forcing adds free sequences for every relation passing this test. -/
@[expose] def Frees (T : Test.{u}) (N : CTM.{u}) (P : ForcingPoset N.carrier) : Prop :=
  ∀ R ∈ N.carrier, R ⊆ ZFSet.prod (realsIn N.carrier) (realsIn N.carrier) →
    T.holds N.carrier R → ∀ G (hG : IsGeneric P G),
      HasFreeSequenceOver N.carrier (N.extend P hG).carrier R

/-- Under CH, one poset adds free sequences for all the relations passing this test. -/
@[expose] def HasStage (T : Test.{u}) : Prop :=
  ∀ (N : CTM.{u}), CHIn N.carrier → ∃ Q : ForcingPoset N.carrier,
    Q.one = ∅ ∧ IsPicIn N.carrier Q ∧ TotallyProper N.carrier Q ∧ T.Frees N Q

/-- Append a step which supplies all the free sequences for the test. -/
theorem HasStage.append {T : Test.{u}} (h : T.HasStage) {N : CTM.{u}} (hc : CHIn N.carrier)
    {P : ForcingPoset N.carrier} (h0 : P.one = ∅) (hp : IsPicIn N.carrier P)
    (ht : TotallyProper N.carrier P) :
    ∃ Q : ForcingPoset N.carrier, Q.one = ∅ ∧ IsPicIn N.carrier Q ∧ TotallyProper N.carrier Q ∧
      T.Frees N Q ∧ ∀ H (hH : IsGeneric Q H),
        ∃ G, ∃ hG : IsGeneric P G, (N.extend _ hG).carrier ⊆ (N.extend _ hH).carrier := by
  let F := ZFSet.sep (T.holds N.carrier) (powersetIn N.carrier
    (ZFSet.prod (realsIn N.carrier) (realsIn N.carrier)))
  have hPP := prod_mem (realsIn_mem (V := N.carrier)) realsIn_mem
  have hF : F ∈ N.carrier :=
    sep_mem_of_definable (FormulaMeta.uniform_toDefinablePred T.uniform _) (powersetIn_mem hPP)
  obtain ⟨Q, ho, hp', ht', hQ⟩ := append_free h0 hp ht hF fun G hG ↦ by
    have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
    have hr := CompactPoints.reals_extend ht hG
    have h1 := proper_preserves_aleph1 N _ ht.isProperIn hG
    have hc' : CHIn (N.extend _ hG).carrier := by
      rw [CHIn, hr, h1]
      obtain ⟨e, he, hi⟩ := hc
      exact ⟨e, hsub he, hi⟩
    obtain ⟨Q, ho, hp', ht', hf⟩ := h _ hc'
    refine ⟨Q, ho, hp', ht', fun R hR H hH ↦ ?_⟩
    obtain ⟨hm, ha⟩ := ZFSet.mem_sep.mp hR
    obtain ⟨hRN, hRP⟩ := (mem_powersetIn hPP).mp hm
    have h := hf R (hsub hRN) (by unfold realsIn; rwa [hr]) (T.lift hsub hr hRN ha) H hH
    unfold HasFreeSequenceOver at h ⊢
    rwa [h1, hr] at h
  exact ⟨Q, ho, hp', ht', fun R hR hRP ha H hH ↦ (hQ H hH).2 R
    (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hPP).mpr ⟨hR, hRP⟩, ha⟩), fun H hH ↦ (hQ H hH).1⟩

/-- A relation passes at least one of the two tests. -/
@[expose] def either (S T : Test.{u}) : Test.{u} where
  holds V _ R := S.holds V R ∨ T.holds V R
  uniform := S.uniform.or T.uniform
  lift hsub hr hR := Or.imp (S.lift hsub hr hR) (T.lift hsub hr hR)

/-- Force first for one test and then for the other. -/
theorem HasStage.either {S T : Test.{u}} (hs : S.HasStage) (ht : T.HasStage) :
    (S.either T).HasStage := by
  intro N hc
  obtain ⟨P, ho, hp, htp, hf⟩ := hs N hc
  obtain ⟨Q, ho, hp, htq, hQ, h⟩ := ht.append hc ho hp htp
  refine ⟨Q, ho, hp, htq, fun R hR hRP hst H hH ↦ ?_⟩
  rcases hst with hs | ht
  · obtain ⟨G, hG, hsub⟩ := h H hH
    exact (hf R hR hRP hs G hG).mono (subset_genericExtension _ hG.one_mem) hsub subset_rfl
  · exact hQ R hR hRP ht H hH

end Test

end TopologyByExample.Forcing.FarRelationRows.Joint
