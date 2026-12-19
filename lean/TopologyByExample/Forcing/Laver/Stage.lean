/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.StageRecover
public import TopologyByExample.Forcing.Examples.LaverModel
public import TopologyByExample.Forcing.Bridge.AgreementIn
public import TopologyByExample.Forcing.Laver.AgreementSlalom

/-!
# Sparse agreement from localisation in the Laver model

Capture a family of size at most ℵ₁ before some Laver coordinate.
After adding the corresponding real, localise the final real by
a slalom from this successor stage. Single-step avoidance then gives
countably many exceptions already in the preceding model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace LaverAgreement.Stage

/-- For a family captured before a fixed coordinate, the corresponding
Laver real reindexes it so that only countably many members agree
infinitely often with any one real of the final extension. -/
theorem sparse (s : Stage.{u}) (htail : LaverAgreementTail s.M s.hG)
    {X : ZFSet.{u}} (hX : X ∈ s.before.carrier)
    (hsub : X ⊆ omegaFunsIn s.finalModel.carrier)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i) :
    ∃ f ∈ omegaFunsIn s.finalModel.carrier, ∀ g ∈ omegaFunsIn s.finalModel.carrier,
      ∃ C ∈ s.finalModel.carrier, HasInjectionIn s.finalModel.carrier C ZFSet.omega ∧
        ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
          apply x (apply f n) ≠ apply g n := by
  have hx' : X ⊆ omegaFunsIn s.before.carrier :=
    fun _ hx ↦ mem_omegaFunsIn.mpr ⟨trans hX hx, (mem_omegaFunsIn.mp (hsub hx)).2⟩
  let f := val s.H (laverRealName s.before.carrier)
  have hf : f ∈ omegaFunsIn s.step.carrier := laverReal_mem_omegaFunsIn s.before s.hH
  obtain ⟨hfM, hff⟩ := mem_omegaFunsIn.mp hf
  have hf' : f ∈ s.after.carrier := s.after_eq_step.symm ▸ hfM
  have hfω : f ∈ omegaFunsIn s.after.carrier := mem_omegaFunsIn.mpr ⟨hf', hff⟩
  refine ⟨f, mem_omegaFunsIn.mpr ⟨s.stage_subset s.hi hf', hff⟩, fun g hg ↦ ?_⟩
  obtain ⟨w, hw, A, hA, ha, hdom, hsl⟩ := htail _ s.hi f hfω g hg
  obtain ⟨hwM, hwf⟩ := mem_omegaFunsIn.mp hw
  have hw' : w ∈ omegaFunsIn s.before.carrier :=
    mem_omegaFunsIn.mpr ⟨subset_genericExtension s.pre s.hK.one_mem hwM, hwf⟩
  have hA' : A ∈ s.step.carrier := s.after_eq_step ▸ (show A ∈ s.after.carrier from hA)
  obtain ⟨C, hc, -, ⟨i, hi, hinj⟩, he⟩ :=
    AgreementSlalom.avoid s.before s.hH hX hx' hbd hsep hA' ha hdom hw' fun n hn ↦ by
      have hwid : HasInjectionIn s.after.carrier (apply A n) (apply w n) := (hsl n hn).2.1
      rw [s.after_eq_step] at hwid
      exact ⟨(hsl n hn).1, hwid⟩
  refine ⟨C, s.stage_subset s.lo hc, ⟨i, s.stage_subset s.lo hi, hinj⟩, fun x hx hxc ↦ ?_⟩
  obtain ⟨N, hN, hn⟩ := he x hx hxc
  refine ⟨N, hN, fun n hω hle heq ↦ hn n hω hle ?_⟩
  have hgf : apply g n ⊆ apply f n := heq ▸ hbd x hx _ (apply_mem_codomain hff hω)
  rw [show apply x (apply f n) = apply g n from heq]
  exact (hsl n hω).2.2 hgf

end LaverAgreement.Stage

/-- Sparse agreement holds in the Laver iteration over a ground model
of CH, given localisation at intermediate stages. -/
theorem laver_sparseAgreementIn (M : CTM.{u}) (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (laverIterPoset M) G) (htail : LaverAgreementTail M hG) :
    SparseAgreementIn (M.extend (laverIterPoset M) hG).carrier := by
  intro X hX hsub hinj hbd hsep
  obtain ⟨α, hα, hx⟩ := laverIter_catch_aleph1_set M hCH hG hX hsub hinj
  exact LaverAgreement.Stage.sparse ⟨M, α, hα, G, hG⟩ htail hx hsub hbd hsep

end TopologyByExample.Forcing
