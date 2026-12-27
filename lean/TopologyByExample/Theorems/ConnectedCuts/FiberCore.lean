/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.PseudoOpen

/-!
# Closing the singleton fibers

On the closure of the points in singleton fibers the quotient behaves
like a closed map. Near any fiber, all points of this closure over a
small enough neighborhood lie inside a prescribed open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace SmallFibers

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [ZeroDimensionalSpace X] [T2Space Y] [FrechetUrysohnSpace Y] {q : X → Y}

/-- Images with at most one preimage. -/
def simple (q : X → Y) : Set Y := {y | (q ⁻¹' {y}).Subsingleton}

/-- The closure of the points belonging to singleton fibers. -/
def core (q : X → Y) : Set X := closure (q ⁻¹' simple q)

theorem core_neighborhood (hq : IsQuotientMap q) {y : Y} {U : Set X}
    (hf : IsCompact (q ⁻¹' {y})) (hu : IsOpen U) (h : q ⁻¹' {y} ⊆ U) :
    ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧ ∀ x ∈ core q, q x ∈ V → x ∈ U := by
  obtain ⟨C, hc, hs, ht⟩ := compact_clopen hf hu h
  obtain ⟨V, hv, ho, hy⟩ := mem_nhds_iff.mp (image_mem_nhds hq hc.isOpen hs)
  refine ⟨V, ho, hy, fun x hx hx' ↦ ht ?_⟩
  by_contra he
  obtain ⟨z, ⟨hz, hz'⟩, hm⟩ := mem_closure_iff.mp hx _
    ((ho.preimage hq.continuous).inter hc.isClosed.isOpen_compl) ⟨hx', he⟩
  obtain ⟨w, hw, hw'⟩ := hv hz
  exact hz' ((show w = z from hm hw' rfl) ▸ hw)

/-- Closed sets have closed image after restricting to the core. -/
theorem core_image_closed (hq : IsQuotientMap q) (hf : ∀ y, IsCompact (q ⁻¹' {y}))
    {D : Set X} (hd : IsClosed D) : IsClosed (q '' (core q ∩ D)) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_forall_mem_open.mpr
  intro y hy
  have h : q ⁻¹' {y} ⊆ (core q ∩ D)ᶜ :=
    fun x hx hx' ↦ hy ⟨x, hx', hx⟩
  obtain ⟨V, ho, hv, hs⟩ := core_neighborhood hq (hf y)
    (isClosed_closure.inter hd).isOpen_compl h
  refine ⟨V, ?_, ho, hv⟩
  rintro _ hm ⟨x, hx, rfl⟩
  exact hs x hx.1 hm hx

theorem core_onto (hq : IsQuotientMap q) (hf : ∀ y, IsCompact (q ⁻¹' {y}))
    (hd : Dense (simple q)) : q '' core q = univ := by
  have hc := core_image_closed hq hf isClosed_univ
  rw [inter_univ] at hc
  apply hc.dense_iff.mp
  apply hd.mono
  intro y hy
  obtain ⟨x, rfl⟩ := hq.surjective y
  exact ⟨x, subset_closure hy, rfl⟩

end SmallFibers

end TopologyByExample.ConnectedCuts
