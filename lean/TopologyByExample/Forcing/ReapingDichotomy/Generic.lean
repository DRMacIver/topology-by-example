/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ReapingDichotomy.Extend
import TopologyByExample.Forcing.Proper.CountableCover

/-!
# The generic homogeneous set

In the absence of a countable orthogonal cover the support of the generic
filter is uncountable. Each countable subset of it belongs to the ground
model by total properness. Exclusion promises then show it is in the ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace ThinSets.IsPIdeal

open TransitiveModel
open FarRelationRows (fst definable_fst fst_mem)

/-- The union of the supports of a generic filter witnesses the first
alternative of the P-ideal dichotomy. -/
theorem generic_homogeneous {M : CTM.{u}} {X I : ZFSet.{u}} (S : IsPIdeal M.carrier X I)
    (ho : ¬ CountablyCovered M.carrier X I) {G : Set ZFSet.{u}} (hG : IsGeneric S.poset G) :
    ∃ B ∈ (M.extend _ hG).carrier, B ⊆ X ∧ ¬ IsCountableIn (M.extend _ hG).carrier B ∧
      ∀ A ∈ (M.extend _ hG).carrier, A ⊆ B → IsCountableIn (M.extend _ hG).carrier A → A ∈ I := by
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  let B := ZFSet.sep (fun x ↦ ∃ p ∈ genericSet S.poset G, x ∈ fst p) X
  have hB : B ∈ (M.extend _ hG).carrier := by
    have hg := genericSet_mem_genericExtension S.poset hG.toIsFilter
    change genericSet S.poset G ∈ (M.extend _ hG).carrier at hg
    refine sep_mem_of_definable ?_ (hs S.space)
    zfdef [definable_fst]
    exact fun _ ↦ fst_mem
  have hmem {x} : x ∈ B ↔ x ∈ X ∧ ∃ p ∈ G, x ∈ fst p := by
    rw [ZFSet.mem_sep]
    simp only [mem_genericSet hG.subset]
  refine ⟨B, hB, ZFSet.sep_subset, fun hc ↦ ?_, fun A hA hab hac ↦ ?_⟩
  · obtain ⟨C, hC, hCc, hBC⟩ := proper_countable_cover M S.poset S.totallyProper.isProperIn
      hG S.space hB ZFSet.sep_subset hc
    have hd : Definable1 M.carrier fun q ↦ ∃ x ∈ fst q, x ∉ C := by
      zfdef [definable_fst]
      exact fun _ ↦ fst_mem
    obtain ⟨p, hp, ⟨x, hx, hn⟩, -⟩ :=
      hG.meets_definable_denseBelow hG.one_mem hd fun p hp _ ↦ by
        obtain ⟨q, hq, h⟩ := S.extend_of_not_covered ho hp hC hCc
        exact ⟨q, hq.mem_left, hq, h⟩
    exact hn (hBC (hmem.mpr ⟨S.sub (mem_conds (hG.subset hp)).1 hx, p, hp, hx⟩))
  have hax : A ⊆ X := fun _ hx ↦ (hmem.mp (hab hx)).1
  have hv := S.totallyProper.hasMasters.noNew G hG X S.space A hA hax hac
  by_contra hn
  have hd : Definable1 M.carrier fun q ↦
      ∃ x ∈ A, ∀ r ∈ S.poset.P, ZFSet.pair r q ∈ S.poset.le → x ∉ fst r := by
    have hP := S.poset.P_mem
    have hl := S.poset.le_mem
    zfdef [definable_fst]
    exact fun _ ↦ fst_mem
  obtain ⟨p, hp, ⟨x, hx, he⟩, -⟩ :=
    hG.meets_definable_denseBelow hG.one_mem hd fun p hp _ ↦ by
      obtain ⟨q, hq, h⟩ := S.exclude hp hv hax hn
      exact ⟨q, hq.mem_left, hq, h⟩
  obtain ⟨-, q, hq, hqx⟩ := hmem.mp (hab hx)
  obtain ⟨r, hr, hle, hle'⟩ := hG.directed hp hq
  exact he r (hG.subset hr) hle ((S.le_iff.mp hle').2.2.1 hqx)

end ThinSets.IsPIdeal

end TopologyByExample.Forcing
