/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Nonmeagre.Family
public import TopologyByExample.Forcing.Nonmeagre.Principles
public import TopologyByExample.Forcing.AlphaModels.SummableReals
import TopologyByExample.Forcing.Nonmeagre.Reflect
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.IndependentSplitting.LastModel
import TopologyByExample.Forcing.IndependentSplitting.StageBook
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Separating two small subfamily principles in the string extension

Every nonmeagre family has a small subfamily splitting countably many
infinite sets simultaneously. Nevertheless an ω-hitting family need not
even have a small subfamily hitting single sets. Both bounds are strict
relative to the bounding number.

The first assertion uses the tests for finite measures, reflection to
an early stage and preservation of its tests. For the second we use
escape from the family of selectors of the levels of the binary tree.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Nonmeagre

open TransitiveModel

open IndependentSplitting SummableLaver PartitionTight

/-- Simultaneous splitters also give ordinary hitting subfamilies. -/
theorem SplitIn.small {V : Set ZFSet.{u}} [TransitiveModel V] (h : SplitIn V) : SmallIn V := by
  intro I hI hi hn
  obtain ⟨K, hK, hKI, hl, hs⟩ := h I hI hi hn
  exact ⟨K, hK, hKI, hl, hs.hittingIn⟩

/-- The iterated level tests suffice for the splitting principle. -/
theorem splitIn_of_tests {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) (hCH : CHIn M.carrier) (ht : StepTests hG) :
    SplitIn (M.extend _ hG).carrier := by
  rw [← st_top hG]
  intro I hI hi hn
  obtain ⟨α, hα, K, hK, hKI, hinj, hs, hk⟩ := exists_early_catches hG hCH hI hi hn
  exact ⟨K, hK, hKI, hinj, omegaSplittingIn_of_early hG ht (B.index_lt hα)
    (chIn_stage hCH B hα (res_gen hG _)) hs hk⟩

/-- Over any model of CH, in the iteration of the poset of strings the small subfamily
principles separate, and both the bounding number and the covering number for category
are ℵ₂. -/
theorem exists_extension (M : CTM.{u}) (hCH : CHIn M.carrier) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      let N := M.extend P hG
      SplitIn N.carrier ∧ ¬ SmallHittingSubfamiliesIn N.carrier ∧
        ContinuumEqAleph2In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
        ¬ MeagreCoveringEqAleph1In N.carrier := by
  obtain ⟨b, hb, hbf, hbook⟩ := summablePoset.exists_book M hCH
  let B : Book M := ⟨b, hb, hbf⟩
  let P := B.poset B.index_top
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have ht : StepTests (B := B) hG := by
    intro β hβ
    obtain ⟨hg, h⟩ := hbook β hβ
    refine ⟨hg, ?_⟩
    have hK := res_gen (B := B) hG (B.index_lt hβ)
    obtain ⟨-, e, he, hcopy⟩ := h _ hK
    exact hasLevelTests_of_copy (chIn_stage hCH B hβ hK) he hcopy fun _ hx ↦ mem_hitFamily.mp hx
  obtain ⟨hB, hC, hE⟩ :=
    not_bounding_not_meagreCovering_escapes_of_cofinal M hb hbf (fun α₀ hα₀ ↦
      ⟨_, isLimitOrdinal_aleph2In.2.2 _ hα₀, ZFSet.mem_insert _ _,
        fun K hK ↦ ((hbook _ _).choose_spec K hK).2⟩) hG
  let N := M.extend P hG
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ B.index_top
  have hnCH : ¬ CHIn N.carrier := fun h ↦ hB (chIn_implies_boundingNumberEqAleph1In h)
  have hc : ContinuumEqAleph2In N.carrier := by
    refine ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (powersetIn_mem omega_mem) aleph1In_mem hnCH, ?_⟩
    rw [show aleph2In N.carrier = aleph2In M.carrier from ccc_aleph2In_eq M P hccc hG]
    exact ch_ccc_powerset_omega_bound M P hccc aleph2In_mem (omega_subset_alephNatIn 2)
      (hasInjectionIn_funsIn_omega_aleph2_of_ch hCH) hasInjectionIn_fsDomain_aleph2 hG
  exact ⟨P, G, hG, splitIn_of_tests (B := B) hG hCH ht, hE.not_smallHittingSubfamiliesIn,
    hc, hB, hC⟩

/-- Some model separates the small subfamily principles, with both the bounding number
and the covering number for category equal to ℵ₂. -/
theorem exists_model : ∃ N : CTM.{u}, SplitIn N.carrier ∧
    ¬ SmallHittingSubfamiliesIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
    ¬ BoundingNumberEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier := by
  obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{u}
  obtain ⟨P, G, hG, h⟩ := exists_extension M hCH
  exact ⟨M.extend P hG, h⟩

assert_standard_axioms exists_model

end TopologyByExample.Forcing.Nonmeagre
