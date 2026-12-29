/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Depth

/-!
# Consequences of the dimension bound at the extreme contacts

Intersections of two source edges are lower-dimensional. Hence points
on another edge, as well as all target edges, are excluded at a contact
between a source edge and a top-dimensional target patch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep.Grid

variable {m : ℕ} {P Q : Grid m}

/-- The dimension condition alone, in all dimensions. -/
def Dim (P Q : Grid m) (H : E m → E m) : Prop :=
  ∀ {p q A B}, A ∈ P.cell p → B ∈ Q.cell q → Contact H A B → m + 1 ≤ p + q

variable {H : E m ≃ₜ E m}

theorem Depth.dimension (h : P.Depth Q H 0 0) : P.Dim Q H :=
  fun ha hb h' ↦ h.dim (Nat.zero_le _) ha hb h'

theorem Dim.inverse (h : P.Dim Q H) : Q.Dim P H.symm := by
  intro p q A B ha hb hc
  obtain ⟨x, hx, y, hy, he⟩ := hc
  rw [add_comm p q]
  exact h hb ha ⟨y, hy, x, hx, (H.symm_apply_eq.mp he).symm⟩

theorem Dim.off_edges (hm : 3 ≤ m) (h : P.Dim Q H) {x : V m}
    (hx : x ∈ carrier (P.cell 1)) : H (x, 0) ∉ base m '' carrier (Q.cell 1) := by
  obtain ⟨A, ha, hx⟩ := mem_iUnion₂.mp hx
  rintro ⟨y, hy, he⟩
  obtain ⟨B, hb, hy⟩ := mem_iUnion₂.mp hy
  have := h ha hb ⟨x, hx, y, hy, he.symm⟩
  omega

theorem Dim.off_others (h : P.Dim Q H) {A : Set (V m)} (ha : A ∈ P.cell 1)
    {I : Set (Set (V m))} (hi : I ⊆ P.cell 1) (hne : A ∉ I) {x : V m} (hx : x ∈ A)
    (hy : H (x, 0) ∈ base m '' carrier (Q.cell m)) :
    H (x, 0) ∉ H '' (base m '' carrier I) := by
  rintro ⟨_, ⟨u, hu, rfl⟩, he⟩
  obtain rfl : u = x := congrArg Prod.fst (H.injective he)
  obtain ⟨A', ha', hu⟩ := mem_iUnion₂.mp hu
  obtain ⟨j, hj, B, hb, hx'⟩ := P.lower ha (hi ha') (by rintro rfl; contradiction) _ hx hu
  obtain ⟨y, hy, he⟩ := hy
  obtain ⟨C, hc, hy⟩ := mem_iUnion₂.mp hy
  have := h hb hc ⟨u, hx', y, hy, he.symm⟩
  omega

end TopologyByExample.FixedPointIndex.Sweep.Grid
