/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalArcs

/-!
# Arcs between distinct projected points

In a square two distinct real projections provide their own means of
separating the first and last parts, via closed strips.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point

variable {ι : Type*} {B : ι → Block} {x y : ι → Point} {j k : ι}

/-- Arcs in a box can always be traversed backwards. -/
theorem reverse_arc (h : ∃ p : Path x y, IsEmbedding p ∧ ∀ t, p t ∈ box B) :
    ∃ p : Path y x, IsEmbedding p ∧ ∀ t, p t ∈ box B := by
  obtain ⟨p, hp, hm⟩ := h
  exact ⟨p.symm, hp.comp unitInterval.symmHomeomorph.isEmbedding, fun _ ↦ hm _⟩

/-- A departure can be confined to any open interval around the initial level. -/
theorem accessible_near {D : Block} {p : Point} (hp : p ∈ D.carrier) {V : Set ℝ}
    (hV : IsOpen V) (hv : coord p ∈ V) : (accessible D p ∩ V).Infinite := by
  obtain ⟨E, he, hs⟩ := Block.refine_open (D.isOpen.inter (hV.preimage continuous_coord))
    (show p ∈ D.carrier ∩ coord ⁻¹' V from ⟨hp, hv⟩)
  refine (infinite_accessible he).mono ?_
  intro z hz
  obtain ⟨hl, hr⟩ := hs (E.inner z hz.1)
  refine ⟨⟨?_, hz.2⟩, hr⟩
  rcases D.sub hl with h | h | h
  · exact h
  · cases h
  cases h

/-- A segment with both endpoints in a convex set stays there. -/
theorem segment_mem_convex {S : Set ℝ} (hS : Convex ℝ S) {a b : ℝ}
    (ha : a ∈ S) (hb : b ∈ S) (t : I) : Path.segment a b t ∈ S := by
  have hs := hS.segment_subset ha hb
  rw [← Path.range_segment] at hs
  exact hs (mem_range_self _)

/-- When the real levels differ, disjoint closed half-planes suffice to
separate the first and last pieces of the path. -/
theorem arc_of_lt (hx : x ∈ box B) (hy : y ∈ box B) (hjk : j ≠ k)
    (hlt : coord (x j) < coord (y j)) :
    ∃ p : Path x y, IsEmbedding p ∧ ∀ t, p t ∈ box B := by
  obtain ⟨u, hxu, huy⟩ := exists_between hlt
  obtain ⟨v, huv, hvy⟩ := exists_between huy
  obtain ⟨a, b, ha, hb, hxa, hab, hby, h₁, h₂⟩ := choose_corners (plane j k x) (plane j k y)
    (accessible_near (hx j) isOpen_Iio hxu) (infinite_accessible (hx k))
    (accessible_near (hy j) isOpen_Ioi hvy) (infinite_accessible (hy k))
  have hc := continuous_coord.comp (continuous_apply (A := fun _ : ι ↦ Point) j)
  refine arc_of_turns hx hy hjk (a := a) (b := b) ⟨ha.1.1, ha.2⟩ ⟨hb.1.1, hb.2⟩
    hxa hab hby h₁ h₂ ((isClosed_Iic (a := u)).preimage hc)
    ((isClosed_Ici (a := v)).preimage hc) ?_ ?_ ?_
  · exact disjoint_left.mpr fun _ hl hr ↦ huv.not_ge (le_trans hr hl)
  · intro t z he _
    change coord (z j) ≤ u
    rw [show coord (z j) = Path.segment (coord (x j)) a.1 t from congrArg Prod.fst he]
    exact segment_mem_convex (convex_Iic u) hxu.le (show a.1 < u from ha.1.2).le t
  intro t z he _
  change v ≤ coord (z j)
  rw [show coord (z j) = Path.segment (coord (y j)) b.1 t from congrArg Prod.fst he]
  exact segment_mem_convex (convex_Ici v) hvy.le (show v < b.1 from hb.1.2).le t

/-- Two coordinates suffice if the end projections differ. -/
theorem arc_of_ne (hx : x ∈ box B) (hy : y ∈ box B) (hjk : j ≠ k)
    (hne : coord (x j) ≠ coord (y j)) :
    ∃ p : Path x y, IsEmbedding p ∧ ∀ t, p t ∈ box B :=
  (lt_or_gt_of_ne hne).elim (arc_of_lt hx hy hjk) fun h ↦ reverse_arc (arc_of_lt hy hx hjk h)

end TopologyByExample.DirectionalInterval
