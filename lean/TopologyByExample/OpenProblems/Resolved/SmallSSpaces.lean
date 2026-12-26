/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.HereditaryCovering
import TopologyByExample.Theorems.WeissCountablyCompact
import TopologyByExample.Theorems.LocallyCountableClopens

/-!
# Reducing the S-space questions to locally countable spaces

A non-Lindelöf regular hereditarily separable space has a right-separated
sequence of length ω₁. Its range is locally countable and regular, hence
zero-dimensional. Since it is uncountable it cannot be Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.SmallSSpaces

open FrontierMined

/-- Extract an uncountable locally countable zero-dimensional S-space. -/
public theorem small_of_op7156 (h : Curated100Frontier7156) :
    ∃ (X : Type) (_ : TopologicalSpace X), HereditarilySeparableSpace X ∧
      LocallyCountableSpace X ∧ ZeroDimensionalSpace X ∧ Uncountable X ∧
      Cardinal.mk X ≤ Cardinal.continuum := by
  obtain ⟨X, t, hs, hr, hl⟩ := h
  obtain ⟨y, U, ho, hx, hsep⟩ := exists_rightSeparated_of_not_lindelofSpace hl
  have hi : Function.Injective y := by
    intro a b hab
    exact le_antisymm
      (le_of_not_gt fun hba ↦ hsep b a hba (hab.symm ▸ hx b))
      (le_of_not_gt fun hab' ↦ hsep a b hab' (hab ▸ hx a))
  have hloc : LocallyCountableSpace (range y) := by
    constructor
    rintro ⟨_, a, rfl⟩
    refine ⟨Subtype.val ⁻¹' U a, ((ho a).preimage continuous_subtypeVal).mem_nhds (hx a), ?_⟩
    apply (((OmegaOne.countable_Iic a).image y).preimage Subtype.val_injective).mono
    rintro ⟨_, b, rfl⟩ hb
    exact ⟨b, le_of_not_gt (fun hab ↦ hsep a b hab hb), rfl⟩
  refine ⟨range y, inferInstance, HereditarilySeparableSpace.subtype _, hloc,
    zeroDimensional_of_regular_locallyCountable, not_countable_iff.mp ?_,
    Cardinal.mk_range_le.trans ?_⟩
  · intro hc
    apply not_countable_univ (α := OmegaOne)
    simpa only [preimage_range] using (countable_coe_iff.mp hc).preimage hi
  · change Cardinal.mk (Ordinal.ToType (Ordinal.omega 1)) ≤ Cardinal.continuum
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact Cardinal.aleph_one_le_continuum

/-- Requiring zero-dimensionality does not change the existence question. -/
public theorem op7847_iff_op7156 : Curated100Frontier7847 ↔ Curated100Frontier7156 := by
  constructor
  · rintro ⟨X, t, hs, hz, hl⟩
    exact ⟨X, t, hs, inferInstance, hl⟩
  · intro h
    obtain ⟨X, t, hs, hc, hz, hu, -⟩ := small_of_op7156 h
    exact ⟨X, t, hs, hz, fun _ ↦ not_countable (α := X) LocallyCountableSpace.countable⟩

/-- Complete regularity may likewise replace regularity. -/
public theorem op7184_iff_op7156 : Curated100Frontier7184 ↔ Curated100Frontier7156 := by
  constructor
  · rintro ⟨X, t, hr, hs, hl⟩
    exact ⟨X, t, hs, inferInstance, hl⟩
  · intro h
    obtain ⟨X, t, hs, hz, hl⟩ := op7847_iff_op7156.mpr h
    exact ⟨X, t, inferInstance, hs, hl⟩

end TopologyByExample.OpenProblems.Resolved.SmallSSpaces
