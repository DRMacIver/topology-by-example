/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Pytkeev
public import TopologyByExample.Theorems.RigidTraces.Rigidity
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Theorems.NodecCompactSets

/-!
# Crowded nodec traces on every dense set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open BooleanLuzin

/-- Finite compact sets cannot contain any open piece of a crowded T₁ space. -/
theorem nowhere_compact {X : Type*} [TopologicalSpace X] [T1Space X] [AnticompactSpace X]
    (hn : ¬ HasIsolatedPoint X) : NowhereLocallyCompactSpace X := by
  constructor
  intro K hk
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  have hf : (K \ {x}).Finite := (AnticompactSpace.finite_of_isCompact K hk).sdiff
  have he : interior K \ (K \ {x}) = {x} := by
    have hh : interior K ⊆ K := interior_subset
    grind
  exact hn ⟨x, he ▸ isOpen_interior.sdiff hf.isClosed⟩

variable {S : Set Branch}

instance : T2Space (Lift S) := t2

theorem submetrizable : SubmetrizableSpace (Lift S) :=
  RealExtension.submetrizableSpace_of_continuous_injective continuous_project project_injective

theorem extremal (hd : Dense S) : ExtremallyDisconnected (Lift S) :=
  extremallyDisconnected direction hd

theorem no_isolated (hd : Dense S) : ¬ HasIsolatedPoint (Lift S) := by
  rintro ⟨x, hx⟩
  have h := patch hd hx (singleton_nonempty _)
  rw [image_singleton, isClosed_singleton.closure_eq] at h
  obtain ⟨z, hz⟩ := h
  obtain rfl := mem_singleton_iff.mp (interior_subset hz)
  obtain ⟨n, hn⟩ := cyl_basis (mem_interior_iff_mem_nhds.mp hz)
  obtain ⟨y, hy, hny⟩ := nonempty_shell (project x) n
  exact hny ((mem_singleton_iff.mp (hn hy)).symm ▸ self_mem_cyl _ _)

/-- Nowhere density is unchanged under projection. -/
theorem nowhere_iff (hd : Dense S) {A : Set (Lift S)} :
    IsNowhereDense A ↔ IsNowhereDense (project '' A) := by
  refine ⟨nowhereDense_image direction hd, fun h ↦ ?_⟩
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  have hn := patch hd isOpen_interior ⟨x, hx⟩
  have hm : project '' interior (closure A) ⊆ closure (project '' A) :=
    (image_mono interior_subset).trans (image_closure_subset_closure_image continuous_project)
  exact hn.ne_empty (eq_empty_of_subset_empty
    ((interior_mono (closure_minimal hm isClosed_closure)).trans h.subset))

/-- The shell construction lets us separate each excluded point from
an entire nowhere dense set. -/
theorem nodec (hd : Dense S) : NodecSpace (Lift S) := by
  intro A hn
  have h := (nowhere_iff hd).mp hn
  have ho := isClosed_closure (s := project '' A) |>.isOpen_compl
  have hd' := interior_eq_empty_iff_dense_compl.mp h
  refine isOpen_compl_iff.mp ((model direction S).isOpen_iff.mpr fun x hx ↦ ?_)
  obtain ⟨V, hv, hv', hs⟩ := direction_remote (project x) ho hd'
  refine ⟨V, hv', hv, fun z hz ha ↦ ?_⟩
  rcases hs (BooleanLuzin.mem_closure hz) with he | hm
  · exact hx (project_injective he ▸ ha)
  exact hm (subset_closure (mem_image_of_mem _ ha))

/-- The refinement has the ordinary nowhere dense sets, and all of
them are closed and discrete. -/
theorem nowhere_dense_tests (hd : Dense S) :
    (∀ A : Set (Lift S), IsNowhereDense A ↔ IsNowhereDense (project '' A)) ∧
      (∀ A : Set (Lift S), IsNowhereDense A → IsClosed A ∧ IsDiscrete A) ∧
      NodecSpace (Lift S) :=
  ⟨fun _ ↦ nowhere_iff hd,
    fun A h ↦ ⟨nodec hd A h, NodecSpace.iff_discrete.mp (nodec hd) A h⟩, nodec hd⟩

theorem pytkeev (hd : Dense S) : PytkeevSpace (Lift S) := by
  have := pi_weight hd
  exact crowded_weight (nodec hd) (no_isolated hd)

theorem nowhere (hd : Dense S) : NowhereLocallyCompactSpace (Lift S) := by
  have := (nodec hd).anticompact (no_isolated hd)
  exact nowhere_compact (no_isolated hd)

end TopologyByExample.RigidTraces
