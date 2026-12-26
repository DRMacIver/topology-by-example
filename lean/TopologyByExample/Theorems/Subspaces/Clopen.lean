/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Clopen subspaces

A nonempty clopen subspace is a retract. This lets us lift separating
functions and zero sets simultaneously, preserving disjointness. The
openness of the inclusion also lets us pull back a dense union.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.Subspaces

open ZeroSets

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

/-- Collapse all the other summands to a single point of the given one. -/
theorem retraction [Nonempty Y] (ho : IsOpenEmbedding f) (hc : IsClosedEmbedding f) :
    ∃ r : X → Y, Continuous r ∧ LeftInverse r f := by
  classical
  let y₀ := Classical.arbitrary Y
  let r (x : X) := if x ∈ range f then invFun f x else y₀
  have h : LeftInverse r f := fun y ↦ by
    simp only [r, ite_eq_left (mem_range_self y), leftInverse_invFun ho.injective y]
  refine ⟨r, continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_, h⟩
  by_cases he : x ∈ range f
  · obtain ⟨y, rfl⟩ := he
    refine ⟨_, ?_, ho.isOpenMap U hu, mem_image_of_mem f (by rwa [mem_preimage, h y] at hx)⟩
    rintro _ ⟨z, hz, rfl⟩
    rwa [mem_preimage, h z]
  · refine ⟨_, ?_, hc.isClosed_range.isOpen_compl, he⟩
    intro z hz
    rw [mem_preimage, show r z = y₀ from ite_eq_right hz]
    rwa [mem_preimage, show r x = y₀ from ite_eq_right he] at hx

/-- Weak Lindelöfness passes to a clopen summand by retraction. -/
theorem weaklyLindelof [WeaklyLindelofSpace X] (ho : IsOpenEmbedding f)
    (hc : IsClosedEmbedding f) : WeaklyLindelofSpace Y := by
  cases isEmpty_or_nonempty Y
  · exact ⟨fun _ _ _ ↦ ⟨∅, empty_subset _, countable_empty, fun y ↦ isEmptyElim y⟩⟩
  obtain ⟨r, hr, hl⟩ := retraction ho hc
  exact WeaklyLindelofSpace.image hr hl.surjective

/-- A continuous function on a nonempty clopen summand extends with the same range. -/
theorem pseudocompact [PseudocompactSpace X] (ho : IsOpenEmbedding f)
    (hc : IsClosedEmbedding f) : PseudocompactSpace Y := by
  constructor
  intro g
  cases isEmpty_or_nonempty Y
  · exact ⟨⟨0, by rintro _ ⟨y, rfl⟩; exact isEmptyElim y⟩,
      ⟨0, by rintro _ ⟨y, rfl⟩; exact isEmptyElim y⟩⟩
  obtain ⟨r, hr, hl⟩ := retraction ho hc
  have h : BddAbove (range (g ∘ r)) ∧ BddBelow (range (g ∘ r)) :=
    PseudocompactSpace.bddAbove_and_bddBelow_range
    (⟨g ∘ r, g.continuous.comp hr⟩ : C(X, ℝ))
  rw [show range (g ∘ r) = range g from hl.surjective.range_comp g] at h
  exact h

/-- Retractions preserve separation of different connected components by clopens. -/
theorem quasicomponents [ConnectedQuasicomponents X] (ho : IsOpenEmbedding f)
    (hc : IsClosedEmbedding f) : ConnectedQuasicomponents Y := by
  constructor
  intro y z hz
  have : Nonempty Y := ⟨y⟩
  obtain ⟨r, hr, hl⟩ := retraction ho hc
  have hn : f z ∉ connectedComponent (f y) := fun h ↦ hz (by
    simpa only [hl y, hl z] using hr.image_connectedComponent_subset (f y) (mem_image_of_mem r h))
  obtain ⟨s, hs, hy, hnz⟩ := ConnectedQuasicomponents.out hn
  exact ⟨_, hs.preimage ho.continuous, hy, hnz⟩

