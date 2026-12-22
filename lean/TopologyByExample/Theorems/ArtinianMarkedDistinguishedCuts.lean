/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedDistinguished
public import TopologyByExample.Theorems.ArtinianAttachmentProduct

/-!
# Preserving a distinguished closed point when adding predecessors

Predecessors below individual closed points do not introduce new
pairs of closed points with a common generisation. They turn every
closed point into a cut, allowing one cut to survive doubling of a
distinguished closed point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.MarkedFibres.InfiniteBase

open ChainAttachment

universe u

variable {X F Y : Type u} [TopologicalSpace X] [TopologicalSpace F] [TopologicalSpace Y]

private theorem predecessor_distinguished (h : Distinguished X) :
    Distinguished (ChainAttachment (Subtype.val : closedPoints X → X) (0 : Fin 1)) := by
  let a := (Subtype.val : closedPoints X → X)
  let E := ChainAttachment a (0 : Fin 1)
  obtain ⟨d, hd, ⟨e, he, hn⟩, hh⟩ := h
  have ho (x : E) (hx : IsClosed ({x} : Set E)) : ∃ z, x = old z := by
    cases x with
    | old z => exact ⟨z, rfl⟩
    | arm i j => exact ((arm_isClosed.mp hx).2.ne rfl).elim
  refine ⟨old d, old_isClosed.mpr hd, ⟨old e, old_isClosed.mpr he, fun he ↦ hn (old.inj he)⟩, ?_⟩
  intro x y z hxy hxz hy ny hz nz
  obtain ⟨b, rfl⟩ := ho y hy
  obtain ⟨c, rfl⟩ := ho z hz
  cases x with
  | old t =>
    exact congrArg old (hh t b c (old_spec.mp hxy) (old_spec.mp hxz) (old_isClosed.mp hy)
      (fun h ↦ ny (congrArg old h)) (old_isClosed.mp hz) (fun h ↦ nz (congrArg old h)))
  | arm i j =>
    have hb : b = i.val := (across.mp hxy).2.mem_closed i.property (mem_singleton _)
    have hc : c = i.val := (across.mp hxz).2.mem_closed i.property (mem_singleton _)
    exact congrArg old (hb.trans hc.symm)

/-- A connected product with a distinguished closed point has a
predecessor extension with a distinguished closed point. Its cuts
are precisely its closed points. -/
theorem Distinguished.predecessors [Finite F] [Nontrivial F] [T0Space F]
    [Infinite Y] [ArtinianSpace Y] [T0Space Y] [PreconnectedSpace (F × Y)]
    (h : Distinguished (F × Y)) (hi : InitialChain Y (Nat.card F)) :
    ∃ E : Type u, ∃ _ : TopologicalSpace E, Agreement E (F × Y) ∧
      Distinguished E ∧ ClosedCuts E ∧ ¬ExtremallyDisconnected E ∧
      (CollectionwiseHausdorffSpace E ↔ CollectionwiseHausdorffSpace (F × Y)) ∧
      (PseudonormalSpace E ↔ PseudonormalSpace (F × Y)) ∧
      (NormalSpace E ↔ NormalSpace (F × Y)) ∧
      (DimAtMostOneSpace E ↔ DimAtMostOneSpace (F × Y)) := by
  have : ArtinianSpace F := inferInstanceAs (WellFoundedLT (Opens F))
  have : ArtinianSpace (F × Y) := ArtinianSpace.prod
  have : Finite (closedPoints (F × Y)) := finite_closed
  have : AlexandrovDiscrete (F × Y) := ArtinianSpace.alexandrov
  let a := (Subtype.val : closedPoints (F × Y) → F × Y)
  let E := ChainAttachment a (0 : Fin 1)
  obtain ⟨d, hd, -⟩ := id h
  have : Nonempty (closedPoints (F × Y)) := ⟨⟨d, hd⟩⟩
  obtain ⟨-, hw, hp, hdim, -, ho⟩ := predecessor (a := a) fun i ↦ i.property
  have ha : Agreement E (F × Y) := agreement (ho (isolated_specialisation hi))
    (fun i j hs ↦ Subtype.ext (show a j = a i from
      hs.mem_closed i.property (mem_singleton _)).symm) (fun e ↦ ⟨closedPerm e, fun _ ↦ rfl⟩)
  refine ⟨E, inferInstance, ha, predecessor_distinguished h,
    closed_cuts product_no_cut (fun i ↦ i.property) (fun x hx ↦ ⟨⟨x, hx⟩, rfl⟩),
    ?_, hw, hp, normal_iff rfl, ⟨fun h ↦ ⟨(hdim 1).mp h.out⟩, fun h ↦ ⟨(hdim 1).mpr h.out⟩⟩⟩
  intro _
  exact no_clopen d ⟨hd, isolated_mark (a := a) (m := (0 : Fin 1)) ⟨d, hd⟩⟩

end TopologyByExample.MarkedFibres.InfiniteBase
