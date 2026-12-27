/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerUltrafilters
public import TopologyByExample.Spaces.SplitPowerSmall
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.NetworkSequences

/-!
# Copies of sequences and compactifications

A diagonal sequence converges even in the largest powers. At
continuum many coordinates the obstruction from marked slots
also yields a closed copy of the Stone–Čech compactification.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open Cardinal OpenProblems.Solutions.TbeOp0149

namespace SplitSet

variable (A : SplitSet) (I : Type)

theorem sequence [Nonempty I] : HasNontrivialConvergentSequence (I → A.Point) := by
  have hi : Infinite A.Point :=
    aleph0_le_mk_iff.mp (aleph0_le_continuum.trans_eq A.factor_card.symm)
  let x := Classical.arbitrary A.Point
  have hu (U : Set A.Point) (hx : U ∈ 𝓝 x) : U.Infinite := by
    obtain ⟨f, hf⟩ := (factor_copy A.saturated A.oscillates).embeds hx
    exact infinite_coe_iff.mp (Infinite.of_injective f hf.injective)
  obtain ⟨f, hf, ht⟩ := NetworkSequences.sequence_at (nhds_basis_N x).isCountablyGenerated hu
  exact ⟨_, _, (A.diagonal I).injective.comp hf,
    (A.diagonal I).continuous.continuousAt.tendsto.comp ht⟩

theorem no_dyadic [Nonempty I] : ¬DyadicSpace (I → A.Point) := by
  intro h
  have := A.nontrivial
  let i := Classical.arbitrary I
  obtain ⟨ι, f, hc, hs⟩ := h.out.2.2.resolve_left (not_isEmpty_of_nonempty _)
  have : DyadicSpace A.Point := by
    refine ⟨inferInstance, inferInstance, .inr ⟨ι, fun z ↦ f z i, (continuous_apply i).comp hc, ?_⟩⟩
    intro x
    obtain ⟨z, hz⟩ := hs (fun _ ↦ x)
    exact ⟨z, congrFun hz i⟩
  have : FirstCountableTopology A.Point := ⟨fun p ↦ (nhds_basis_N p).isCountablyGenerated⟩
  exact not_metrizableSpace A.uncountable CompactHausdorff.dyadic_firstCountable_metrizable

theorem contains_beta (h : #I = 𝔠) : ContainsBetaNat (I → A.Point) := by
  have : Infinite I := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans_eq h.symm)
  have := A.nontrivial
  have := separableSpace A.oscillates
  obtain ⟨D, -, hd, hm⟩ := dense_beta (X := A.Point) h
  have : Infinite D := hd.infinite.to_subtype
  let e := Infinite.natEmbedding D
  obtain ⟨-, -, f, hf, -⟩ :=
    hm _ (Subtype.val_injective.comp e.injective) fun _ ↦ Subtype.property _
  exact ⟨f, hf.isEmbedding⟩

end SplitSet

end TopologyByExample.SplitPower
