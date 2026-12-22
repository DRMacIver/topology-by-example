/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachment
public import TopologyByExample.Theorems.ArtinianProductClosed
import Mathlib.Tactic.TypeStar

/-!
# Closed points of spaces with finite chains attached

A chain extending past the attachment position ends in a closed point
that cannot be separated from the original space. Distinct such ends
have disjoint neighbourhoods. If instead the entire chain lies below its
mark, closed points and both separation properties are preserved.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ChainAttachment

variable {X ι : Type*} {a : ι → X} {n : ℕ} {m : Fin (n + 1)} [TopologicalSpace X]

/-- For an original point, being closed does not change. -/
@[simp] theorem old_isClosed {x : X} :
    IsClosed ({old x} : Set (ChainAttachment a m)) ↔ IsClosed ({x} : Set X) := by
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · have he : old ⁻¹' ({old x} : Set (ChainAttachment a m)) = {x} := by ext; simp
    rw [← he]
    exact h.preimage old_closed.continuous
  simpa using (old_closed (a := a) (m := m)).isClosedMap _ h

/-- An attachment introduces a closed point precisely at its end, and
only if this end does not specialise to the mark. -/
theorem arm_isClosed {i : ι} {j : Fin (n + 1)} :
    IsClosed ({arm i j} : Set (ChainAttachment a m)) ↔ j = ⊤ ∧ m < ⊤ := by
  constructor
  · intro h
    have he : (arm i ⊤ : ChainAttachment a m) = arm i j :=
      (arm_spec.mpr ⟨rfl, le_top⟩).mem_closed h (mem_singleton _)
    refine ⟨(arm.inj he).2.symm, lt_of_not_ge fun hm ↦ ?_⟩
    have : (old (a i) : ChainAttachment a m) = arm i j :=
      (below i (le_top.trans hm)).mem_closed h (mem_singleton _)
    contradiction
  rintro ⟨rfl, hm⟩
  apply isClosed_of_closure_subset
  rintro (x | ⟨k, l⟩) hs
  · exact (hm.not_ge (across.mp (specializes_iff_mem_closure.mpr hs)).1).elim
  obtain ⟨rfl, hl⟩ := arm_spec.mp (specializes_iff_mem_closure.mpr hs)
  exact congrArg _ (le_top.antisymm hl)

/-- A chain extending past its mark creates a closed point. -/
theorem new_closed [Nonempty ι] (hm : m < ⊤) : HasClosedPoint (ChainAttachment a m) :=
  ⟨arm (Classical.arbitrary ι) ⊤, arm_isClosed.mpr ⟨rfl, hm⟩⟩

/-- The end and the original closed subspace cannot be separated. -/
theorem not_pseudonormal [Nonempty ι] (hm : m < ⊤) :
    ¬PseudonormalSpace (ChainAttachment a m) := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty ι›
  obtain ⟨U, V, ho, hv, hu, hs, hd⟩ := h.out (countable_singleton (arm i ⊤))
    (arm_isClosed.mpr ⟨rfl, hm⟩) old_closed.isClosed_range (by simp)
  exact disjoint_left.mp hd (ho.2.1 i m ⊤ le_top (hu (mem_singleton _)))
    (hv.2.2 i (hs (mem_range_self (a i))))

/-- In the absence of original closed points, the open arms give disjoint
neighbourhoods for all closed points. -/
theorem collectionwise (hn : ¬ HasClosedPoint X) :
    CollectionwiseHausdorffSpace (ChainAttachment a m) := by
  refine ⟨fun D hd hs ↦ ?_⟩
  have aux (p : D) : ∃ i : ι, p.val = arm i ⊤ := by
    have hc := isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr p.property) hs hd
    rcases p with ⟨(x | ⟨i, j⟩), hp⟩
    · exact (hn ⟨x, old_isClosed.mp hc⟩).elim
    exact ⟨i, congrArg _ (arm_isClosed.mp hc).1⟩
  choose i hi using aux
  refine ⟨fun p ↦ range (arm (i p)), fun _ ↦ open_arm _, fun p ↦ ⟨⊤, (hi p).symm⟩, ?_⟩
  intro p q h
  apply disjoint_left.mpr
  rintro _ ⟨j, rfl⟩ ⟨k, he⟩
  exact h (Subtype.ext ((hi p).trans ((congrArg (fun t ↦ arm t ⊤)
    (arm.inj he).1.symm).trans (hi q).symm)))

