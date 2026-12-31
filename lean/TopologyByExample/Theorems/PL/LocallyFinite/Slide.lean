/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.LocallyFinite.Flow
public import TopologyByExample.Theorems.PL.LocallyFinite.Chart
public import TopologyByExample.Theorems.PL.Motion.Compare
public import TopologyByExample.Theorems.PL.Motion.Extension

/-!
# Sliding in the weak order complex

The finite chart contains all points with positive weight at either
endpoint. Thus a slide supported in the narrower region where their
total weight exceeds three quarters extends by the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.FixedPointIndex

namespace TopologyByExample.PL.Edge

open scoped unitInterval
open OrderSpace

variable {P : Type*} [PartialOrder P] {p q : P}

/-- The active region of an edge in the weak realization. -/
def active (p q : P) : Set (OrderSpace P) := {x | threshold < x.weight p + x.weight q}

theorem isOpen_active (p q : P) : IsOpen (active p q) :=
  isOpen_lt continuous_const ((WeakRealization.continuous_weight _ p).add
    (WeakRealization.continuous_weight _ q))

theorem pos_of_active {x : OrderSpace P} (h : x ∈ active p q) :
    0 < x.weight p ∨ 0 < x.weight q := by
  change 3 / 4 < x.weight p + x.weight q at h
  by_contra! hn
  linarith only [h, hn.1, hn.2]

namespace FiniteChart

variable (b : FiniteChart p q)

/-- The finite suborder contains the whole region of motion. -/
theorem active_subset : active p q ⊆ range (place b.embed) := by
  intro x hx
  refine (mem_range_place _ _).mpr fun r hr ↦ b.contains r ?_
  have ht := WeakRealization.mem_support_iff_pos.mp hr
  exact (pos_of_active hx).imp (comparable x ht) (comparable x ht)

theorem place_active (y : McCord.Realization b.carrier) :
    place b.embed y ∈ active p q ↔ threshold < y.weight b.lo + y.weight b.hi := by
  change threshold < _ + _ ↔ _
  rw [← place_weight b.embed y b.lo, ← place_weight b.embed y b.hi, b.embed_lo, b.embed_hi]

include b in
/-- The slide avoids the chain motion at every point of the active region,
and is stationary at every other point. -/
theorem avoid :
    ∃ H : Isotopy (OrderSpace P), (∀ t x, x ∉ active p q → H.map t x = x) ∧
      ∀ t : I, 0 < t → ∀ x ∈ active p q, (motion P).map t x ≠ H.map t x := by
  obtain ⟨F, fo, fi⟩ := b.chart.avoid
  have he := isClosedEmbedding_place b.embed
  obtain ⟨H, hi, ho⟩ := Isotopy.extend_embedding he (isOpen_active p q) b.active_subset F
    fun t y hy ↦ fo t y (not_lt.mp (mt (b.place_active y).mpr hy))
  refine ⟨H, ho, fun t ht x hx ↦ ?_⟩
  obtain ⟨y, rfl⟩ := b.active_subset hx
  rw [motion_place, hi]
  exact he.injective.ne (fi t ht y ((b.place_active y).mp hx))

end FiniteChart

end TopologyByExample.PL.Edge
