/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteLabels
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.AlexandrovDiscrete
import TopologyByExample.Theorems.PartialGroup
import TopologyByExample.Theorems.PartialSober
import Mathlib.Tactic.TypeStar

/-!
# Discrete levels of finite labellings

Every finite labelling has an open least neighbourhood and finitely many
restrictions. These properties pass to the orbit space. Stratifying the
orbits by the size of their closures gives discrete subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.FiniteLabels

variable {G : Type*}

/-- The finite list of nonblank entries specifies a least open neighbourhood. -/
theorem total_alexandrov : AlexandrovDiscrete (Total G) where
  isOpen_sInter S hS := by
    refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    have ho := PartialLabels.open_nhdsKer_of_finite x.property
    refine ⟨_, ?_, ho.preimage continuous_subtypeVal, mem_nhdsKer_singleton.mpr specializes_rfl⟩
    intro y hy
    have hs : y ⤳ x := (subtype_specializes_iff y x).mpr (mem_nhdsKer_singleton.mp hy)
    exact mem_sInter.mpr fun U hu ↦ hs.mem_open (hS U hu) (mem_sInter.mp hx U hu)

private theorem finite_closure_total (a : Total G) : (closure {a}).Finite := by
  refine (PartialLabels.finite_closure_of_finite a.property).of_injOn
    (f := Subtype.val) ?_ Subtype.val_injective.injOn
  intro x hx
  exact specializes_iff_mem_closure.mp
    ((subtype_specializes_iff a x).mp (specializes_iff_mem_closure.mpr hx))

variable [Group G]

/-- The quotient of the finite labellings is Alexandrov. -/
theorem alexandrov : AlexandrovDiscrete (Space G) := by
  have : AlexandrovDiscrete (Total G) := total_alexandrov
  exact alexandrovDiscrete_coinduced (f := project (G := G))

/-- Open charts in the quotient inherit T₀ from the space of partial labels. -/
theorem t0 : T0Space (Space G) := by
  have : T0Space (PartialLabels.Total G) := PartialLabels.total_t0
  apply T0Space.of_open_cover
  intro x
  obtain ⟨y, rfl⟩ := quotient_covering.surjective x
  obtain ⟨e, hy, he⟩ := quotient_covering.isCoveringMap.isLocalHomeomorph y
  exact ⟨e.target, he.symm ▸ e.map_source hy, e.open_target, e.toHomeomorphSourceTarget.t0Space⟩

/-- Every specialisation of an orbit is represented by a restriction of
any chosen representative. In particular there are only finitely many. -/
theorem finite_closure (x : Space G) : (closure {x}).Finite := by
  have : AlexandrovDiscrete (Total G) := total_alexandrov
  have hq := quotient_covering (G := G)
  obtain ⟨a, rfl⟩ := hq.surjective x
  refine ((finite_closure_total a).image project).subset ?_
  intro y hy
  obtain ⟨b, rfl⟩ := hq.surjective y
  have ho : IsOpen (project '' nhdsKer {b}) := hq.isCoveringMap.isOpenMap _ isOpen_nhdsKer
  obtain ⟨c, hc, he⟩ := (specializes_iff_mem_closure.mpr hy).mem_open ho
    (mem_image_of_mem _ (subset_nhdsKer (mem_singleton b)))
  obtain ⟨g, hg⟩ := hq.apply_eq_iff_mem_orbit.mp he.symm
  refine ⟨g • b, specializes_iff_mem_closure.mp ?_, hq.map_smul g⟩
  rw [← hg]
  exact (mem_nhdsKer_singleton.mp hc).map (hq.continuous_const_smul g)

/-- A least neighbourhood isolates its generator among points whose
closures have the same size. -/
theorem countableDimensional : CountableDimensionalSpace (Space G) := by
  have : AlexandrovDiscrete (Space G) := alexandrov
  have : T0Space (Space G) := t0
  let S (n : ℕ) := {x : Space G | (closure {x}).ncard = n}
  refine ⟨S, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨_, rfl⟩, fun n ↦ ?_⟩
  have : DiscreteTopology (S n) := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    have he : Subtype.val ⁻¹' nhdsKer {x.val} = ({x} : Set (S n)) := by
      refine Subset.antisymm ?_
        (singleton_subset_iff.mpr (mem_nhdsKer_singleton.mpr specializes_rfl))
      intro y hy
      have hs := specializes_iff_closure_subset.mp (mem_nhdsKer_singleton.mp hy)
      have he := eq_of_subset_of_ncard_le hs (y.property.trans x.property.symm).le
        (finite_closure y.val)
      exact Subtype.ext (inseparable_iff_closure_eq.mpr he.symm).eq
    rw [← he]
    exact isOpen_nhdsKer.preimage continuous_subtypeVal
  infer_instance

/-- The compact-open homeomorphism group has continuous operations. -/
theorem compactOpen : CompactOpenHomeoGroup (Space G) := by
  have : AlexandrovDiscrete (Space G) := alexandrov
  refine compactOpen_of_finite_downsets fun x _ _ hx ↦
    ⟨x, hx, specializes_rfl, ?_, finite_closure x⟩
  rw [saturation, ← nhdsKer_def]
  exact isOpen_nhdsKer

end TopologyByExample.FiniteLabels
