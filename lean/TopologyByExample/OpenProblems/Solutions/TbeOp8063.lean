/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Spaces.CountableDeletion
public import TopologyByExample.Theorems.BaireUncountableOpen
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.GridProperties

/-!
# An anticompact space with a dispersion point that is not strongly connected (TBE-OP-8063)

The Knaster–Kuratowski fan is a Baire metric space without isolated points, so its nonempty open
sets are uncountable. Its countable-deletion refinement therefore is anticompact, keeps the apex
as a dispersion point, and has the distance to the apex as a nonconstant continuous real function.

The refinement is `TopologyByExample.CountableDeletion`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8063

open TopologyByExample.KnasterKuratowski

/-- The Knaster–Kuratowski fan has no isolated points. -/
theorem fanNotIsolated (x : KnasterKuratowskiFan) : ¬ IsOpen ({x} : Set KnasterKuratowskiFan) := by
  intro h
  by_cases hx : x = apexPt
  · subst hx
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 h apexPt rfl
    obtain ⟨q', -, hq'⟩ := exists_toFan_near_apex baseParam hε
    exact (range_toFan.subset ⟨q', rfl⟩) (hball hq')
  · obtain ⟨q, rfl⟩ : x ∈ range toFan := range_toFan ▸ hx
    have hpre : toFan ⁻¹' {toFan q} = {q} := by
      ext r
      simp [isEmbedding_toFan.injective.eq_iff]
    exact not_isOpen_singleton_params q (hpre ▸ h.preimage continuous_toFan)

/-- Every nonempty open set of the Knaster–Kuratowski fan is uncountable. -/
theorem fanNotCountable (U : Set KnasterKuratowskiFan) (hU : IsOpen U) (hne : U.Nonempty) :
    ¬ U.Countable := by
  have := KnasterKuratowskiFan.baireSpace
  exact notCountableOfIsOpen fanNotIsolated hU hne

/-- TBE-OP-8063 has a positive answer. -/
theorem curated100Frontier8063 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8063 := by
  have := KnasterKuratowskiFan.preconnectedSpace
  have hpre : PreconnectedSpace (CountableDeletion KnasterKuratowskiFan) :=
    CountableDeletion.preconnectedSpace fanNotCountable
  have hdisp : IsTotallyDisconnected
      ({CountableDeletion.mk apexPt}ᶜ : Set (CountableDeletion KnasterKuratowskiFan)) := by
    refine CountableDeletion.isTotallyDisconnectedOfOut ?_
    convert isTotallyDisconnected_compl_apexPt using 1
    ext z
    exact ⟨fun ⟨y, hy, hyz⟩ ↦ hyz ▸ hy, fun hz ↦ ⟨z, hz, rfl⟩⟩
  refine ⟨CountableDeletion KnasterKuratowskiFan, inferInstance,
    CountableDeletion.anticompactSpace, @HasDispersionPoint.mk _ _ hpre ⟨_, hdisp⟩, ?_⟩
  intro h
  have hne : toFan baseParam ≠ apexPt := range_toFan.subset ⟨baseParam, rfl⟩
  have := h.apply_eq_apply
    ⟨fun y ↦ dist (CountableDeletion.out y) apexPt,
      CountableDeletion.continuousOut.dist continuous_const⟩
    (CountableDeletion.mk (toFan baseParam)) (CountableDeletion.mk apexPt)
  simp only [ContinuousMap.coe_mk] at this
  change dist (toFan baseParam) apexPt = dist apexPt apexPt at this
  rw [dist_self, dist_eq_zero] at this
  exact hne this

end TopologyByExample.OpenProblems.Solutions.TbeOp8063
