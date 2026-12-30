/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Near
public import Mathlib.Topology.Perfect
import Mathlib.Tactic.TypeStar

/-!
# Restriction to a perfect closed coordinate space

Restricting to the preimage of a closed subspace preserves
the common closure condition. In an uncountable range take
a nonempty perfect subset in its own topology, then close
that subset in the target.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Coordinates

open UltrafilterRows

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {e : X → Y}

theorem restriction (h : CommonClosure e) (he : Continuous e) {K : Set Y} (hk : IsClosed K) :
    CommonClosure (K.restrictPreimage e) := by
  intro A hc hn
  let B (n : ℕ) := Subtype.val '' A n
  have hu : ¬ (⋂ n, closure (e '' B n)).Countable := by
    intro ht
    refine hn ((ht.preimage (Subtype.val_injective (p := (· ∈ K)))).mono ?_)
    intro y hy
    refine mem_iInter.mpr fun n ↦ ?_
    have hh := image_closure_subset_closure_image continuous_subtypeVal
      (mem_image_of_mem _ (mem_iInter.mp hy n))
    rw [← image_comp] at hh
    unfold B
    rw [← image_comp]
    exact hh
  obtain ⟨x, hx⟩ := h B (fun n ↦ (hc n).image _) hu
  have ht : x ∈ e ⁻¹' K := closure_minimal (Subtype.coe_image_subset _ _) (hk.preimage he) (hx 0)
  exact ⟨⟨x, ht⟩, fun n ↦ closure_subtype.mpr (hx n)⟩

omit [TopologicalSpace X] in
theorem kernel [Uncountable X] [SecondCountableTopology Y] (hi : Injective e) :
    ∃ K : Set Y, IsClosed K ∧ Nonempty K ∧ PerfectSpace K ∧ DenseRange (K.restrictPreimage e) := by
  have hn : ¬ (univ : Set (range e)).Countable := by
    intro hu
    have hc : (range e).Countable := by
      refine (hu.image (Subtype.val : range e → Y)).mono ?_
      intro y hy
      exact ⟨⟨y, hy⟩, trivial, rfl⟩
    apply not_countable_univ (α := X)
    refine (hc.preimage hi).mono ?_
    exact fun x _ ↦ (show e x ∈ range e from mem_range_self x)
  obtain ⟨P, hp, ⟨p, hp'⟩, _⟩ := exists_perfect_nonempty_of_isClosed_of_not_countable
    isClosed_univ hn
  let L := (Subtype.val : range e → Y) '' P
  have hl : Preperfect L := by
    apply preperfect_iff_nhds.mpr
    rintro _ ⟨x, hx, rfl⟩ U hu
    obtain ⟨y, ⟨hy, hm⟩, hn⟩ := preperfect_iff_nhds.mp hp.preperfect _ hx _
      (continuous_subtypeVal.continuousAt hu)
    exact ⟨y.val, ⟨hy, mem_image_of_mem _ hm⟩, Subtype.val_injective.ne hn⟩
  refine ⟨closure L, isClosed_closure, ⟨⟨_, subset_closure (mem_image_of_mem _ hp')⟩⟩, ?_, ?_⟩
  · constructor
    apply preperfect_iff_nhds.mpr
    intro x _ U hu
    obtain ⟨V, hv, hs⟩ := (mem_nhds_subtype _ x _).mp hu
    obtain ⟨y, ⟨hy, hm⟩, hn⟩ := preperfect_iff_nhds.mp hl.perfect_closure.preperfect _
      x.property _ hv
    exact ⟨⟨y, hm⟩, ⟨hs hy, trivial⟩, fun h ↦ hn (congrArg Subtype.val h)⟩
  intro x
  apply closure_subtype.mpr
  refine closure_mono ?_ x.property
  rintro _ ⟨y, hy, rfl⟩
  rw [Set.range_restrictPreimage]
  exact ⟨⟨y.val, subset_closure (mem_image_of_mem _ hy)⟩, y.property, rfl⟩

end Coordinates

end TopologyByExample.BoundaryGerms
