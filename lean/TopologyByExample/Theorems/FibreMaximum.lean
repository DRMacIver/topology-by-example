/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Topology.Semicontinuity.Basic

/-!
# Maxima on fibres of an open closed map

Maximising a continuous ordered function on each fibre of an open
closed surjection with compact fibres gives a continuous function.
This also descends a lift of a map through an arbitrary function
out of a linearly ordered space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set

namespace TopologyByExample

variable {X Y L : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace L] [LinearOrder L] [OrderTopology L] {f : X → Y}

/-- If a function achieves its maximum on each fibre of an open
closed map, the maximum depends continuously on the base point. -/
theorem continuous_of_fibre_maximum (ho : IsOpenMap f) (hc : IsClosedMap f)
    {u : X → L} (hu : Continuous u) {s : Y → X} (hs : RightInverse s f)
    (hm : ∀ x, u x ≤ u (s (f x))) : Continuous (u ∘ s) := by
  rw [continuous_iff_lower_upperSemicontinuous, lowerSemicontinuous_iff_isOpen_preimage,
    upperSemicontinuous_iff_isClosed_preimage]
  constructor
  · intro a
    have he : (u ∘ s) ⁻¹' Ioi a = f '' (u ⁻¹' Ioi a) := by
      ext y
      constructor
      · exact fun hy ↦ ⟨s y, hy, hs y⟩
      · rintro ⟨x, hx, rfl⟩
        exact lt_of_lt_of_le hx (hm x)
    rw [he]
    exact ho _ (isOpen_Ioi.preimage hu)
  · intro a
    have he : (u ∘ s) ⁻¹' Ici a = f '' (u ⁻¹' Ici a) := by
      ext y
      constructor
      · exact fun hy ↦ ⟨s y, hy, hs y⟩
      · rintro ⟨x, hx, rfl⟩
        exact le_trans hx (hm x)
    rw [he]
    exact hc _ (isClosed_Ici.preimage hu)

/-- A continuous lift to an ordered space descends along open closed
surjections with compact fibres. The map out of the ordered space
need not be continuous. -/
theorem exists_lift_of_comp_open_closed {B : Type*} {p : L → B} {g : Y → B}
    (ho : IsOpenMap f) (hc : IsClosedMap f) (hs : Surjective f)
    (hk : ∀ y, IsCompact (f ⁻¹' {y})) {u : X → L} (hu : Continuous u)
    (he : ∀ x, p (u x) = g (f x)) : ∃ v : C(Y, L), ∀ y, p (v y) = g y := by
  choose s hsb hm using fun y ↦ (hk y).exists_isMaxOn
    (show (f ⁻¹' {y}).Nonempty from hs y) hu.continuousOn
  have hr : RightInverse s f := hsb
  have hmax (x) : u x ≤ u (s (f x)) := hm _ (show x ∈ f ⁻¹' {f x} from rfl)
  exact ⟨⟨u ∘ s, continuous_of_fibre_maximum ho hc hu hr hmax⟩, fun y ↦
    (he (s y)).trans (congrArg g (hr y))⟩

end TopologyByExample
