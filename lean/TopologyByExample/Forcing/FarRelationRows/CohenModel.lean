/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Alternation
public import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperModels.Assembly

/-!
# Free sequences together with Cohen reals

A property of posets which only depends on their generic extensions passes to copies. So the
iteration `withFree B A` has the property at arbitrarily late stages if `A` supplies it.

We apply this to Cohen forcing. In the last model every splitting relation of being far has a free
sequence of length `ω₁`, the continuum is `ℵ₂`, and the real line is not covered by `ℵ₁` nowhere
dense sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration StageReflect NamedOrder

/-! ### Properties which pass to copies -/

/-- The property passes to copies. -/
def PassesToCopies (Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop) : Prop :=
  ∀ N R Q π, IsCopy R Q π → Φ N Q → Φ N R

theorem passesToCopies_addsCohen : PassesToCopies.{u} AddsCohen := by
  intro N R Q π C h H hH
  obtain ⟨H', hH', he⟩ := C.exists_extend hH
  obtain ⟨c, hc, h⟩ := h H' hH'
  obtain ⟨hcN, hcf⟩ := mem_cantorRealsIn.mp hc
  exact ⟨c, mem_cantorRealsIn.mpr ⟨he ▸ hcN, hcf⟩, h⟩

theorem passesToCopies_addsReal : PassesToCopies.{u} AddsReal := by
  intro N R Q π C h H hH
  obtain ⟨H', hH', he⟩ := C.exists_extend hH
  exact he ▸ h H' hH'

variable {M : CTM.{u}} (B : Book M) {A : CSIterSpec M (aleph2In M.carrier)}

/-- **Arbitrarily late stages.** If the conditions of `A` are small, then every property supplied by
`A` which passes to copies holds at arbitrarily late stages of the iteration `withFree B A`. -/
theorem cofinally_withFree {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hGCH : GCHIn M.carrier)
    (hs : Supplies A fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier) (hΦ : Supplies A Φ)
    (hc : PassesToCopies Φ) : Cofinally (withFree B A) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, ⟨h, h'⟩, -⟩ := exists_rest hα
  refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
  obtain ⟨Q, hQ, π, C⟩ := withFree_rest B hA hGCH hΦ hs hβ h h' hK
  exact hc _ _ _ _ C hQ

/-! ### Cohen forcing -/

/-- The conditions of the Cohen iterand are small. -/
theorem supplies_cohen_small : Supplies (cohenSpec M aleph2In_mem isOrdinal_aleph2In)
    fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier :=
  (cohenBounded M).supplies _ _ fun N hN ↦ by
    rw [cohenBounded_P hN]
    exact fun s hs ↦ heredCardLtIn_isTransitive aleph2In_mem isCardinalIn_aleph2In _
      (finSeqs_mem_heredCardLtIn aleph2In_mem PartitionForcing.aleph2_regular
        PartitionForcing.omega_mem_aleph2 PartitionForcing.omega_small)
      (rndBinSeqs_subset_finSeqs hs)

/-- **Free sequences and Cohen reals.** There are a model `M` of GCH and an iteration of Cohen
forcing with the iterands which add free sequences, such that in the last model every splitting
relation of being far has a free sequence of length `ω₁`, `𝔠 = ℵ₂`, and `cov(ℳ) > ℵ₁`. -/
theorem exists_cohen_freeSequences :
    ∃ (M : CTM.{u}) (B : Book M) (G : Set ZFSet.{u})
      (hG : IsGeneric (full (withFree B (cohenSpec M aleph2In_mem isOrdinal_aleph2In))) G),
      GCHIn M.carrier ∧ SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
        ContinuumEqAleph2In (finalModel hG).carrier ∧
          ¬ MeagreCoveringEqAleph1In (finalModel hG).carrier := by
  obtain ⟨M, hL, hD, -⟩ := exists_ctm_diamondStat.{u}
  have hGCH := gchIn_of_satisfies_axL hL
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨B⟩ := exists_book M hD
  have hA := supplies_cohen_isPicIn M aleph2In_mem isOrdinal_aleph2In
  obtain ⟨G, hG, -⟩ := exists_generic M
    (full (withFree B (cohenSpec M aleph2In_mem isOrdinal_aleph2In))) (ForcingPoset.one_mem_P _)
  have hAll := allPic_withFree B hA
  refine ⟨M, B, G, hG, hGCH, splittingFarHasFreeSequenceIn_withFree B hA hGCH hG,
    hAll.continuumEqAleph2In hCH hG fun α hα ↦ ?_, hAll.not_meagreCovering hCH hG
      (cofinally_withFree B hA hGCH supplies_cohen_small (supplies_cohen_addsCohen M _ _)
        passesToCopies_addsCohen)⟩
  exact cofinally_withFree B hA hGCH supplies_cohen_small (supplies_cohen_addsReal M _ _)
    passesToCopies_addsReal α hα

end TopologyByExample.Forcing.FarRelationRows
