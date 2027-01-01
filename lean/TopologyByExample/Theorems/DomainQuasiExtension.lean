/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainQuasiSober
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.GenericPoints

/-!
# A Scott obstruction for closed extensions

The isolated greatest point of a closed extension cannot be the supremum
of a set of old points if the topology is Scott. Apply this to a dense
directed set obtained from convergent play.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

namespace ClosedExtension

variable {X : Type*} [TopologicalSpace X]

/-- If the closed extension is Scott, then every nonempty directed subset
of the original space has an upper bound in the original space. -/
theorem bounded_of_scott [ScottTopologySpace (ClosedExtension X)]
    {D : Set X} (hn : D.Nonempty) (hd : DirectedOn SpecLE D) :
    ∃ x : X, ∀ d ∈ D, SpecLE d x := by
  have embed {x y : X} : SpecLE (some x) (some y) ↔ SpecLE x y := by
    rw [specLE_iff_specializes, specLE_iff_specializes]
    exact isEmbedding_some.isInducing.specializes_iff
  have hdir : DirectedOn SpecLE (some '' D) := by
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
    exact ⟨some z, mem_image_of_mem _ hz, embed.mpr hxz, embed.mpr hyz⟩
  by_contra h
  have hl : IsSpecLUB (some '' D) point := by
    refine ⟨fun z _ ↦ specLE_iff_specializes.mpr (point_specializes z), ?_⟩
    rintro (_ | x) hu
    · exact specLE_refl _
    · exact (h ⟨x, fun d hd ↦ embed.mp (hu _ (mem_image_of_mem _ hd))⟩).elim
  have ho := (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mp
    (isOpen_singleton_point (X := X))
  obtain ⟨_, ⟨x, -, rfl⟩, hx⟩ := ho.2 _ (hn.image _) hdir point hl (mem_singleton _)
  exact some_ne_point x hx

/-- A hyperconnected space with convergent play has a generic point if
its closed extension carries the Scott topology. -/
theorem hasGenericPoint_of_scott [Nonempty X] [PreirreducibleSpace X]
    [ScottTopologySpace (ClosedExtension X)] (h : ConvergentlyStronglyChoquetSpace X) :
    HasGenericPoint X := by
  obtain ⟨hd, he⟩ := h.directed_dense
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩ isClosed_univ
  obtain ⟨x, hx⟩ := bounded_of_scott (closure_nonempty_iff.mp (he.symm ▸ univ_nonempty)) hd
  have hs := closure_minimal (fun y hy ↦ hx y hy) isClosed_closure
  rw [he] at hs
  exact ⟨x, fun y ↦ specLE_iff_specializes.mp (hs (mem_univ y))⟩

end ClosedExtension

end TopologyByExample
