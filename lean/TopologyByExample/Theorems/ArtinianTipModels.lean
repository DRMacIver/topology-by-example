/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianTipProperties
public import TopologyByExample.Theorems.ArtinianTipCrowns
public import TopologyByExample.Theorems.ArtinianMarkedCutAttachment
public import TopologyByExample.Theorems.ArtinianAttachmentMarks

/-!
# Thickened paired extensions, with optional cut points

With two isolated points the paired extension has precisely two
tips. Give it long enough initial chains for the chosen finite
factor. After thickening, adding a predecessor at each tip turns
exactly those tips into cut points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TipProduct

universe u

variable {F Y : Type u} [TopologicalSpace F] [TopologicalSpace Y]

open MarkedFibres.InfiniteBase
open Cardinal hiding univ

variable {X : Type u} [TopologicalSpace X]

/-- Thicken the nonclosed part of a paired extension with two tips. -/
theorem crown [Finite F] [T0Space F] [ConnectedSpace F] [HomeomorphismFixedPointProperty F]
    [Infinite X] [ArtinianSpace X] [T0Space X] [UltraconnectedSpace X]
    (h : ¬CompactSpace X) (hn : Nat.card (MinChains.Marks X) = 2) :
    Properties F (TipPair.Model X (Nat.card F + 1)) := by
  let k := Nat.card F + 1
  let Y := TipPair.Model X k
  have : Finite (MinChains.Marks X) := MinChains.finite_marks
  have : Nontrivial (MinChains.Marks X) := (Finite.one_lt_card_iff_nontrivial
    (α := MinChains.Marks X)).mp (by omega)
  have he : Nonempty (Bool ≃ MinChains.Marks X) :=
    Finite.card_eq.mp (by rw [hn, Nat.card_eq_fintype_card]; decide)
  obtain ⟨b⟩ := he
  have H := TipPair.properties h k
  have : ArtinianSpace Y := H.artinian
  have : T0Space Y := H.t0
  have : CompactSpace Y := H.compact
  have : Infinite Y := aleph0_le_mk_iff.mp (H.size.symm ▸ aleph0_le_mk X)
  have : ContractibleSpace Y := PointedContractions.contractible H.pointed
  have : UltraconnectedSpace (common Y) := TipPair.ultra_common
  obtain ⟨c⟩ := TipPair.has_common (X := X) (k := k)
  exact properties (b.trans (TipPair.endpoints k)) c TipPair.lower_links TipPair.linked
    H.initial H.notCoherent H.notExtremal H.notFixed H.notCut

open ChainAttachment

/-- The space with a new predecessor at every closed point. -/
abbrev WithCuts (X : Type u) [TopologicalSpace X] :=
  ChainAttachment (Subtype.val : closedPoints X → X) (0 : Fin 1)

/-- A cut variant of every collapsed product satisfying the simultaneous tests. -/
theorem Properties.insert [Infinite Y] (h : Properties F Y) :
    Agreement (WithCuts (TipProduct F Y)) (TipProduct F Y) ∧
    HasClosedPoint (WithCuts (TipProduct F Y)) ∧
    HasCutPoint (WithCuts (TipProduct F Y)) ∧
    ClosedCuts (WithCuts (TipProduct F Y)) ∧
    ¬CollectionwiseHausdorffSpace (WithCuts (TipProduct F Y)) ∧
    ¬ExtremallyDisconnected (WithCuts (TipProduct F Y)) ∧
    DimAtMostOneSpace (WithCuts (TipProduct F Y)) := by
  let D := TipProduct F Y
  have : ArtinianSpace D := h.artinian
  have : T0Space D := h.t0
  have : Infinite D := aleph0_le_mk_iff.mp (h.size.symm ▸ aleph0_le_mk Y)
  have : PreconnectedSpace D := h.connected
  have : Finite (closedPoints D) := finite_closed
  obtain ⟨x, hx⟩ := h.closed.exists_isClosed
  have : Nonempty (closedPoints D) := ⟨⟨x, hx⟩⟩
  let a := (Subtype.val : closedPoints D → D)
  obtain ⟨he, hw, -, hd, hk, hi⟩ := predecessor (a := a) fun i ↦ i.property
  refine ⟨agreement (hi h.successor) (fun i j hs ↦
      Subtype.ext (show a j = a i from hs.mem_closed i.property (mem_singleton _)).symm)
      (fun e ↦ ⟨closedPerm e, fun _ ↦ rfl⟩), he.mpr h.closed, hk h.connected,
    closed_cuts h.notCut (fun i ↦ i.property) (fun y hy ↦ ⟨⟨y, hy⟩, rfl⟩),
    mt hw.mp h.notCollectionwise, ?_, ⟨(hd 1).mpr h.dimOne.out⟩⟩
  intro _
  have : AlexandrovDiscrete D := ArtinianSpace.alexandrov
  have ho := isolated_mark (a := a) (m := (0 : Fin 1)) ⟨x, hx⟩
  obtain ⟨z, hs, hn, _⟩ := h.successor x ho
  exact hn (show z = x from hs.mem_closed hx (mem_singleton _)).symm

end TopologyByExample.TipProduct
