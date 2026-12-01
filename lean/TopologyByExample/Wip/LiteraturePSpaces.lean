/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# P-spaces

A P-space is a space in which every countable intersection of open sets is open.
The definition does not include a separation axiom. Countable subsets of a T₁ P-space
are closed, and first-countable T₁ P-spaces are discrete. Continuous maps to first-countable
T₁ spaces have open fibres; on a preconnected domain they are constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- A P-space is a space in which every Gδ set is open. -/
@[mk_iff]
class PSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Countable intersections of open sets are open. -/
  isOpen_of_isGδ : ∀ s : Set X, IsGδ s → IsOpen s

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every Gδ subset of a P-space is open. -/
theorem isOpen_of_isGδ [PSpace X] {s : Set X} (hs : IsGδ s) : IsOpen s :=
  PSpace.isOpen_of_isGδ s hs

/-- Countable intersections of open subsets of a P-space are open. -/
theorem PSpace.isOpen_iInter [PSpace X] {ι : Type*} [Countable ι]
    (s : ι → Set X) (hs : ∀ i, IsOpen (s i)) : IsOpen (⋂ i, s i) :=
  TopologyByExample.isOpen_of_isGδ (IsGδ.iInter_of_isOpen hs)

/-- The P-space property is inherited along inducing maps. -/
theorem PSpace.of_isInducing [PSpace Y] {f : X → Y} (hf : Topology.IsInducing f) :
    PSpace X where
  isOpen_of_isGδ s hs := by
    obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
    choose v hv heq using fun n => hf.isOpen_iff.mp (hu n)
    have hopen : IsOpen (⋂ n, v n) := PSpace.isOpen_iInter v hv
    have he : (⋂ n, u n) = f ⁻¹' (⋂ n, v n) := by
      simp only [preimage_iInter, heq]
    rw [he]
    exact hopen.preimage hf.continuous

/-- Every subspace of a P-space is a P-space. -/
instance PSpace.subtype [PSpace X] (s : Set X) : PSpace s :=
  PSpace.of_isInducing Topology.IsEmbedding.subtypeVal.isInducing

/-- The P-space property is invariant under homeomorphism. -/
theorem Homeomorph.pSpace_iff (e : X ≃ₜ Y) : PSpace X ↔ PSpace Y := by
  constructor
  · intro h
    let := h
    exact PSpace.of_isInducing e.symm.isInducing
  · intro h
    let := h
    exact PSpace.of_isInducing e.isInducing

/-- Every discrete space is a P-space. -/
instance (priority := 100) DiscreteTopology.pSpace [DiscreteTopology X] : PSpace X where
  isOpen_of_isGδ s _ := isOpen_discrete s

/-- Countable subsets of a T₁ P-space are closed. -/
theorem PSpace.isClosed_of_countable [PSpace X] [T1Space X] {s : Set X}
    (hs : s.Countable) : IsClosed s :=
  isOpen_compl_iff.mp (TopologyByExample.isOpen_of_isGδ hs.isGδ_compl)

/-- A countable T₁ P-space is discrete. -/
theorem PSpace.discreteTopology_of_countable [PSpace X] [T1Space X] [Countable X] :
    DiscreteTopology X :=
  discreteTopology_iff_forall_isClosed.mpr fun s =>
    PSpace.isClosed_of_countable (to_countable s)

/-- Countable subsets of a T₁ P-space carry the discrete subspace topology. -/
theorem PSpace.discreteTopology_subtype [PSpace X] [T1Space X] {s : Set X}
    (hs : s.Countable) : DiscreteTopology s := by
  let := hs.to_subtype
  exact PSpace.discreteTopology_of_countable

/-- A first-countable T₁ P-space is discrete. -/
theorem PSpace.discreteTopology [PSpace X] [T1Space X] [FirstCountableTopology X] :
    DiscreteTopology X :=
  discreteTopology_iff_isOpen_singleton.mpr fun x =>
    TopologyByExample.isOpen_of_isGδ (IsGδ.singleton x)

/-- Fibres of continuous maps from a P-space to a first-countable T₁ space are open. -/
theorem PSpace.isOpen_fiber [PSpace X] [FirstCountableTopology Y] [T1Space Y]
    {f : X → Y} (hf : Continuous f) (y : Y) : IsOpen (f ⁻¹' {y}) :=
  TopologyByExample.isOpen_of_isGδ ((IsGδ.singleton y).preimage hf)

/-- Maps from a preconnected P-space to a first-countable T₁ space are constant. -/
theorem PSpace.apply_eq_apply [PSpace X] [PreconnectedSpace X]
    [FirstCountableTopology Y] [T1Space Y] {f : X → Y} (hf : Continuous f)
    (x y : X) : f x = f y := by
  have hcl : IsClopen (f ⁻¹' {f x}) :=
    ⟨isClosed_singleton.preimage hf, PSpace.isOpen_fiber hf (f x)⟩
  have hsub := isPreconnected_univ.subset_isClopen hcl ⟨x, mem_univ x, rfl⟩
  exact (hsub (mem_univ y)).symm

/-- Every preconnected P-space is strongly connected. -/
theorem PSpace.stronglyConnectedSpace [PSpace X] [PreconnectedSpace X] :
    StronglyConnectedSpace X where
  apply_eq_apply f x y := PSpace.apply_eq_apply f.continuous x y

/-- On P-spaces preconnectedness is equivalent to constancy of continuous real functions. -/
theorem PSpace.preconnectedSpace_iff_stronglyConnectedSpace [PSpace X] :
    PreconnectedSpace X ↔ StronglyConnectedSpace X := by
  constructor
  · intro h
    let := h
    exact PSpace.stronglyConnectedSpace
  · intro h
    let := h
    infer_instance

end TopologyByExample