/-- When the attachment ends at the mark, every new point specialises to
its projection. -/
theorem spec_project (hm : m = ⊤) (z : ChainAttachment a m) : z ⤳ old (project z) := by
  cases z with
  | old => exact specializes_rfl
  | arm i j => exact below i (hm.symm ▸ le_top)

/-- Full chains below marks preserve closed points. -/
theorem closedPoint_iff (hm : m = ⊤) : HasClosedPoint (ChainAttachment a m) ↔ HasClosedPoint X := by
  constructor
  · intro _
    obtain ⟨(x | ⟨i, j⟩), hc⟩ := HasClosedPoint.exists_isClosed (X := ChainAttachment a m)
    · exact ⟨x, old_isClosed.mp hc⟩
    exact ((arm_isClosed.mp hc).2.ne hm).elim
  intro _
  obtain ⟨x, hc⟩ := HasClosedPoint.exists_isClosed (X := X)
  exact ⟨old x, old_isClosed.mpr hc⟩

/-- Full chains below marks preserve pseudonormality. -/
theorem pseudonormal_iff (hm : m = ⊤) :
    PseudonormalSpace (ChainAttachment a m) ↔ PseudonormalSpace X := by
  refine ⟨fun _ ↦ PseudonormalSpace.of_isClosedEmbedding
    (old_closed (a := a) (m := m)), fun h ↦ ⟨?_⟩⟩
  intro S T hc hs ht hd
  obtain ⟨U, V, ho, hv, hu, hsub, he⟩ := h.out (hc.preimage old_closed.injective)
    (hs.preimage old_closed.continuous) (ht.preimage old_closed.continuous) (hd.preimage old)
  exact ⟨_, _, ho.preimage continuous_project, hv.preimage continuous_project,
    fun z hz ↦ hu ((spec_project hm z).mem_closed hs hz),
    fun z hz ↦ hsub ((spec_project hm z).mem_closed ht hz), he.preimage project⟩

/-- Full chains below marks preserve collectionwise Hausdorffness. -/
theorem collectionwise_iff (hm : m = ⊤) :
    CollectionwiseHausdorffSpace (ChainAttachment a m) ↔ CollectionwiseHausdorffSpace X := by
  refine ⟨fun _ ↦ CollectionwiseHausdorffSpace.of_closedEmbedding
    (old_closed (a := a) (m := m)), fun h ↦ ⟨fun D hd hs ↦ ?_⟩⟩
  obtain ⟨U, ho, hu, he⟩ := h.expand _ (hd.preimage old_closed.continuous)
    (hs.preimage old_closed.continuous.continuousOn old_closed.injective)
  let f (p : D) : old ⁻¹' D :=
    ⟨project p.val, (spec_project hm _).mem_closed hd p.property⟩
  have hv (p : D) : old (f p).val = p.val :=
    (spec_project hm p.val).mem_closed
      (isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr p.property) hs hd)
      (mem_singleton _)
  have hi : Function.Injective f := fun p q h ↦ Subtype.ext
    ((hv p).symm.trans ((congrArg (fun z ↦ old z.val) h).trans (hv q)))
  exact ⟨fun p ↦ project ⁻¹' U (f p), fun _ ↦ (ho _).preimage continuous_project,
    fun _ ↦ hu _, fun _ _ hn ↦ (he (hi.ne hn)).preimage project⟩

end TopologyByExample.ChainAttachment
