/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
public import TopologyByExample.Operators.SparseTwin001
import TopologyByExample.Operators.ProductTransfers

/-!
# Finite discrete subspaces of closed extensions and indiscrete products

Removing the added point from a discrete set leaves a discrete subset of
the original space. A map inducing the topology restricts to an embedding
on any discrete subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Adjoining a single dense isolated point preserves and reflects finiteness
of all discrete subspaces. -/
theorem ClosedExtension.noInfiniteDiscrete_iff :
    NoInfiniteDiscreteSubspace (ClosedExtension X) ↔ NoInfiniteDiscreteSubspace X := by
  refine ⟨fun _ ↦ NoInfiniteDiscreteSubspace.of_embedding isClosedEmbedding_some.isEmbedding, ?_⟩
  intro h
  constructor
  intro D hd
  have hf := h.out _ (hd.preimage isClosedEmbedding_some.continuous.continuousOn some_injective)
  refine ((hf.image some).insert point).subset fun x hx ↦ ?_
  cases x with
  | point => exact .inl rfl
  | coe x => exact .inr ⟨x, hx, rfl⟩

namespace NoInfiniteDiscreteSubspace

/-- A map inducing the topology carries discrete subspaces injectively
to discrete subspaces. -/
theorem of_inducing {f : X → Y} (hf : IsInducing f) [h : NoInfiniteDiscreteSubspace Y] :
    NoInfiniteDiscreteSubspace X := by
  constructor
  intro D hd
  refine (h.out _ (hd.image hf)).of_finite_image ?_
  intro x hx y hy he
  obtain ⟨U, hu, heq⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd y hy
  obtain ⟨V, -, rfl⟩ := hf.isOpen_iff.mp hu
  have hm : f y ∈ V := (heq.ge (mem_singleton _)).1
  exact heq.le ⟨show f x ∈ V from he.symm ▸ hm, hx⟩

/-- An indiscrete factor preserves finiteness of all discrete subspaces. -/
theorem prod_indiscrete [NoInfiniteDiscreteSubspace X] [IndiscreteTopology Y] :
    NoInfiniteDiscreteSubspace (X × Y) :=
  of_inducing isInducing_fst_of_indiscreteTopology

end NoInfiniteDiscreteSubspace

end TopologyByExample