/-- Pull disjoint zero sets back by the retraction and restrict their clopen separator. -/
theorem stronglyZeroDimensional [StronglyZeroDimensionalSpace X] (ho : IsOpenEmbedding f)
    (hc : IsClosedEmbedding f) : StronglyZeroDimensionalSpace Y := by
  constructor
  intro A B ha hb hd
  cases isEmpty_or_nonempty Y
  · exact ⟨∅, isClopen_empty, fun y ↦ isEmptyElim y, fun y ↦ isEmptyElim y⟩
  obtain ⟨r, hr, hl⟩ := retraction ho hc
  obtain ⟨U, hu, h₁, h₂⟩ := StronglyZeroDimensionalSpace.out _ _
    (IsZeroSet.preimage hr ha) (IsZeroSet.preimage hr hb) (hd.preimage r)
  refine ⟨_, hu.preimage ho.continuous, ?_, ?_⟩
  · exact fun y hy ↦ h₁ (show r (f y) ∈ A by rwa [hl y])
  · exact fun y hy ↦ h₂ (show r (f y) ∈ B by rwa [hl y])

/-- The trace of a cozero complement has dense union with the original cozero set. -/
theorem cozeroComplemented [CozeroComplementedSpace X] (ho : IsOpenEmbedding f)
    (hc : IsClosedEmbedding f) : CozeroComplementedSpace Y := by
  constructor
  intro U hu
  cases isEmpty_or_nonempty Y
  · exact ⟨U, hu, disjoint_left.mpr fun {y} ↦ isEmptyElim y, fun y ↦ isEmptyElim y⟩
  obtain ⟨r, hr, hl⟩ := retraction ho hc
  obtain ⟨V, hv, hd, h⟩ := CozeroComplementedSpace.out _ (hu.preimage hr)
  refine ⟨_, hv.preimage ho.continuous, ?_, ?_⟩
  · simpa only [hl.preimage_preimage] using hd.preimage f
  · simpa only [preimage_union, hl.preimage_preimage] using h.preimage ho.isOpenMap

/-- The closure of a cozero set in a clopen summand is open in the summand. -/
theorem basicallyDisconnected [BasicallyDisconnectedSpace X] (ho : IsOpenEmbedding f)
    (hc : IsClosedEmbedding f) : BasicallyDisconnectedSpace Y := by
  constructor
  intro U hu
  cases isEmpty_or_nonempty Y
  · exact isOpen_iff_forall_mem_open.mpr fun y ↦ isEmptyElim y
  obtain ⟨r, hr, hl⟩ := retraction ho hc
  have h := BasicallyDisconnectedSpace.out _ (hu.preimage hr)
  simpa only [ho.isOpenMap.preimage_closure_eq_closure_preimage ho.continuous,
    hl.preimage_preimage] using h.preimage ho.continuous

/-- Disjoint cozero sets in a clopen summand admit disjoint zero supersets. -/
theorem zeroSetFSpace [ZeroSetFSpace X] (ho : IsOpenEmbedding f)
    (hc : IsClosedEmbedding f) : ZeroSetFSpace Y := by
  constructor
  intro U V hu hv hd
  cases isEmpty_or_nonempty Y
  · exact ⟨Uᶜ, Vᶜ, hu, hv, fun y ↦ isEmptyElim y, fun y ↦ isEmptyElim y,
      disjoint_left.mpr fun {y} ↦ isEmptyElim y⟩
  obtain ⟨r, hr, hl⟩ := retraction ho hc
  obtain ⟨A, B, ha, hb, h₁, h₂, h⟩ := ZeroSetFSpace.out _ _ (hu.preimage hr) (hv.preimage hr)
    (hd.preimage r)
  refine ⟨_, _, IsZeroSet.preimage ho.continuous ha, IsZeroSet.preimage ho.continuous hb, ?_, ?_,
    h.preimage f⟩
  · exact fun y hy ↦ h₁ (show r (f y) ∈ U by rwa [hl y])
  · exact fun y hy ↦ h₂ (show r (f y) ∈ V by rwa [hl y])

/-- The closures of disjoint cozero sets stay disjoint on a clopen summand. -/
theorem fSpace [FSpace X] (ho : IsOpenEmbedding f) (hc : IsClosedEmbedding f) : FSpace Y := by
  constructor
  intro g k hd
  cases isEmpty_or_nonempty Y
  · exact disjoint_left.mpr fun {y} ↦ isEmptyElim y
  obtain ⟨r, hr, hl⟩ := retraction ho hc
  have h : Disjoint (closure (r ⁻¹' {y | g y ≠ 0})) (closure (r ⁻¹' {y | k y ≠ 0})) :=
    FSpace.out ⟨g ∘ r, g.continuous.comp hr⟩ ⟨k ∘ r, k.continuous.comp hr⟩ (hd.preimage r)
  simpa only [ho.isOpenMap.preimage_closure_eq_closure_preimage ho.continuous,
    hl.preimage_preimage] using h.preimage f

end TopologyByExample.Subspaces
