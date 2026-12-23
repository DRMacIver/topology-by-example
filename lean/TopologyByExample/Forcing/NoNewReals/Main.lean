/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Induct
public import TopologyByExample.Forcing.Universe.Realised

/-!
# CH with Souslin's hypothesis

Jensen's theorem that CH is consistent with Souslin's hypothesis. Over a model of CH, the countable
support iteration of length `ω₂` of the tree poset adds no countable subsets of sets of the ground
model, so it preserves CH, and it destroys all Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter ProperIteration TreePoset

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

/-- A forcing which preserves `ω₁` and adds no countable sets of ground-model elements preserves
CH. -/
theorem NoNew.chIn {P : ForcingPoset M.carrier} (h : NoNew P) (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) (hCH : CHIn M.carrier) :
    CHIn (M.extend P hG).carrier := by
  have hMV {z} (hz : z ∈ M.carrier) : z ∈ (M.extend P hG).carrier :=
    subset_genericExtension P hG.one_mem hz
  have hP : powersetIn (M.extend P hG).carrier ZFSet.omega =
      powersetIn M.carrier ZFSet.omega := by
    ext x
    rw [mem_powersetIn omega_mem, mem_powersetIn omega_mem]
    refine ⟨fun ⟨hx, hs⟩ ↦ ⟨h G hG _ omega_mem x hx hs ?_, hs⟩, fun ⟨hx, hs⟩ ↦ ⟨hMV hx, hs⟩⟩
    exact isCountableIn_of_subset hx omega_mem hs isCountableIn_omega
  obtain ⟨f, hf, hfi⟩ := hCH
  unfold CHIn
  rw [hP, h1]
  exact ⟨f, hMV hf, hfi⟩

/-- **Iteration of the tree poset over a model of CH.** The extension has no new countable sets of
ground-model elements, satisfies CH, and has no Souslin tree. -/
theorem iterSpec_spec (hCH : CHIn M.carrier)
    (hκ : aleph2In M.carrier ∈ M.carrier) (ho : (aleph2In M.carrier).IsOrdinal)
    (hG : IsGeneric (csIterPoset M (iterSpec M hκ ho) (ZFSet.mem_insert _ _)) G) :
    NoNew (csIterPoset M (iterSpec M hκ ho) (ZFSet.mem_insert _ _)) ∧
      CHIn (M.extend _ hG).carrier ∧ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  have hT := treeIter_iterSpec hκ ho
  have hnn := hT.noNew (ZFSet.mem_insert _ _)
  refine ⟨hnn, hnn.chIn hG (aleph1_stage hT.proper _ hG) hCH, ?_⟩
  have hAll : AllPic (iterSpec M hκ ho) := fun c hc K hK ↦
    supplies_treePoset_isPicIn hκ ho c hc _ rfl _ (csIterStageQ_QP _ hc) (csIterStageQ_Qle _ hc)
      (csIterStageQ_Qone _ hc) K hK
  exact hAll.not_existsBinarySouslinTreeIn hCH hG fun c hc ↦ ⟨c, hc, fun _ h ↦ h, fun hc K hK ↦
    supplies_treePoset_destroys hκ ho c hc _ rfl _ (csIterStageQ_QP _ hc) (csIterStageQ_Qle _ hc)
      (csIterStageQ_Qone _ hc) K hK (aleph1_stage hT.proper _ hK)⟩

/-- **Jensen's theorem.** There is a countable transitive model of CH without Souslin trees. -/
theorem exists_ctm_ch_souslinHypothesis : ∃ N : CTM.{u}, CHIn N.carrier ∧
    ¬ ExistsBinarySouslinTreeIn N.carrier := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho : (aleph2In M.carrier).IsOrdinal := isOrdinal_aleph2In
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (iterSpec M hκ ho) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  exact ⟨_, (iterSpec_spec (gchIn_implies_chIn hGCH) hκ ho hG).2⟩

/-- **CH with Souslin's hypothesis is realised.** -/
theorem realised_continuumHypothesis_souslinHypothesis :
    (UniverseProfile.continuumHypothesis true).Realised.{u} := by
  obtain ⟨N, hCH, hT⟩ := exists_ctm_ch_souslinHypothesis.{u}
  exact ⟨N, UniverseProfile.holds_continuumHypothesis hCH true (by simp [hT])⟩

end TopologyByExample.Forcing.NoNewReals
