/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.Networks

/-!
# Countable ranges and subspaces of the Sorgenfrey line

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.SorgenfreySubspaces

open Set Topology TopologicalSpace

variable {X : Type*} [TopologicalSpace X]

/-- A network set witnesses at most one minimum of the map. -/
theorem countable_range_of_open_rays {Y : Type*} [PartialOrder Y] [CountableNetwork X]
    {f : X → Y} (ho : ∀ y, IsOpen (f ⁻¹' Ici y)) : (range f).Countable := by
  obtain ⟨N, hc, hn⟩ := CountableNetwork.out (X := X)
  choose x hx using fun y : range f ↦ y.property
  choose U hu hxU hmin using fun y : range f ↦
    hn (x y) _ (ho y.val) (show y.val ≤ f (x y) from (hx y).ge)
  have := hc.to_subtype
  apply Set.countable_coe_iff.mp
  refine Function.Injective.countable (f := fun y ↦ (⟨U y, hu y⟩ : N)) ?_
  intro y z he
  have he' : U y = U z := congrArg Subtype.val he
  apply Subtype.ext
  apply le_antisymm
  · exact (show y.val ≤ f (x z) from hmin y (he'.symm ▸ hxU z)).trans_eq (hx z)
  · exact (show z.val ≤ f (x y) from hmin z (he' ▸ hxU y)).trans_eq (hx y)

/-- Every continuous map from a space with a countable network to the
Sorgenfrey line has countable image. -/
theorem countable_range [CountableNetwork X] {f : X → SorgenfreyLine} (hf : Continuous f) :
    (range f).Countable :=
  countable_range_of_open_rays fun y ↦ (SorgenfreyLine.isOpen_Ici y).preimage hf

variable {f : X → SorgenfreyLine}

/-- The lower-limit topology admits no uncountable subspace with a countable network. -/
theorem network_iff (hf : IsEmbedding f) : CountableNetwork X ↔ Countable X := by
  constructor
  · intro h
    have := (countable_range hf.continuous).to_subtype
    exact hf.injective.codRestrict (fun x ↦ mem_range_self x) |>.countable
  · intro h
    exact CountableNetwork.of_countable

theorem secondCountable_iff (hf : IsEmbedding f) : SecondCountableTopology X ↔ Countable X := by
  constructor
  · intro h
    have := CountableKNetwork.of_secondCountable (X := X)
    exact (network_iff hf).mp CountableKNetwork.network
  · intro h
    have := hf.firstCountableTopology
    infer_instance

theorem lindelof (hf : IsEmbedding f) : LindelofSpace X :=
  ⟨hf.isLindelof_iff.mpr (HereditarilyLindelofSpace.isLindelof _)⟩

theorem metrizable_iff (hf : IsEmbedding f) : MetrizableSpace X ↔ Countable X := by
  constructor
  · intro h
    have := lindelof hf
    exact (secondCountable_iff hf).mp inferInstance
  · intro h
    have := (secondCountable_iff hf).mpr h
    have := hf.t3Space
    infer_instance

/-- The cosmic alternative excludes uncountable copies, even without separation axioms. -/
theorem countable_of_embedding [CountableNetwork X] {A : Set SorgenfreyLine}
    {g : A → X} (hg : IsEmbedding g) : A.Countable :=
  Set.countable_coe_iff.mp ((network_iff IsEmbedding.subtypeVal).mp
    (CountableNetwork.of_isInducing hg.isInducing))

end TopologyByExample.SorgenfreySubspaces
