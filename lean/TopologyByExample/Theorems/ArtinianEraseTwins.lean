/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianEraseLarge
public import TopologyByExample.Theorems.ArtinianTwinModels
public import TopologyByExample.Theorems.ArtinianSuppressMotion
import TopologyByExample.Theorems.ArtinianMarkedMotionControl

/-!
# Removing the isolated marks after exchanging two branches

Starting with a finite rigid space leaves only finitely many
unmarked points, even after adding predecessors and omitting
all isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.Branches

universe u

open MarkedFibres.Moving

variable {X T : Type u} [TopologicalSpace X] [TopologicalSpace T]

/-- Both variants retain a failure of collectionwise Hausdorffness.
After extending the minima, all isolated marks can be erased at
the cost of only finitely many further omissions. -/
theorem twins_erase [Finite X] [PreconnectedSpace X] [T0Space X] [RigidSpace X]
    [ArtinianSpace T] [T0Space T] [Infinite T] [UltraconnectedSpace T] [RigidSpace T]
    (ht : ¬HasClosedPoint T) {x : X} (hx : IsClosed ({x} : Set X))
    (hc : ¬CollectionwiseHausdorffSpace X) :
    let E := Twins x T
    ¬CollectionwiseHausdorffSpace E ∧
    ¬CollectionwiseHausdorffSpace (MinChains.Extension E 0) ∧
    ∃ Q : MinChains.Extension E 0 → Prop, Marks Q False False True False False ∧
      {z | ¬Q z}.Finite := by
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (Opens X))
  have : CoherentSpace X := ⟨fun _ _ _ _ _ _ ↦ (toFinite _).isCompact⟩
  have : CompactSpace X := ⟨(toFinite _).isCompact⟩
  have : AbelianHomeomorphismGroup X := ⟨fun e f ↦ by rw [RigidSpace.out e, RigidSpace.out f]⟩
  obtain ⟨h, P, hm, -, hf, -⟩ := twin_tests ht (fixedByAll_of_rigid (Homeomorph.refl X))
    (fun _ _ ↦ rfl) hx
  have : Infinite (Twins x T) := aleph0_le_mk_iff.mp (h.size.symm ▸ aleph0_le_mk T)
  have : PreconnectedSpace (Twins x T) := h.algebraic.connected.mpr inferInstance
  have : Finite (MinChains.Marks (Twins x T)) := MinChains.finite_marks
  have h₀ : ¬CollectionwiseHausdorffSpace (Twins x T) :=
    fun _ ↦ hc (CollectionwiseHausdorffSpace.of_closedEmbedding
      (old_closed (a := fun _ : ULift.{u} Bool ↦ x) (T := T)))
  have h₁ : ¬CollectionwiseHausdorffSpace (MinChains.Extension (Twins x T) 0) :=
    fun _ ↦ h₀ (CollectionwiseHausdorffSpace.of_closedEmbedding
      (ChainAttachment.old_closed (a := (Subtype.val : MinChains.Marks (Twins x T) → _))
        (m := (⊤ : Fin (0 + 1)))))
  obtain ⟨Q, hq, h'⟩ := suppress hm
  let Y := MinChains.Extension (Twins x T) 0
  have : Infinite Y := Infinite.of_injective (ChainAttachment.old : Twins x T → Y)
    (fun _ _ h ↦ ChainAttachment.old.inj h)
  have : PreconnectedSpace Y := ChainAttachment.preconnected
  obtain ⟨hk, hh, _⟩ := hq.hide False.elim
  exact ⟨h₀, h₁, hidden Q, hk, hh.mpr (h'.finite (hf.mpr (toFinite _)))⟩

end TopologyByExample.Branches
