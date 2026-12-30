/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenLineHomeomorphisms
public import TopologyByExample.Theorems.OrderedInteriors
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.PolishSpacesCore
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.TypeStar

/-!
# Nonconstant paths and homeomorphisms of generalized ordered spaces

The range of a nonconstant path contains a copy of the real line that is
open in the whole space. Homeomorphisms supported there witness four
restrictions on the action of the homeomorphism group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.GeneralizedOrderedSpace

variable {X : Type*} [TopologicalSpace X]

private theorem open_line_of_interval {S : Set X} [PreconnectedSpace S] [Nontrivial S]
    (hi : (interior S).Nonempty) {f : S → ℝ} (hf : IsEmbedding f) :
    ∃ j : ℝ → X, IsOpenEmbedding j := by
  obtain ⟨x, hx⟩ := hi
  let a : S := ⟨x, interior_subset hx⟩
  obtain ⟨b, hb⟩ := exists_ne a
  have hc := isPreconnected_range hf.continuous
  have seg : ∃ l r : ℝ, l ≠ r ∧ f a ∈ Icc l r ∧ Icc l r ⊆ range f := by
    rcases lt_or_gt_of_ne (hf.injective.ne hb) with h | h
    · exact ⟨_, _, h.ne, right_mem_Icc.mpr h.le,
        hc.Icc_subset (mem_range_self b) (mem_range_self a)⟩
    exact ⟨_, _, h.ne, left_mem_Icc.mpr h.le,
      hc.Icc_subset (mem_range_self a) (mem_range_self b)⟩
  obtain ⟨l, r, hne, ha, hs⟩ := seg
  obtain ⟨U, hu, he⟩ := hf.isInducing.isOpen_iff.mp
    (isOpen_interior.preimage (continuous_subtypeVal (p := (· ∈ S))))
  have hau : f a ∈ U := show a ∈ f ⁻¹' U by rw [he]; exact hx
  obtain ⟨y, hy, hyr⟩ := mem_closure_iff.mp (show f a ∈ closure (Ioo l r) by
    rw [closure_Ioo hne]; exact ha) U hu hau
  obtain ⟨δ, hδ, hδ'⟩ := Metric.isOpen_iff.mp (hu.inter isOpen_Ioo) y ⟨hy, hyr⟩
  let g := OpenPartialHomeomorph.univBall y δ
  have hg : IsOpenEmbedding g := g.isOpenEmbedding (OpenPartialHomeomorph.univBall_source _ _)
  let i := inclusion (interior_subset : interior S ⊆ S)
  have hi' := hf.comp (IsEmbedding.inclusion (interior_subset : interior S ⊆ S))
  have hr : range g ⊆ range (f ∘ i) := by
    rintro _ ⟨z, rfl⟩
    have hz : g z ∈ Metric.ball y δ := by
      rw [← OpenPartialHomeomorph.univBall_target y hδ]
      exact g.map_source (by simp [g])
    obtain ⟨hzU, hzr⟩ := hδ' hz
    obtain ⟨q, hq⟩ := hs (Ioo_subset_Icc_self hzr)
    have hqi : q ∈ f ⁻¹' U := show f q ∈ U by rwa [hq]
    rw [he] at hqi
    exact ⟨⟨q.val, hqi⟩, hq⟩
  have hinc := IsOpenEmbedding.inclusion hr (hg.isOpen_range.preimage continuous_subtypeVal)
  exact ⟨_, isOpen_interior.isOpenEmbedding_subtypeVal.comp
    (hi'.toHomeomorph.symm.isOpenEmbedding.comp
      (hinc.comp hg.isEmbedding.toHomeomorph.isOpenEmbedding))⟩

variable [GeneralizedOrderedSpace X]

/-- A path between distinct points forces an open copy of the real line. -/
theorem open_line (h : ¬ TotallyPathDisconnectedSpace X) : ∃ j : ℝ → X, IsOpenEmbedding j := by
  rw [totallyPathDisconnectedSpace_iff] at h
  push Not at h
  obtain ⟨x, y, ⟨p⟩, hne⟩ := h
  have hn : (range p).Nontrivial := ⟨x, ⟨0, p.source⟩, y, ⟨1, p.target⟩, hne⟩
  have := hn.coe_sort
  have := Subtype.preconnectedSpace (isPreconnected_range p.continuous)
  have : GeneralizedOrderedSpace (range p) := generalizedOrdered_of_embedding IsEmbedding.subtypeVal
  have : SeparableSpace (range p) := by
    apply isSeparable_univ_iff.mp
    rw [← (rangeFactorization_surjective (f := ⇑p)).range_eq]
    exact isSeparable_range p.continuous.rangeFactorization
  have : EmbeddableInRealLine (range p) :=
    PolishSpaces.connected_linearlyOrderable_separable_embeddableInRealLine orderable_of_connected
  obtain ⟨_, hf⟩ := EmbeddableInRealLine.out (X := range p)
  exact open_line_of_interval (nonempty_interior (isPreconnected_range p.continuous) hn) hf

/-- The motion of a point on an open line yields uncountably many homeomorphisms. -/
theorem not_countableHomeomorphismGroup (h : ¬ TotallyPathDisconnectedSpace X) :
    ¬ CountableHomeomorphismGroup X := by
  have : T2Space X := t2_of_go
  obtain ⟨_, hj⟩ := open_line h
  exact OpenLine.not_countable hj

/-- Motions in overlapping intervals need not commute. -/
theorem not_abelianHomeomorphismGroup (h : ¬ TotallyPathDisconnectedSpace X) :
    ¬ AbelianHomeomorphismGroup X := by
  have : T2Space X := t2_of_go
  obtain ⟨_, hj⟩ := open_line h
  exact OpenLine.not_abelian hj

/-- A monotone motion on an open line has infinite order. -/
theorem not_torsionHomeomorphismGroup (h : ¬ TotallyPathDisconnectedSpace X) :
    ¬ TorsionHomeomorphismGroup X := by
  have : T2Space X := t2_of_go
  obtain ⟨_, hj⟩ := open_line h
  exact OpenLine.not_torsion hj

/-- A homeomorphism can move part of the line while fixing any one prescribed point. -/
theorem nontrivialStabilizers (h : ¬ TotallyPathDisconnectedSpace X) (x : X) :
    ∃ F : X ≃ₜ X, F x = x ∧ F ≠ Homeomorph.refl X := by
  have : T2Space X := t2_of_go
  obtain ⟨_, hj⟩ := open_line h
  exact OpenLine.stabilizers hj x

end TopologyByExample.GeneralizedOrderedSpace
