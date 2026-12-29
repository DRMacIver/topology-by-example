/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Catching
public import TopologyByExample.Forcing.EfimovSpace.QSchedule
public import TopologyByExample.Forcing.JointProfiles.Values
public import TopologyByExample.Forcing.RandomTreeIteration.LabelNumbers
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.IndependentSplitting.Rows
import TopologyByExample.Forcing.Iteration.FiniteSupport.SouslinTree
import TopologyByExample.Forcing.JointProfiles.Category
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.Sorted.Axiom

/-!
# Refined splitting with an uncountable Q-set and small bounding and splitting numbers

Start with a Souslin tree and a sequence of Cohen reals. Interleave the Q-set
requests with blocks of Cohen reals, and optionally include the narrow forcing
and the slim sorted orders. The two options separately determine whether every
set of reals of size ℵ₁ is meagre and whether there are no Souslin trees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel IndependentSplitting UniverseProfile

variable {M₀ M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {d : EscapeData.{u}}
  {n sh : Bool} {S : Setup M} {α I : ZFSet.{u}}

/-- Transfer spined catching along any tail, forgetting the labels at the end. -/
theorem Book.LabelledSteps.keepsSpinedLabels (hB : B.LabelledSteps d n)
    (h : CohenExtension M₀ M d) (hG : IsGeneric (B.poset B.index_top) G)
    (hα : B.Index α) (hI : I ∈ M.carrier) (hIc : IsCountableIn M.carrier I) :
    KeepsSpinedLabels (St hG hα) (St hG B.index_top) I d.Z d.F := by
  unfold KeepsSpinedLabels
  rw [aleph1_st]
  intro r hr E hE hEI hs hc
  exact (hB.catches_from h hG hI hIc hα hr hE hEI (fun _ ↦ hs) hc).catches
    h.zero_label h.zero_finite

namespace EfimovSpace

/-- The optional sorted orders control the Souslin hypothesis. -/
theorem LabelSchedule.souslin (hB : LabelSchedule S sh B d n)
    (ht : ExistsBinarySouslinTreeIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G) :
    sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  refine ⟨fun hs ↦ Sorted.not_existsBinarySouslinTreeIn (hB.uses hs) hG, fun hn ↦ ?_⟩
  by_contra hs
  obtain ⟨T, hT, hST⟩ := ht
  refine hn ⟨T, subset_genericExtension _ hG.one_mem hT,
    fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
      (fun β hβ _ K hK ↦ ?_) B.index_top hG hT hST⟩
  exact ((hB.sort_or_centred hβ).resolve_left fun h ↦ hs h.1).centred K hK

/-- **Refined splitting and an uncountable Q-set with `𝔟 = 𝔰 = ℵ₁ < cov(ℳ)`.**
The two parameters determine whether `non(ℳ) > ℵ₁` and whether Souslin trees
are absent. -/
theorem exists_ctm_refinedSplitting_labelled (n sh : Bool) :
    ∃ N : CTM.{u}, (withQSet true false true true n false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ RefinedSplittingIn N.carrier := by
  obtain ⟨M₀, M, d, h⟩ := Pattern.exists_prepared.{u}
  have he := h.toCohenStart.toCohenExtension
  obtain ⟨raw, hr, hrf, -⟩ := exists_fsBookkeeping_of_gch h.gch
  obtain ⟨S, -⟩ := exists_setup M hr hrf
  obtain ⟨B, hB, hR, hn⟩ := exists_labelSchedule_uniformity h.toCohenStart S n sh
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (ForcingPoset.one_mem_P _)
  obtain ⟨hb, hs⟩ := hB.labelledSteps.small he hG
  have hQ := h.existsQSetIn hR hG
  have hc := (hR.cardinals h.gch hG).1
  have hcov := hR.not_meagreCoveringEqAleph1In hG
  have hnon : n ↔ ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
    refine ⟨hn G hG, fun hlarge ↦ ?_⟩
    cases n
    · exact (hlarge (hB.labelledSteps.smallUniformity he hG)).elim
    · rfl
  refine ⟨_, (InvariantValues.of_large_covering (iff_of_true rfl hs)
    (iff_of_false Bool.false_ne_true (not_not_intro hb)) hcov hnon).holds_withQSet hc hQ
      (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs) (hB.souslin h.tree hG), hc,
    refinedSplittingIn_of_labels hG (gchIn_implies_chIn h.gch) S (fun _ ↦ hB.good)
      (fun _ ↦ hB.sortedAt hG) (fun _ ↦ hB.cohenAt) h.data.Z h.data.F
      h.isCountableIn_finite fun θ hθ _ hα ↦ ?_⟩
  have hθM := trans aleph1In_mem hθ
  exact hB.labelledSteps.keepsSpinedLabels he hG hα (finSubsetsIn_mem hθM)
    (isCountableIn_finSubsetsIn hθM (isCountableIn_of_mem_aleph1In hθ))

end EfimovSpace

end TopologyByExample.Forcing
