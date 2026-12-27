/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Contracts
public import Mathlib.Topology.MetricSpace.PiNat

/-!
# Cell-like compacta and maps

A compactum is cell-like if it admits an embedding in the
Hilbert cube whose image contracts within each of its open
neighborhoods. We can exhibit the homotopies on the original
compactum and transport them to the image.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Set Topology TopologicalSpace

/-- The ordinary Hilbert cube. -/
abbrev Cube := ℕ → I

/-- Cell-like as a subset of the Hilbert cube. -/
def InCube (K : Set Cube) : Prop :=
  IsCompact K ∧ K.Nonempty ∧
    ∀ U, IsOpen U → K ⊆ U → ContractsWithin (Subtype.val : K → Cube) U

/-- A space with a cell-like realization in the cube. -/
def Compactum (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ e : X → Cube, IsEmbedding e ∧ InCube (range e)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous surjection with cell-like fibres. -/
def CellMap (f : X → Y) : Prop :=
  Continuous f ∧ Surjective f ∧ ∀ y, Compactum (f ⁻¹' {y} : Set X)

namespace Compactum

theorem of_homeomorph (h : Compactum Y) (u : X ≃ₜ Y) : Compactum X := by
  obtain ⟨e, he, h⟩ := h
  refine ⟨e ∘ u, he.comp u.isEmbedding, ?_⟩
  rwa [u.surjective.range_comp]

theorem of_contraction [CompactSpace X] [Nonempty X] {e : X → Cube}
    (hc : Continuous e) (hi : Injective e)
    (h : ∀ U, IsOpen U → range e ⊆ U → ContractsWithin e U) : Compactum X := by
  have he := (hc.isClosedEmbedding hi).isEmbedding
  refine ⟨e, he, isCompact_range hc, range_nonempty _, ?_⟩
  intro U ho hu
  have a := (h U ho hu).pre he.toHomeomorph.symm.continuous
  have eq : e ∘ he.toHomeomorph.symm = Subtype.val :=
    funext fun x ↦ congrArg Subtype.val (he.toHomeomorph.apply_symm_apply x)
  rwa [eq] at a

theorem of_embedding [CompactSpace X] [Nonempty X] {e : X → Y}
    (hc : Continuous e) (hi : Injective e)
    (h : ∀ U, IsOpen U → range e ⊆ U → ContractsWithin e U)
    {v : Y → Cube} (hv : Continuous v) (hj : Injective v) : Compactum X := by
  refine of_contraction (hv.comp hc) (hj.comp hi) ?_
  intro U ho hu
  have hs : range e ⊆ v ⁻¹' U := by
    rintro _ ⟨x, rfl⟩
    exact hu (mem_range_self x)
  exact (h _ (ho.preimage hv) hs).post hv (fun _ hx ↦ hx)

theorem of_subsingleton [Nonempty X] [Subsingleton X] : Compactum X := by
  have : CompactSpace X := inferInstance
  let e : X → Cube := fun _ ↦ 0
  refine of_contraction (e := e) continuous_const (fun _ _ _ ↦ Subsingleton.elim _ _) ?_
  intro U _ hu
  have h : (0 : Cube) ∈ U := hu ⟨Classical.arbitrary X, rfl⟩
  exact ⟨0, fun _ ↦ 0, h, continuous_const, fun _ ↦ h, fun _ ↦ rfl, fun _ ↦ rfl⟩

end Compactum

end TopologyByExample.CellLike
