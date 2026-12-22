/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedMotionCap
public import TopologyByExample.Theorems.ArtinianFiniteUnitHidden
import TopologyByExample.Theorems.ArtinianStabilizers

/-!
# Closed cuts without isolated marks

If the only strict specialisation of an isolated point were a closed
point, removing it would disconnect the space. Collectionwise
Hausdorffness makes this obstruction enough to distinguish every added
predecessor from all old points. Thus a motion can be extended before
removing all isolated marks, leaving the marked closed cuts intact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase ChainAttachment

universe u

variable {X : Type u} [TopologicalSpace X] [Infinite X] [PreconnectedSpace X]
  [CollectionwiseHausdorffSpace X] {P : X → Prop} {A H D C : Prop}

/-- In the absence of cuts an isolated point has a proper nonclosed
specialisation. Otherwise its only other specialisation is a cut point. -/
theorem isolated_nonclosed (hn : ¬HasCutPoint X) (x : X) (hx : IsOpen ({x} : Set X)) :
    ∃ y, x ⤳ y ∧ x ≠ y ∧ ¬IsClosed {y} := by
  obtain ⟨y, hy, hne⟩ := step (x := x) fun h ↦ InfiniteBase.no_clopen x ⟨h, hx⟩
  by_contra ho
  have hc (z : X) (hs : x ⤳ z) (hz : z ≠ x) : IsClosed ({z} : Set X) :=
    by_contra fun h ↦ ho ⟨z, hs, hz.symm, h⟩
  have hxy (z : X) (hz : z ∈ closure {x}) (h : z ≠ x) : z = y :=
    PointStabilizers.unique_closed (hc z (specializes_iff_mem_closure.mpr hz) h)
      (hc y hy hne) (specializes_iff_mem_closure.mpr hz) hy
  obtain ⟨z, hz⟩ := ((finite_singleton y).insert x).exists_notMem
  refine hn ⟨y, fun h ↦ ?_⟩
  obtain ⟨u, -, hu, hv⟩ := h {x} (closure {x})ᶜ hx isClosed_closure.isOpen_compl
    (fun a ha ↦ or_iff_not_imp_left.mpr fun he hc ↦ ha (hxy a hc he))
    ⟨x, hne.symm, rfl⟩ ⟨z, fun h ↦ hz (Or.inr h),
      fun h ↦ hz (Or.inr (hxy z h (fun e ↦ hz (Or.inl e))))⟩
  exact hv (subset_closure hu)

variable [ArtinianSpace X] [T0Space X]

/-- Adding a predecessor to each closed point in a collectionwise
Hausdorff space with no cuts yields closed cuts, with no need to retain
any isolated point among the marks. -/
theorem Marks.closed_cuts (f : Marks P A True H D C) (hn : ¬HasCutPoint X) :
    Agreement (Cap X) X ∧ HasClosedPoint (Cap X) ∧ HasCutPoint (Cap X) ∧
    ¬ExtremallyDisconnected (Cap X) ∧ CollectionwiseHausdorffSpace (Cap X) ∧
    (NormalSpace (Cap X) ↔ NormalSpace X) ∧ (PseudonormalSpace (Cap X) ↔ PseudonormalSpace X) ∧
    (DimAtMostOneSpace (Cap X) ↔ DimAtMostOneSpace X) ∧ ClosedCuts (Cap X) ∧
    Marks (hidden (capMarks P)) False True H D True ∧
    ({x | ¬hidden (capMarks P) x}.Finite ↔ {x | ¬P x}.Finite) ∧
    (Conflict P → Conflict (hidden (capMarks P))) := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  have : Finite (closedPoints X) := finite_closed
  obtain ⟨x, hx, -⟩ := f.closed.mpr trivial
  have : Nonempty (closedPoints X) := ⟨⟨x, hx⟩⟩
  let a := (Subtype.val : closedPoints X → X)
  obtain ⟨he, hw, hp, hd, hk, hi⟩ := predecessor (a := a) fun i ↦ i.property
  obtain ⟨ha, hm, ht, -, hc⟩ := cap f hn (hi (isolated_nonclosed hn))
  have hcut : ClosedCuts (Cap X) :=
    ChainAttachment.closed_cuts hn (fun i ↦ i.property) (fun y h ↦ ⟨⟨y, h⟩, rfl⟩)
  have : PreconnectedSpace (Cap X) := preconnected
  obtain ⟨h, hf, h'⟩ := hm.hide (fun _ ↦ hcut)
  refine ⟨ha, he.mpr ⟨x, hx⟩, hk inferInstance, ?_, hw.mpr inferInstance, normal_iff rfl,
    hp, ⟨fun h ↦ ⟨(hd 1).mp h.out⟩, fun h ↦ ⟨(hd 1).mpr h.out⟩⟩, hcut, h,
    hf.trans ⟨fun k ↦ by_contra fun hn ↦ ht.infinite hn k, ht.finite⟩, h' ∘ hc⟩
  intro h
  exact InfiniteBase.no_clopen x ⟨hx, isolated_mark (a := a) (m := (0 : Fin 1)) ⟨x, hx⟩⟩

end TopologyByExample.MarkedFibres.Moving
