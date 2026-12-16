/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SmallClasses

/-!
# Bases in chains and selection in Cantor spaces

A well ordering of a nested system of open neighbourhoods extracts a decreasing
basis by discarding every set containing an earlier one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace HereditarilyConnectedSpace

variable {X : Type*} [TopologicalSpace X] [HereditarilyConnectedSpace X]

private structure Nbhd (x : X) where
  val : Set X
  property : IsOpen val ∧ x ∈ val

/-- A well-ordering of the neighbourhoods yields a well-ordered decreasing basis. -/
theorem wellBased_chain : RadialMore.WellBased X := by
  classical
  constructor
  intro x
  let A := Nbhd x
  let : LinearOrder A := WellOrderingRel.isWellOrder.linearOrder
  have : WellFoundedLT A := (WellOrderingRel.isWellOrder (α := A)).wf
  let J := {U : A | ∀ V : A, V < U → ¬V.val ⊆ U.val}
  have refineOpen (U : A) : ∃ V : J, V.val.val ⊆ U.val := by
    obtain ⟨V, hv, hm⟩ := wellFounded_lt.has_min {V : A | V.val ⊆ U.val} ⟨U, Subset.rfl⟩
    exact ⟨⟨V, fun W h h' ↦ hm W (h'.trans hv) h⟩, hv⟩
  obtain ⟨a, _⟩ := refineOpen ⟨univ, isOpen_univ, trivial⟩
  have : Nonempty J := ⟨a⟩
  have : WellFoundedLT J := InvImage.wf Subtype.val (wellFounded_lt (α := A))
  apply RadialMore.based (I := J) (B := fun j ↦ j.val.val)
  constructor
  · apply Filter.hasBasis_iff.mpr
    intro V
    refine ⟨fun h ↦ ?_, fun ⟨j, _, hj⟩ ↦
      mem_of_superset (j.val.property.1.mem_nhds j.val.property.2) hj⟩
    obtain ⟨U, hUV, ho, hx⟩ := mem_nhds_iff.mp h
    obtain ⟨j, hj⟩ := refineOpen ⟨U, ho, hx⟩
    exact ⟨j, trivial, hj.trans hUV⟩
  · intro i j h
    rcases h.eq_or_lt with h | h
    · rw [h]
    exact (subset_or_subset i.val.property.1 j.val.property.1).resolve_left (j.property _ h)

/-- Principal upper sets are neighbourhoods of every strictly larger point. -/
theorem cSpace : CSpace X where
  exists_mem_interior_saturation U hu x hx := by
    by_cases h : ∀ y ∈ U, ∀ V : Set X, IsOpen V → x ∈ V → y ∈ V
    · refine ⟨x, hx, mem_interior_iff_mem_nhds.mpr
        (mem_of_superset (hu.mem_nhds hx) fun y hy ↦ ?_)⟩
      rw [saturation_singleton_eq]
      exact specLE_iff_forall_isOpen.mpr (h y hy)
    push Not at h
    obtain ⟨y, hy, V, hv, hxv, hyv⟩ := h
    refine ⟨y, hy, mem_interior_iff_mem_nhds.mpr
      (mem_of_superset (hv.mem_nhds hxv) fun z hz ↦ ?_)⟩
    rw [saturation_singleton_eq]
    exact specLE_iff_forall_isOpen.mpr fun W hw hyw ↦
      ((subset_or_subset hv hw).resolve_right fun he ↦ hyv (he hyw)) hz

end HereditarilyConnectedSpace

/-- Every diagonal through the rows can be excluded by testing one coordinate. -/
theorem CantorCubeTwoToC.not_alphaFour : ¬Alpha.Space .four Space := by
  obtain ⟨e⟩ := Alpha.codes
  have hi : Function.Injective (fun x : unitInterval ↦ ({x.val} : Set ℝ)) :=
    singleton_injective.comp Subtype.val_injective
  exact Alpha.power (e ∘ Function.invFun (fun x : unitInterval ↦ ({x.val} : Set ℝ)))
    (e.surjective.comp (Function.invFun_surjective hi))

/-- Cantor space maps continuously onto a nondegenerate real interval. -/
theorem cantor_not_rothberger : ¬CoverGames.Wins .point .one .sequence (ℕ → Bool) := by
  have : Nonempty (Icc (0 : ℝ) 5) := ⟨⟨0, le_rfl, by norm_num⟩⟩
  obtain ⟨f, hf, hs⟩ := exists_nat_bool_continuous_surjective_of_compact (Icc (0 : ℝ) 5)
  refine CoverGames.not_rothberger_of_interval (continuous_subtypeVal.comp hf) ?_
  intro x hx
  obtain ⟨y, hy⟩ := hs ⟨x, hx⟩
  exact ⟨y, congrArg Subtype.val hy⟩

/-- The degree-one Hurewicz theorem detects nontrivial abelian fundamental groups. -/
theorem simple_of_path_abelian_h1 {X : Type*} [TopologicalSpace X] [Nonempty X]
    [PathPreconnectedSpace X] [AbelianFundamentalGroupSpace X] [TrivialFirstHomologySpace X] :
    SimplyConnectedSpace X := by
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  exact pathConnected_abelianFundamentalGroup_trivialFirstHomology_simplyConnected

end TopologyByExample
