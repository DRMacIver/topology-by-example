/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Order.WithBot

/-!
# A well-ordered open cover with two sides at each step

Besides an initial chart, each chart meets the earlier union in two
disjoint open contractible sets. Both meet the initial chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartLoops

/-- The initial chart has index ⊥. The two sides of chart i are
the two components of its intersection with the earlier charts. -/
structure Cover (X : Type) [TopologicalSpace X] (ι : Type) [LinearOrder ι] where
  /-- The open cover, starting with the initial chart. -/
  U : WithBot ι → Set X
  /-- Each chart is open. -/
  isOpen : ∀ i, IsOpen (U i)
  /-- The charts cover the space. -/
  covers : ∀ x, ∃ i, x ∈ U i
  /-- Each chart is contractible. -/
  contractible : ∀ i, ContractibleSpace (U i)
  /-- The two sides in a new chart. -/
  side : ι → Bool → Set X
  /-- The sides are open. -/
  open_side : ∀ i b, IsOpen (side i b)
  /-- The sides are contractible. -/
  contractible_side : ∀ i b, ContractibleSpace (side i b)
  /-- The two sides are disjoint. -/
  disjoint : ∀ i, Disjoint (side i false) (side i true)
  /-- The overlap with earlier charts is precisely the two sides. -/
  overlap : ∀ i : ι, U i ∩ (⋃ j < (i : WithBot ι), U j) = side i false ∪ side i true
  /-- Each side has a point in the initial chart. -/
  meets : ∀ i b, (side i b ∩ U ⊥).Nonempty

namespace Cover

variable {X ι : Type} [TopologicalSpace X] [LinearOrder ι] (C : Cover X ι)

/-- Each side has an anchor in the initial chart. -/
def anchor (i : ι) (b : Bool) : X := (C.meets i b).choose

/-- An anchor lies in its side. -/
theorem anchor_side (i : ι) (b : Bool) : C.anchor i b ∈ C.side i b :=
  (C.meets i b).choose_spec.1

/-- An anchor lies in the initial chart. -/
theorem anchor_root (i : ι) (b : Bool) : C.anchor i b ∈ C.U ⊥ :=
  (C.meets i b).choose_spec.2

/-- Split a point of an overlap into the corresponding sides. -/
theorem split {j : WithBot ι} {i : ι} (hj : j < i) {z : X} (hz : z ∈ C.U j)
    (hi : z ∈ C.U i) : z ∈ C.side i false ∪ C.side i true := by
  rw [← C.overlap]
  exact ⟨hi, mem_iUnion₂.mpr ⟨j, hj, hz⟩⟩

/-- A side is contained in both the new chart and the earlier union. -/
theorem of_side {i b} {z : X} (hz : z ∈ C.side i b) :
    z ∈ C.U i ∧ ∃ j : WithBot ι, j < i ∧ z ∈ C.U j := by
  have h : z ∈ C.side i false ∪ C.side i true := by
    cases b
    · exact Or.inl hz
    exact Or.inr hz
  rw [← C.overlap] at h
  obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp h.2
  exact ⟨h.1, j, hj, hm⟩

/-- The two anchors are in the new chart. -/
theorem anchor_chart (i : ι) (b : Bool) : C.anchor i b ∈ C.U i :=
  (C.of_side (C.anchor_side i b)).1

/-- Points within a chart can be joined in the chart. -/
theorem join {i : WithBot ι} {x y : X} (hx : x ∈ C.U i) (hy : y ∈ C.U i) :
    JoinedIn (C.U i) x y := by
  have := C.contractible i
  exact (isPathConnected_iff_pathConnectedSpace.mpr inferInstance).joinedIn x hx y hy

/-- Points of a side can be reached from its anchor within that side. -/
theorem join_side {i b} {z : X} (hz : z ∈ C.side i b) :
    JoinedIn (C.side i b) (C.anchor i b) z := by
  have := C.contractible_side i b
  exact (isPathConnected_iff_pathConnectedSpace.mpr inferInstance).joinedIn _
    (C.anchor_side i b) _ hz

include C in
/-- The cover connects the entire space. -/
theorem path_connected : PathConnectedSpace X := by
  have := C.contractible ⊥
  obtain ⟨x, hx⟩ := (inferInstance : Nonempty (C.U ⊥)).some
  have h (z : X) : Joined x z := by
    obtain ⟨i, hi⟩ := C.covers z
    induction i using WithBot.recBotCoe with
    | bot => exact (C.join hx hi).joined
    | coe i =>
      exact (C.join hx (C.anchor_root i false)).joined.trans
        (C.join (C.anchor_chart i false) hi).joined
  exact ⟨⟨x⟩, fun y z ↦ (h y).symm.trans (h z)⟩

end Cover

end TopologyByExample.ChartLoops
