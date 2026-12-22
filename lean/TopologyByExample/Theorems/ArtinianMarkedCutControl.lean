/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachmentMarks
public import TopologyByExample.Theorems.ArtinianMarkedCommutingProduct
import TopologyByExample.Theorems.ArtinianEnds
public import TopologyByExample.Theorems.ArtinianMarkedCutAttachment

/-!
# Endpoint control in product attachments

A homeomorphism acts on the added chains by its action on the marks.
A controlling point in the old space for a mark therefore controls all
the points of the corresponding arm.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.ChainAttachment

open MarkedFibres.InfiniteBase

universe u

variable {X ι F Y : Type u} [TopologicalSpace X] [TopologicalSpace F]
  [TopologicalSpace Y] {a : ι → X} {n : ℕ} {m : Fin (n + 1)}

/-- If each old point is controlled and the symmetries act on the
chains through the marks, every point of the attachment is controlled. -/
theorem controlled_attachment [Finite ι] [ArtinianSpace X] [T0Space X]
    (h : PreservesOld a m) (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i))
    (hx : Controlled (Set.univ : Set X)) : Controlled (Set.univ : Set (ChainAttachment a m)) := by
  obtain ⟨G, ho, harm⟩ := actions h ha hp
  intro y _
  obtain ⟨z, hm, hz⟩ := hx (project y) (mem_univ _)
  refine ⟨old z, ⟨?_, fun h' ↦ hm.2 (old_isClosed.mp h')⟩, ?_⟩
  · intro h'
    have he : old ⁻¹' ({old z} : Set (ChainAttachment a m)) = {z} := by ext; simp
    exact hm.1 (he ▸ h'.preimage old_closed.continuous)
  intro e he
  obtain ⟨f, rfl⟩ := G.surjective e
  have hfix := hz f (old.inj ((ho f z).symm.trans he))
  cases y with
  | old x => exact (ho f x).trans (congrArg old hfix)
  | arm i j => exact (harm f i j).mpr hfix

/-- Extra tests for assigning fibre sizes on an attachment of a product. -/
structure PointTests (F Y E : Type u) [TopologicalSpace F] [TopologicalSpace Y]
    [TopologicalSpace E] : Prop where
  /-- When the second factor has a closed point, all and only closed points are cuts. -/
  closed : PreconnectedSpace (F × Y) → HasClosedPoint Y → ClosedCuts E
  /-- Otherwise only nonclosed isolated points can be cuts. -/
  isolated : PreconnectedSpace (F × Y) → ¬HasClosedPoint Y → IsolatedCuts E
  /-- Point stabilizers can be controlled using points neither isolated nor closed. -/
  controlled : CollectionwiseHausdorffSpace Y → Controlled (Set.univ : Set E)

variable [Finite F] [Nontrivial F] [Infinite Y] [ArtinianSpace Y] [T0Space Y]

omit [T0Space Y] in
private theorem controlled_product (h : InitialChain Y (Nat.card F))
    [CollectionwiseHausdorffSpace Y] : Controlled (Set.univ : Set (F × Y)) := by
  have : HasGenericPoint Y := ArtinianEnds.End.generic_of_initial h
  intro x _
  by_cases ho : IsOpen ({x} : Set (F × Y))
  · exact controlled_isolated_prod x ho
  by_cases hc : IsClosed ({x} : Set (F × Y))
  · exact controlled_closed_initial Nat.card_pos h x hc
  exact ⟨x, ⟨ho, hc⟩, fun _ h' ↦ h'⟩

/-- The attachment adding one predecessor per closed point gives
closed cuts and retains control of point stabilizers. -/
theorem existing_tests [T0Space F] (h : InitialChain Y (Nat.card F)) (hc : HasClosedPoint Y) :
    PointTests F Y (ChainAttachment (Subtype.val : closedPoints (F × Y) → F × Y)
      (0 : Fin 1)) := by
  have : ArtinianSpace F := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens F))
  have : ArtinianSpace (F × Y) := ArtinianSpace.prod
  have : Finite (closedPoints (F × Y)) := finite_closed
  let a := (Subtype.val : closedPoints (F × Y) → F × Y)
  have hi : PreservesOld a (0 : Fin 1) :=
    preserves_of_closed (fun i ↦ i.property) (isolated_specialisation h)
  refine ⟨fun _ _ ↦ closed_cuts product_no_cut (fun i ↦ i.property)
    (fun x hx ↦ ⟨⟨x, hx⟩, rfl⟩), fun _ hn ↦ (hn hc).elim, fun _ ↦ ?_⟩
  exact controlled_attachment hi
    (fun i j hs ↦ Subtype.ext (show a j = a i from
      hs.mem_closed i.property (mem_singleton _)).symm)
    (fun f ↦ ⟨closedPerm f, fun _ ↦ rfl⟩) (controlled_product h)

/-- Terminal arms added over a product without closed points can
supply only isolated cuts and preserve point control. -/
theorem terminal_tests [T0Space F] (h : InitialChain Y (Nat.card F))
    (hc : ¬HasClosedPoint Y) {b : Y} (hb : ∀ y, b ⤳ y) (hm : m < ⊤) :
    PointTests F Y (ChainAttachment (mark (F := F) b) m) := by
  have : ArtinianSpace F := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens F))
  have : ArtinianSpace (F × Y) := ArtinianSpace.prod
  have hn : ¬HasClosedPoint (F × Y) := product_no_closed hc
  exact ⟨fun _ h' ↦ (hc h').elim, fun _ _ ↦ isolated_cuts product_no_cut hn,
    fun _ ↦ controlled_attachment (preserves_of_no_closed hm hn) (marks_incomparable b)
      (marks_permuted h hb) (controlled_product h)⟩

end TopologyByExample.ChainAttachment
