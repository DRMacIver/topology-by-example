/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoRelative
public import TopologyByExample.Cardinals.Inequalities
import all TopologyByExample.Theorems.SmallWeightPseudo

/-!
# Pseudoradiality at character at most aleph one

Index a local base by countable ordinals. For a radially closed
set in a sequentially compact space, countable compactness lets
one meet every bounded initial segment of the closed neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open Cardinal Cardinals RadialMore

universe u

variable {X : Type u} [TopologicalSpace X] [RegularSpace X]

/-- Small character suffices in the small-weight pseudoradiality argument. -/
theorem pseudo_of_character [SeqCompactSpace X] (h : character X ≤ ℵ₁) : Pseudo X := by
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  obtain ⟨B, hb, hs, hw⟩ := (character_le_iff aleph0_lt_aleph_one.le).mp h x
  have emb : Nonempty (B ↪ OmegaOne) := by
    rw [← lift_mk_le', OrdinalCardinalities.omegaOne, lift_uzero, lift_aleph, Ordinal.lift_one]
    exact hw
  obtain ⟨r⟩ := emb
  have hsc : IsSeqCompact A := by
    intro f hf
    obtain ⟨y, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq f
    exact ⟨y, ha.mem (fun n ↦ hf (φ n)) ht, φ, hφ, ht⟩
  choose C hn hc he using fun i : B ↦
    exists_mem_nhds_isClosed_subset ((hb i i.property).1.mem_nhds (hb i i.property).2)
  choose f hf hm using fun a : OmegaOne ↦ RadialMore.meet_closed_nhds hsc.isCountablyCompact hx
    ((OmegaOne.countable_Iic a).preimage r.injective) C hn hc
  refine ha.mem hf (tendsto_nhds.mpr fun U hu hx' ↦ ?_)
  obtain ⟨V, hv, hsub⟩ := hs U hu hx'
  let i : B := ⟨V, hv⟩
  exact (eventually_ge_atTop (r i)).mono fun a h ↦ hsub (he i (hm a i h))

theorem pseudo_iff [CountablyCompactSpace X] (h : character X ≤ ℵ₁) :
    Pseudo X ↔ SeqCompactSpace X :=
  ⟨fun _ ↦ Pseudo.seqCompactSpace, fun _ ↦ pseudo_of_character h⟩

theorem pseudo_iff_basis [CountablyCompactSpace X]
    (h : ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B ≤ ℵ₁) :
    Pseudo X ↔ SeqCompactSpace X :=
  pseudo_iff ((character_le_weight X).trans ((weight_le_iff aleph0_lt_aleph_one.le).mpr h))

end TopologyByExample.MartinPower
