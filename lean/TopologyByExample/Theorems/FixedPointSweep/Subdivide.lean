/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Elementary
public import TopologyByExample.Theorems.FixedPointSweep.Mesh

/-!
# Refining one skeleton without subdividing higher faces

Introduce all elementary rectangles lying in old faces of dimension
at most k. A new face cannot meet the relative interior of a retained
face. Conversely a retained face is aligned with the cuts, so when
it meets the interior of a new face it contains the whole face.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Tiling

variable {m : ℕ} {P : Tiling m} {A B C : Panel m} {x : V m}

variable {F : Cuts} {k : ℕ}

/-- New rectangles over the old skeleton. -/
def Small (P : Tiling m) (F : Cuts) (k : ℕ) (A : Panel m) : Prop :=
  F.Elementary A ∧ ∃ B ∈ P.faces, B.dim ≤ k ∧ A.region ⊆ B.region

theorem Small.bound (h : P.Small F k A) : A.region ⊆ cube m := by
  obtain ⟨B, hb, _, hs⟩ := h.2
  exact hs.trans (P.bound hb)

theorem Small.dim (h : P.Small F k A) : A.dim ≤ k := by
  obtain ⟨B, _, hB, hs⟩ := h.2
  exact (Panel.dim_mono hs).trans hB

variable (P F) (ha : ∀ A ∈ P.faces, F.Aligned A) (k)

/-- Apply the new cuts only on the skeleton of dimension k. -/
def subdivide : Tiling m where
  faces := {A | (A ∈ P.faces ∧ k < A.dim) ∨ P.Small F k A}
  finite := (P.finite.union (F.finite_aligned m)).subset fun _ h ↦
    h.imp And.left fun s ↦ s.1.1
  bound := by
    rintro A (h | h)
    · exact P.bound h.1
    · exact h.bound
  cover x hx := by
    obtain ⟨A, hA, h⟩ := P.cover x hx
    by_cases hd : k < A.dim
    · exact ⟨A, Or.inl ⟨hA, hd⟩, h⟩
    obtain ⟨B, hb, hy⟩ := F.cover hx
    exact ⟨B, Or.inr ⟨hb, A, hA, not_lt.mp hd, Cuts.touch hb (ha A hA) hy h.1⟩, hy⟩
  touch := by
    rintro A B (hA | hA) (hB | hB) x hx hy
    · exact P.touch hA.1 hB.1 hx hy
    · obtain ⟨C, hc, hd, hs⟩ := hB.2
      have := Panel.dim_mono (P.touch hA.1 hc hx (hs hy))
      exact False.elim (hA.2.not_ge (this.trans hd))
    · exact Cuts.touch hA.1 (ha B hB.1) hx hy
    · exact Cuts.touch hA.1 hB.1.1 hx hy

end Tiling

end TopologyByExample.FixedPointIndex.Sweep
