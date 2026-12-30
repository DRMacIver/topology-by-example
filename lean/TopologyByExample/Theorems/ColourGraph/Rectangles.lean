/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Constructions.SumProd

/-!
# Countable rectangle covers on a graph

A graph map gives two coordinates inducing the topology, with the
first coordinate injective. For two separated sets, cover one by
rectangles avoiding the other even after taking the closure in the
second coordinate. A countable basis in that coordinate suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

/-- A space presented as the graph of a map on a subspace of D. -/
structure GraphMap (X D Y : Type*) [TopologicalSpace X] [TopologicalSpace D]
    [TopologicalSpace Y] where
  /-- Horizontal coordinate, determining the entire point. -/
  base : X → D
  /-- Vertical coordinate. -/
  value : X → Y
  /-- The horizontal coordinate is injective. -/
  injective : Injective base
  /-- The topology agrees with the subspace topology on the graph. -/
  inducing : IsInducing (fun x ↦ (base x,value x))

variable {X D Y : Type*} [TopologicalSpace X] [TopologicalSpace D] [TopologicalSpace Y]

namespace GraphMap

variable (g : GraphMap X D Y) {A B : Set X}

/-- Projection onto the first factor is continuous. -/
theorem continuous_base : Continuous g.base := g.inducing.continuous.fst

/-- Projection onto the second factor is continuous. -/
theorem continuous_value : Continuous g.value := g.inducing.continuous.snd

/-- The trace of a rectangle on the graph. -/
def rect (H : Set D) (K : Set Y) : Set X := g.base ⁻¹' H ∩ g.value ⁻¹' K

/-- Open rectangles give open traces. -/
theorem rect_open {H : Set D} {K : Set Y} (h : IsOpen H) (k : IsOpen K) :
    IsOpen (g.rect H K) :=
  (h.preimage g.continuous_base).inter (k.preimage g.continuous_value)

/-- Closed rectangles give closed traces. -/
theorem rect_closed {H : Set D} {K : Set Y} (h : IsClosed H) (k : IsClosed K) :
    IsClosed (g.rect H K) :=
  (h.preimage g.continuous_base).inter (k.preimage g.continuous_value)

/-- An open set around a graph point contains the trace of a rectangle. -/
theorem rectangle {U : Set X} (hu : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ H K, IsOpen H ∧ IsOpen K ∧ x ∈ g.rect H K ∧ g.rect H K ⊆ U := by
  obtain ⟨V,hv,rfl⟩ := g.inducing.isOpen_iff.mp hu
  obtain ⟨H,K,ho,hk,hx',hx'',hs⟩ := isOpen_prod_iff.mp hv _ _ hx
  exact ⟨H,K,ho,hk,⟨hx',hx''⟩,fun y hy ↦ hs
    (show (g.base y,g.value y) ∈ H ×ˢ K from hy)⟩

/-- A countable rectangle cover of A whose rectangles avoid B even
after closing the vertical factor. -/
structure Side (A B : Set X) where
  /-- Horizontal open sets. -/
  H : ℕ → Set D
  /-- Vertical open sets. -/
  K : ℕ → Set Y
  /-- Horizontal openness. -/
  horizontal : ∀ n, IsOpen (H n)
  /-- Vertical openness. -/
  vertical : ∀ n, IsOpen (K n)
  /-- Every point on this side lies in a rectangle. -/
  cover : ∀ x ∈ A, ∃ n, x ∈ g.rect (H n) (K n)
  /-- Closing the vertical factor avoids the other side. -/
  avoid : ∀ x ∈ B, ∀ n, g.base x ∈ H n → g.value x ∉ closure (K n)

/-- A countable basis in the second factor suffices for the rectangle cover. -/
theorem side_exists [RegularSpace Y] [SecondCountableTopology Y]
    (h : Disjoint A (closure B)) : Nonempty (g.Side A B) := by
  obtain ⟨K,hK⟩ := exists_seq_basis Y
  let W (n : ℕ) := {U : Set D | IsOpen U ∧
    ∀ x ∈ B, g.base x ∈ U → g.value x ∉ closure (K n)}
  refine ⟨⟨fun n ↦ ⋃₀ W n,K,fun _ ↦ isOpen_sUnion fun _ hu ↦ hu.1,
    fun n ↦ hK.isOpen (mem_range_self n),?_,?_⟩⟩
  · intro x hx
    obtain ⟨U,V,ho,hv,hx',hs⟩ := g.rectangle isClosed_closure.isOpen_compl
      (disjoint_left.mp h hx)
    obtain ⟨T,ht,hc,htv⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds hx'.2)
    obtain ⟨_,⟨n,rfl⟩,hk,hkt⟩ := hK.exists_subset_of_mem_open
      (mem_interior_iff_mem_nhds.mpr ht) isOpen_interior
    have hs' := (closure_minimal (hkt.trans interior_subset) hc).trans htv
    refine ⟨n,mem_sUnion.mpr ⟨U,⟨ho,?_⟩,hx'.1⟩,hk⟩
    exact fun y hy hU hV ↦ hs ⟨hU,hs' hV⟩ (subset_closure hy)
  intro x hx n hn
  obtain ⟨U,hu,hx'⟩ := mem_sUnion.mp hn
  exact hu.2 x hx hx'

end GraphMap

end TopologyByExample.ColourGraph
