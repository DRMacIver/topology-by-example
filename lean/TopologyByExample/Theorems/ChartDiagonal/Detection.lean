/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Constructions.SumProd

/-!
# Detecting closed sets by metric projections

Suppose that each closed set is the inverse image of a closed set
under every sufficiently late projection to a metric space. The
projections need not induce the same topology. Two sets can be
considered with a common projection, which gives complete normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

variable {X ι M : Type*} [TopologicalSpace X] [TopologicalSpace M]

/-- Detection of closure by sufficiently late projections. -/
def Detects [Preorder ι] (f : ι → X → M) : Prop :=
  ∀ A : Set X, ∃ i, ∀ j ≥ i, ∀ x, f j x ∈ closure (f j '' A) → x ∈ closure A

/-- Closure detection suffices for perfect normality. -/
theorem Detects.perfect [LinearOrder ι] [TopologicalSpace.MetrizableSpace M]
    {f : ι → X → M} (h : Detects f) (hf : ∀ i, Continuous (f i)) :
    PerfectlyNormalSpace X := by
  have hc : CompletelyNormalSpace X := by
    constructor
    intro A B ha hb
    obtain ⟨i, hi⟩ := h A
    obtain ⟨j, hj⟩ := h B
    let g := f (max i j)
    have hs : Disjoint (closure (g '' A)) (g '' B) := by
      apply Set.disjoint_left.mpr
      rintro _ hx ⟨p, hp, rfl⟩
      exact Set.disjoint_left.mp ha (hi _ (le_max_left i j) p hx) hp
    have ht : Disjoint (g '' A) (closure (g '' B)) := by
      apply Set.disjoint_left.mpr
      rintro _ ⟨p, hp, rfl⟩ hx
      exact Set.disjoint_left.mp hb hp (hj _ (le_max_right i j) p hx)
    exact ((hf _).tendsto_nhdsSet (mapsTo_image g A)).disjoint (completely_normal hs ht)
      ((hf _).tendsto_nhdsSet (mapsTo_image g B))
  refine { closed_gdelta := fun A ha ↦ ?_ }
  obtain ⟨i, hi⟩ := h A
  have he : A = f i ⁻¹' closure (f i '' A) := by
    refine Subset.antisymm (fun _ hp ↦ subset_closure (mem_image_of_mem _ hp)) ?_
    exact fun p hp ↦ ha.closure_eq ▸ hi i le_rfl p hp
  rw [he]
  exact isClosed_closure.isGδ.preimage (hf i)

/-- A countable family of open sets is constant on every fibre of
some projection. -/
theorem Detects.constant [Preorder ι] (hb : ∀ S : Set ι, S.Countable → BddAbove S)
    {f : ι → X → M} (h : Detects f) {U : Set (Set X)} (hc : U.Countable)
    (ho : ∀ V ∈ U, IsOpen V) :
    ∃ i, ∀ V ∈ U, ∀ p q, f i p = f i q → p ∈ V → q ∈ V := by
  choose j hj using h
  obtain ⟨i, hi⟩ := hb _ (hc.image fun V ↦ j Vᶜ)
  refine ⟨i, fun V hv p q he hp ↦ ?_⟩
  by_contra hq
  have hq' : q ∈ Vᶜ := hq
  have hm : p ∈ closure Vᶜ := hj Vᶜ i (hi (mem_image_of_mem _ hv)) p
    (subset_closure ⟨q, hq', he.symm⟩)
  exact (ho V hv).isClosed_compl.closure_eq.subset hm hp

end TopologyByExample.ChartDiagonal
