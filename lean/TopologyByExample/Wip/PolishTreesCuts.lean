/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Topology.Subpath
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.Piecewise
import TopologyByExample.Theorems.PathToArc
import Mathlib.Tactic.TypeStar

/-!
# Local cuts in spaces with the fixed point property

A point that separates two paths locally but can be bypassed globally
allows a fixed-point-free self-map. Two paths from the cut to one endpoint
agree at their ends and make different initial choices of side.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology unitInterval

namespace TopologyByExample.FixedPointProperty

variable {X : Type*} [TopologicalSpace X] [T4Space X]
  {U : Set X} {z a b : X}

private theorem path_from_cut (h : JoinedIn U z a) (ha : a ≠ z) :
    ∃ p : Path z a, ∀ x ∈ range p, x ≠ z → JoinedIn (U \ {z}) a x := by
  obtain ⟨p, hp, hr⟩ := PathLoopErasure.path_contains_injective h.somePath ha.symm
  refine ⟨p, ?_⟩
  rintro _ ⟨t, rfl⟩ hne
  have ht : 0 < t := lt_of_le_of_ne bot_le fun e ↦ hne (by rw [← e, p.source])
  have hj : JoinedIn (U \ {z}) (p t) (p 1) := by
    refine ⟨p.subpath t 1, fun s ↦ ?_⟩
    have hm : (p.subpath t 1) s ∈ range (p.subpath t 1) := ⟨s, rfl⟩
    rw [p.range_subpath_of_le t 1 le_top] at hm
    obtain ⟨u, hu, he⟩ := hm
    rw [← he]
    obtain ⟨v, hv⟩ := hr ⟨u, rfl⟩
    refine ⟨hv ▸ h.somePath_mem v, ?_⟩
    exact fun e ↦ (ht.trans_le hu.1).ne' (hp (e.trans p.source.symm))
  rw [p.target] at hj
  exact hj.symm

variable [LocallyPathConnectedSpace X]

private theorem frontier_component (hU : IsOpen U) :
    frontier (pathComponentIn (U \ {z}) a) ⊆ Uᶜ ∪ {z} := by
  intro x hx
  by_contra hn
  have hv : IsOpen (U \ {z}) := hU.sdiff isClosed_singleton
  have hxv : x ∈ U \ {z} := ⟨by_contra fun h ↦ hn (Or.inl h), fun h ↦ hn (Or.inr h)⟩
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx.1 _ (hv.pathComponentIn x)
    (mem_pathComponentIn_self hxv)
  have hax : JoinedIn (U \ {z}) a x := hy'.trans hy.symm
  exact hx.2 (mem_interior_iff_mem_nhds.mpr ((hv.pathComponentIn a).mem_nhds hax))

/-- If a point can be avoided when joining two points globally, it can be
avoided in any open set in which they can be joined. -/
public theorem joinedIn_sdiff_singleton [FixedPointProperty X] (hU : IsOpen U)
    (h : JoinedIn U a b) (hj : JoinedIn {z}ᶜ a b) : JoinedIn (U \ {z}) a b := by
  classical
  by_contra hn
  have hzr : z ∈ range h.somePath := by
    by_contra he
    exact hn ⟨h.somePath, fun t ↦ ⟨h.somePath_mem t, fun e ↦ he ⟨t, e⟩⟩⟩
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, unitInterval.zero_mem⟩)
  have hpc := isPathConnected_range h.somePath.continuous
  have hr : range h.somePath ⊆ U := range_subset_iff.mpr h.somePath_mem
  obtain ⟨p, hp⟩ := path_from_cut
    ((hpc.joinedIn _ hzr _ h.somePath.source_mem_range).mono hr) hj.source_mem
  obtain ⟨q, hq⟩ := path_from_cut
    ((hpc.joinedIn _ hzr _ h.somePath.target_mem_range).mono hr) hj.target_mem
  let j := hj.symm.somePath
  have hz : z ∉ Uᶜ ∪ range j := by
    rintro (h' | ⟨t, ht⟩)
    · exact h' (hr hzr)
    · exact hj.symm.somePath_mem t ht
  obtain ⟨f, h₀, h₁, hf⟩ := exists_continuous_zero_one_of_isClosed
    (hU.isClosed_compl.union (isCompact_range j.continuous).isClosed)
    isClosed_singleton (disjoint_singleton_right.mpr hz)
  let u : X → I := fun x ↦ ⟨f x, hf x⟩
  have hu : Continuous u := f.continuous.subtype_mk _
  have hu₀ (x) (hx : x ∈ Uᶜ ∪ range j) : u x = 0 := Subtype.ext (h₀ hx)
  have hu₁ : u z = 1 := Subtype.ext (h₁ (mem_singleton z))
  let A := pathComponentIn (U \ {z}) a
  let r := q.trans j
  have he (x : X) (hx : x ∈ frontier A) : r (u x) = p (u x) := by
    rcases frontier_component hU hx with h' | h'
    · rw [hu₀ _ (Or.inl h'), r.source, p.source]
    · rw [show x = z from h', hu₁, r.target, p.target]
  have hc : Continuous (A.piecewise (r ∘ u) (p ∘ u)) :=
    continuous_piecewise he (r.continuous.comp hu).continuousOn
      (p.continuous.comp hu).continuousOn
  obtain ⟨x, hx⟩ := FixedPointProperty.out _ hc
  have hne : x ≠ z := by
    rintro rfl
    have hzA : x ∉ A := fun h' ↦ (pathComponentIn_subset h').2 rfl
    rw [piecewise_eq_of_notMem _ _ _ hzA, Function.comp_apply, hu₁, p.target] at hx
    exact hj.source_mem hx
  by_cases hxA : x ∈ A
  · rw [piecewise_eq_of_mem _ _ _ hxA, Function.comp_apply] at hx
    have hx' : x ∈ range (q.trans j) := ⟨u x, hx⟩
    rw [Path.trans_range] at hx'
    rcases hx' with h' | h'
    · exact hn ((show JoinedIn (U \ {z}) a x from hxA).trans (hq x h' hne).symm)
    · rw [hu₀ x (Or.inr h'), r.source] at hx
      exact hne hx.symm
  · rw [piecewise_eq_of_notMem _ _ _ hxA, Function.comp_apply] at hx
    exact hxA (hp _ ⟨u x, hx⟩ hne)

end TopologyByExample.FixedPointProperty
