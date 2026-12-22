/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedCaps
import TopologyByExample.Theorems.ArtinianInflationSeparation
import TopologyByExample.Theorems.ArtinianMarkedLayers
import TopologyByExample.Theorems.ArtinianAttachmentDimension

/-!
# An isolated cut point beside each closed point

At every closed point attach a finite chain meeting the old space
only through its first position. The first position is a cut point.
The next position controls both closed points above the first
in the sense of the action on fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.ChainAttachment

open MarkedFibres.InfiniteBase

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem second_middle {n : ℕ} (a : closedPoints X → X)
    (i : closedPoints X) {r : Fin (n + 1)} (hr : 0 < r) (hs : r < ⊤) :
    Middle (arm i r : ChainAttachment a (0 : Fin (n + 1))) := by
  refine ⟨fun h ↦ ?_, fun h ↦ hs.ne (arm_isClosed.mp h).1⟩
  have he : (arm i 0 : ChainAttachment a (0 : Fin (n + 1))) = arm i r :=
    (arm_spec.mpr ⟨rfl, hr.le⟩).mem_open h (mem_singleton _)
  exact hr.ne (arm.inj he).2

variable [T0Space X] [ArtinianSpace X] [Infinite X] [PreconnectedSpace X] [HasClosedPoint X]

/-- Joining the first position of a chain to each closed point gives isolated
cut points with the same group and positive dimension bounds. The new closed
points and the old ones are all controlled by intermediate points. -/
theorem isolated_spurs :
    ∃ (E : Type u) (_ : TopologicalSpace E), Agreement E X ∧ HasClosedPoint E ∧
      HasIsolatedCut E ∧ ¬ExtremallyDisconnected E ∧ ¬CollectionwiseHausdorffSpace E ∧
      (DimAtMostOneSpace E ↔ DimAtMostOneSpace X) ∧
      (¬CollectionwiseHausdorffSpace X → ClosedTriple E) ∧
      Controlled {x : E | IsClosed ({x} : Set E)} := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  have : Finite (closedPoints X) := finite_closed
  let a := (Subtype.val : closedPoints X → X)
  obtain ⟨n, hi⟩ := exists_fork_length (a := a) (fun i ↦ i.property)
  let m : Fin (n + 2 + 1) := 0
  let r : Fin (n + 2 + 1) := ⟨1, by omega⟩
  have hr : m < r := Nat.zero_lt_one
  have hs : r < ⊤ := by
    change 1 < n + 2
    omega
  let E := ChainAttachment a m
  have h₁ (i j : closedPoints X) (h : a i ⤳ a j) : i = j :=
    Subtype.ext (show a j = a i from h.mem_closed i.property (mem_singleton _)).symm
  have h₂ (f : X ≃ₜ X) : ∃ s : Equiv.Perm (closedPoints X), ∀ i, f (a i) = a (s i) :=
    ⟨closedPerm f, fun _ ↦ rfl⟩
  obtain ⟨x, hx⟩ := HasClosedPoint.exists_isClosed (X := X)
  let i : closedPoints X := ⟨x, hx⟩
  have hc : IsClosed ({old x} : Set E) := old_isClosed.mpr hx
  have ht : IsClosed ({arm i ⊤} : Set E) := arm_isClosed.mpr ⟨rfl, hr.trans hs⟩
  refine ⟨E, inferInstance, agreement hi h₁ h₂, ⟨old x, hc⟩,
    ⟨preconnected, arm i m, ?_, ?_, puncture_arm i rfl (hr.trans hs)⟩, ?_, ?_, ?_, ?_, ?_⟩
  · simpa [m, show Iic (0 : Fin (n + 2 + 1)) = {0} by ext; simp] using
      open_segment (a := a) (m := m) i 0
  · exact fun h ↦ (hr.trans hs).ne (arm_isClosed.mp h).1
  · intro h
    exact no_clopen x ⟨hx, isolated_mark (a := a) (m := m) i⟩
  · intro h
    have hid : IndiscreteFibres (fun _ ↦ 1) (id : E → E) :=
      ⟨IsInducing.id, surjective_id, fun y ↦ mk_singleton y⟩
    have he := hid.collectionwiseHausdorff_iff.mp h _ _ _ (below i (le_refl m))
      (arm_spec.mpr ⟨rfl, le_top⟩) hc rfl ht rfl
    contradiction
  · have hd : Pairwise fun i j ↦ Disjoint (closure {a i}) (closure {a j}) := by
      intro j k hj
      rw [(show IsClosed ({a j} : Set X) from j.property).closure_eq,
        (show IsClosed ({a k} : Set X) from k.property).closure_eq]
      exact disjoint_singleton.mpr fun he ↦ hj (Subtype.ext he)
    have hu (j : closedPoints X) : UltraconnectedSpace (closure {a j}) := by
      rw [(show IsClosed ({a j} : Set X) from j.property).closure_eq]
      infer_instance
    have he := dimension_iff_of_marks (m := m) hd hu (le_refl 1)
    exact ⟨fun h ↦ ⟨he.mp h.out⟩, fun h ↦ ⟨he.mpr h.out⟩⟩
  · intro h
    obtain ⟨b, d, hb, hd, hbd⟩ := ClosedTriple.pair h
    let j : closedPoints X := ⟨b, hb⟩
    exact ⟨old b, arm j ⊤, old d, arm j m, old_isClosed.mpr hb,
      arm_isClosed.mpr ⟨rfl, hr.trans hs⟩, old_isClosed.mpr hd, by simp,
      fun h' ↦ hbd (old.inj h'), by simp, below j le_rfl, arm_spec.mpr ⟨rfl, le_top⟩⟩
  obtain ⟨G, ho, harm⟩ := actions hi h₁ h₂
  rintro (y | ⟨j, k⟩) hy
  · let j : closedPoints X := ⟨y, old_isClosed.mp hy⟩
    refine ⟨arm j r, second_middle a j hr hs, fun f hf ↦ ?_⟩
    obtain ⟨g, rfl⟩ := G.surjective f
    exact (ho g y).trans (congrArg old ((harm g j r).mp hf))
  · refine ⟨arm j r, second_middle a j hr hs, fun f hf ↦ ?_⟩
    obtain ⟨g, rfl⟩ := G.surjective f
    exact (harm g j k).mpr ((harm g j r).mp hf)

end TopologyByExample.ChainAttachment
