/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMatching.Marked
public import TopologyByExample.Spaces.CarpetPolygon.Next

/-!
# Matching the annular approximation to the standard carpet

Before selecting a new pair of holes, prepare the next approximation. The changing
plane coordinates on the first side and the radial quotient on the second side then
admit a common parameter square in the interior of the current annulus.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetOpen

open Metric CarpetPlane CarpetPolygon CarpetHoles CarpetMatching OpenApproximation

/-- A stage of the open approximation and two exact ambient realisations. -/
structure Pair (n : ℕ) where
  /-- The open approximation. -/
  stage : Stage model n
  regular : Regular stage.H
  /-- Matching on the annulus side. -/
  L : Level ∅ n
  /-- Matching on the quotient side. -/
  R : Level {p} n
  left : L.image = stage.A
  right : R.image = CarpetPolygon.q '' stage.B
  marked : R.H p = o

namespace Pair

variable {n : ℕ}

/-- An initial match with full inverse relation. -/
structure Initial (A : Pair 0) : Prop where
  base : A.stage.B = annulus
  map : A.stage.H = Homeomorph.refl P
  native : A.L.H = Homeomorph.refl P
  large : ∀ y ∈ A.stage.B, ∃ u ∈ A.stage.R.value y, ∃ v ∈ A.stage.R.value y, 1 / 8 < dist u v

theorem initial : ∃ A : Pair 0, A.Initial := by
  obtain ⟨S, hs, hh, hl⟩ := CarpetPolygon.start
  let N : Native ∅ := ⟨{centre}, finite_singleton _, singleton_subset_iff.mpr central,
    isClosed_empty, by simp⟩
  let L := Level.initial N (Homeomorph.refl P) Generated.refl.regular (mapsTo_id _)
  obtain ⟨R, hm, hr⟩ := marked_start p_mem p_ordinary
  have hg : Regular S.H := by rw [hh]; exact Generated.refl.regular
  have h₁ : L.image = S.A := by rw [Stage.A, hs, hh]; rfl
  have h₂ : R.image = CarpetPolygon.q '' S.B := by rw [hs, quotient_image, hr]
  exact ⟨⟨S, hg, L, R, h₁, h₂, hm⟩, hs, hh, rfl, hl⟩

/-- Both new native allocations freeze the previous matches. The ambient change
on the annulus also fixes the complement of its former interior. -/
structure Next (A : Pair n) (B : Pair (n + 1)) : Prop where
  follows : A.stage.Follows B.stage
  left : Scheduled A.L B.L true
  right : Scheduled A.R B.R false
  adjust : ∃ k : P ≃ₜ P, Supported (interior A.stage.B) k ∧ B.stage.H = k.trans A.stage.H

theorem successor (A : Pair n) : ∃ B, A.Next B := by
  obtain ⟨k, η, hk, hs, hη, h⟩ := CarpetPolygon.next A.stage
  have hb : Good A.stage.B := A.stage.good
  have hr := hk.regular.trans A.regular
  have hi : A.L.image = (k.trans A.stage.H) '' A.stage.B := by
    rw [A.left, Stage.A]
    change _ = (A.stage.H ∘ k) '' _
    rw [image_comp, (hs.mono interior_subset).invariant]
  let L := Placement.source A.L (k.trans A.stage.H) hr hi
  let R := Placement.target A.R A.marked hb.subset A.right
  obtain ⟨C, L', R', hc, hc', hL, hR, he, he'⟩ := L.advance R isOpen_interior hη
  obtain ⟨S, hS, hH, hf⟩ := h C hc hc'
  have h₁ : L'.image = S.A := by
    rw [he, hi, Stage.A, hH, hS, image_sdiff (k.trans A.stage.H).injective]
  have h₂ : R'.image = CarpetPolygon.q '' S.B := by
    rw [he', A.right, hS, q_remove hb.subset (C.hole_subset.trans hc)]
  exact ⟨⟨S, hH.symm ▸ hr, L', R', h₁, h₂, hR.marked.trans A.marked⟩,
    hf, hL, hR, k, hs, hH⟩

end Pair

/-- An infinite two-sided matching with decreasing errors. -/
structure Sequence where
  /-- The successive annular matches. -/
  pair : ∀ n, Pair n
  initial : (pair 0).Initial
  next : ∀ n, (pair n).Next (pair (n + 1))

theorem exists_sequence : Nonempty Sequence := by
  obtain ⟨A, ha⟩ := Pair.initial
  obtain ⟨f, hf, h⟩ := CarpetMatching.sequence (@Pair.Next) A (fun _ a ↦ a.successor)
  exact ⟨⟨f, hf.symm ▸ ha, h⟩⟩

end TopologyByExample.CarpetOpen
