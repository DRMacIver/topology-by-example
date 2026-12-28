/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.NoTree
public import TopologyByExample.Forcing.FreePoints.LimitStages
import TopologyByExample.Forcing.TestSystems.TotallyProper

/-!
# Delaying the stage which frees point families

Point families reflect to stages of uncountable cofinality. We can therefore add free sets at
any fixed finite offset after each limit, as long as the intervening stages add no sequences
of elements of the earlier model. It suffices to do this at limits in a reaching set.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PointProduct

open RowHitting (TotallyProper)

/-! ### Posets without new sequences -/

/-- The poset adds no sequences of elements of sets in the ground model. -/
@[expose] def NoSequences (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∀ Z ∈ N.carrier, ∀ f ∈ (N.extend Q hH).carrier,
    ZFSet.IsFunc ZFSet.omega Z f → f ∈ N.carrier

theorem noSequences_of_totallyProper {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : TotallyProper N.carrier Q) : NoSequences N Q := fun _ hH _ hZ _ hf hfZ ↦
  (RandomGuess.hasMasters_of_totallyProper h).sequence_mem hH hZ hf hfZ

/-- A point family remains a point family if there are no new sequences. -/
theorem _root_.TopologyByExample.Forcing.IsPointFamilyIn.mono {N N' : Set ZFSet.{u}}
    {T F : ZFSet.{u}} (h : IsPointFamilyIn N T F) (hT : T ∈ N) (hF : F ∈ N)
    (hs : ∀ Z ∈ N, ∀ f ∈ N', ZFSet.IsFunc ZFSet.omega Z f → f ∈ N) : IsPointFamilyIn N' T F :=
  { h with
    cluster := fun s hsN hf ↦ h.cluster s (hs T hT s hsN hf) hf
    not_covered := fun a ha hf ↦ h.not_covered a (hs F hF a ha hf) hf }

end TopologyByExample.Forcing.PointProduct

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel StageReflect MillerReflect FarRelationRows PointProduct

variable {M : CTM.{u}}

variable {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- Free sets at a fixed offset suffice when the preceding stages add no sequences.
At the limit itself only stages in the reaching set need to be considered. -/
theorem CHStages.pointFamiliesFreeIn_of_offset_on (hAll : CHStages S)
    (hG : IsGeneric (full S) G) {R : ZFSet.{u}}
    (hR : TrivialGluing.Reaching (finalModel hG).carrier R) (n : ℕ)
    (hpre : ∀ i < n, ∀ β (hβ : β ∈ aleph2In M.carrier), (∀ k, β ∈ offsets M k ↔ i = k) →
      (β ∈ offsets M 0 → β ∈ R) →
      NoSequences (stage hG hβ) ((csIterStageQ M S hβ).eval (generic_upTo hG hβ)))
    (hpost : ∀ β (hβ : β ∈ aleph2In M.carrier), (∀ k, β ∈ offsets M k ↔ n = k) →
      (β ∈ offsets M 0 → β ∈ R) →
      AddsFreeSets (stage hG hβ) ((csIterStageQ M S hβ).eval (generic_upTo hG hβ))) :
    PointFamiliesFreeIn (finalModel hG).carrier := by
  refine hAll.pointFamiliesFreeIn_on hG hR fun α hα hαR hb T hT F hF hTF ↦ ?_
  have hl := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hα)
    (ground_subset hG (trans (M := M.carrier) aleph2In_mem hα)) hb
  have step (i : ℕ) (hi : i ≤ n) : ∃ β, ∃ hβ : β ∈ aleph2In M.carrier,
      (∀ k, β ∈ offsets M k ↔ i = k) ∧ (β ∈ offsets M 0 → β ∈ R) ∧ T ∈ (stage hG hβ).carrier ∧
        F ∈ (stage hG hβ).carrier ∧ IsPointFamilyIn (stage hG hβ).carrier T F := by
    induction i with
    | zero => exact ⟨α, hα, offsets_limit hα hl, fun _ ↦ hαR, hT, hF, hTF⟩
    | succ i ih =>
      obtain ⟨β, hβ, ho, hu, hT, hF, hTF⟩ := ih (Nat.le_of_lt hi)
      have hs := insert_self_mem_aleph2In hβ
      obtain ⟨H, hH, he⟩ := exists_split_upTo hG hβ hs
      have hm := stage_mono hG hβ hs fun _ h ↦ ZFSet.mem_insert_of_mem _ h
      refine ⟨_, hs, offsets_succ hs ho, fun h ↦ (succ_notMem_limits h).elim,
        hm hT, hm hF, hTF.mono hT hF fun Z hZ f hf hfZ ↦ ?_⟩
      rw [he] at hf
      exact hpre i hi β hβ ho hu H hH Z hZ f hf hfZ
  obtain ⟨β, hβ, ho, hu, hT, hF, hTF⟩ := step n le_rfl
  have hs := insert_self_mem_aleph2In hβ
  obtain ⟨H, hH, he⟩ := exists_split_upTo hG hβ hs
  obtain ⟨D, hD, hDT, hc, hf⟩ := hpost β hβ ho hu
    (hAll.ch hβ (generic_upTo hG hβ)) T hT F hF hTF H hH
  rw [← he] at hD hc
  have hsub := stage_subset hG hs
  refine ⟨D, hsub hD, hDT, fun hDc ↦ ?_, hf⟩
  obtain ⟨e, he, hei⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hD hc
  have he' : HasInjectionIn (finalModel hG).carrier (aleph1In (finalModel hG).carrier) D :=
    ⟨e, hsub he, stage_aleph1In_eq_of_proper hG hAll.proper hs ▸ hei⟩
  exact not_isCountableIn_aleph1In (hasInjectionIn_trans aleph1In_mem (hsub hD) omega_mem he' hDc)

/-- Free sets at a fixed offset suffice when the preceding stages add no sequences. -/
theorem CHStages.pointFamiliesFreeIn_of_offset (hAll : CHStages S)
    (hG : IsGeneric (full S) G) (n : ℕ)
    (hpre : ∀ i < n, ∀ β (hβ : β ∈ aleph2In M.carrier), (∀ k, β ∈ offsets M k ↔ i = k) →
      NoSequences (stage hG hβ) ((csIterStageQ M S hβ).eval (generic_upTo hG hβ)))
    (hpost : ∀ β (hβ : β ∈ aleph2In M.carrier), (∀ k, β ∈ offsets M k ↔ n = k) →
      AddsFreeSets (stage hG hβ) ((csIterStageQ M S hβ).eval (generic_upTo hG hβ))) :
    PointFamiliesFreeIn (finalModel hG).carrier :=
  hAll.pointFamiliesFreeIn_of_offset_on hG TrivialGluing.reaching_aleph2 n
    (fun i hi β hβ ho _ ↦ hpre i hi β hβ ho) (fun β hβ ho _ ↦ hpost β hβ ho)

@[inherit_doc CHStages.pointFamiliesFreeIn_of_offset]
theorem AllPic.pointFamiliesFreeIn_of_offset (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hG : IsGeneric (full S) G) (n : ℕ)
    (hpre : ∀ i < n, ∀ β (hβ : β ∈ aleph2In M.carrier), (∀ k, β ∈ offsets M k ↔ i = k) →
      NoSequences (stage hG hβ) ((csIterStageQ M S hβ).eval (generic_upTo hG hβ)))
    (hpost : ∀ β (hβ : β ∈ aleph2In M.carrier), (∀ k, β ∈ offsets M k ↔ n = k) →
      AddsFreeSets (stage hG hβ) ((csIterStageQ M S hβ).eval (generic_upTo hG hβ))) :
    PointFamiliesFreeIn (finalModel hG).carrier :=
  (hAll.chStages hCH).pointFamiliesFreeIn_of_offset hG n hpre hpost

end TopologyByExample.Forcing.ProperIteration
