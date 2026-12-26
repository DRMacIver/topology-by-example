/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.LocalAtTarget
public import Mathlib.Topology.Connected.Clopen
public import TopologyByExample.Theorems.BoundedOrbits
import TopologyByExample.Theorems.SparseTwin007

/-!
# Connected inverse images and nested traps

A single connected fibre suffices for an open and closed map over a connected space
to have connected domain. We apply the relative version at each stage of a decreasing
sequence of inverse images. This is useful for polynomial dynamics when one knows that
the orbit of a critical value remains in the initial compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- For an open and closed map onto a connected space, a disconnection of the domain
would disconnect every fibre. Even an empty fibre suffices if the target is preconnected. -/
theorem preconnectedSpace_of_preconnected_fibre [PreconnectedSpace Y] {f : X → Y}
    (ho : IsOpenMap f) (hc : IsClosedMap f) {y : Y} (hy : IsPreconnected (f ⁻¹' {y})) :
    PreconnectedSpace X := by
  rw [preconnectedSpace_iff_clopen]
  intro s hs
  by_cases he : s = ∅
  · exact Or.inl he
  by_cases hu : s = univ
  · exact Or.inr hu
  have hit (t : Set X) (ht : IsClopen t) (hn : t.Nonempty) : y ∈ f '' t := by
    have him : IsClopen (f '' t) := ⟨hc _ ht.isClosed, ho _ ht.isOpen⟩
    exact (him.eq_univ (hn.image f)).symm ▸ mem_univ y
  obtain ⟨a, ha, hfa⟩ := hit s hs (ne_empty_iff_nonempty.mp he)
  obtain ⟨b, hb, hfb⟩ := hit sᶜ hs.compl
    (ssubset_univ_iff_nonempty_compl.mp
      ⟨subset_univ _, fun h ↦ hu (Subset.antisymm (subset_univ _) h)⟩)
  obtain ⟨x, _, hx, hx'⟩ := hy s sᶜ hs.isOpen hs.compl.isOpen
    (by rw [union_compl_self]; exact subset_univ _) ⟨a, hfa, ha⟩ ⟨b, hfb, hb⟩
  exact (hx' hx).elim

/-- Preconnectedness lifts under an open and closed map if just one fibre over the set
is preconnected. -/
theorem isPreconnected_preimage_of_preconnected_fibre {f : X → Y} {s : Set Y} {y : Y}
    (ho : IsOpenMap f) (hc : IsClosedMap f) (hs : IsPreconnected s) (hy : y ∈ s)
    (h : IsPreconnected (f ⁻¹' {y})) : IsPreconnected (f ⁻¹' s) := by
  have := isPreconnected_iff_preconnectedSpace.mp hs
  rw [isPreconnected_iff_preconnectedSpace]
  refine preconnectedSpace_of_preconnected_fibre (ho.restrictPreimage s)
    (hc.restrictPreimage s) (y := ⟨y, hy⟩) ?_
  rw [← IsInducing.subtypeVal.isPreconnected_image]
  convert! h using 1
  ext a
  constructor
  · rintro ⟨b, hb, rfl⟩
    exact congrArg Subtype.val (show s.restrictPreimage f b = ⟨y, hy⟩ from hb)
  · intro ha
    change f a = y at ha
    exact ⟨⟨a, show f a ∈ s from ha.symm ▸ hy⟩, Subtype.ext ha, rfl⟩

variable {f : X → X} {s : Set X}

omit [TopologicalSpace X] in
/-- If leaving a set is permanent, the tests that the successive iterates belong to
the set give decreasing subsets of the phase space. -/
theorem antitone_iterate_preimage (h : f ⁻¹' s ⊆ s) :
    Antitone fun n : ℕ ↦ f^[n] ⁻¹' s := by
  refine antitone_nat_of_succ_le fun n x hx ↦ ?_
  rw [mem_preimage, iterate_succ_apply'] at hx
  exact h hx

/-- The first `n` values of the orbit of a point with preconnected fibre suffice
to ensure preconnectedness of the `n`th inverse image. -/
theorem isPreconnected_iterate_preimage {y : X} {n : ℕ}
    (ho : IsOpenMap f) (hc : IsClosedMap f) (hs : IsPreconnected s)
    (h : IsPreconnected (f ⁻¹' {y})) (hy : ∀ k < n, f^[k] y ∈ s) :
    IsPreconnected (f^[n] ⁻¹' s) := by
  induction n with
  | zero => exact hs
  | succ n ih =>
    exact isPreconnected_preimage_of_preconnected_fibre (f := f) (s := f^[n] ⁻¹' s)
      ho hc (ih fun k hk ↦ hy k (Nat.lt_succ_of_lt hk)) (hy n (Nat.lt_succ_self n)) h

/-- A compact trap with connected inverse images. The orbit of one value with a
preconnected fibre must stay inside the trap. -/
theorem isConnected_iInter_iterate_preimage [T2Space X] [NormalSpace X] {y : X}
    (hf : Continuous f) (ho : IsOpenMap f) (hc : IsClosedMap f)
    (hs : IsCompact s) (hsc : IsPreconnected s) (hback : f ⁻¹' s ⊆ s)
    (hy : ∀ n : ℕ, f^[n] y ∈ s) (h : IsPreconnected (f ⁻¹' {y})) :
    IsConnected (⋂ n : ℕ, f^[n] ⁻¹' s) := by
  have hmono := antitone_iterate_preimage hback
  have hcl (n : ℕ) : IsClosed (f^[n] ⁻¹' s) := hs.isClosed.preimage (hf.iterate n)
  refine ⟨⟨y, mem_iInter.mpr hy⟩,
    CompactLimits.isPreconnected_iInter _ hmono
      (fun n ↦ hs.of_isClosed_subset (hcl n) (hmono (Nat.zero_le n))) hcl ?_⟩
  exact fun n ↦ isPreconnected_iterate_preimage ho hc hsc h fun k _ ↦ hy k

/-- A connectedness criterion for the locus of points with bounded orbit. -/
theorem isConnected_boundedOrbitSet [Bornology X] [T2Space X] [NormalSpace X] {y : X}
    (hf : Continuous f) (ho : IsOpenMap f) (hc : IsClosedMap f)
    (hs : IsCompact s) (hb : Bornology.IsBounded s) (hsc : IsPreconnected s)
    (hback : f ⁻¹' s ⊆ s) (hbound : boundedOrbitSet f ⊆ s)
    (hy : y ∈ boundedOrbitSet f) (h : IsPreconnected (f ⁻¹' {y})) :
    IsConnected (boundedOrbitSet f) := by
  have he : boundedOrbitSet f = ⋂ n : ℕ, f^[n] ⁻¹' s := by
    ext x
    rw [mem_boundedOrbitSet_iff_forall hb hbound, mem_iInter]
    rfl
  rw [he]
  exact isConnected_iInter_iterate_preimage hf ho hc hs hsc hback
    ((mem_boundedOrbitSet_iff_forall hb hbound).mp hy) h

end TopologyByExample
