/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureIntersections
public import TopologyByExample.Theorems.CutPoints
import all TopologyByExample.Theorems.LeafBundle025

/-!
# Disjoint closures in a cut-point space

Choose a closed cut point in the far side of a first splitting and
split again. The opposite open sides then have disjoint closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.ForbiddenTriples

/-- Every cut-point space fails to be anti-Urysohn. -/
theorem not_antiUrysohn_of_cutPointSpace {X : Type*} [TopologicalSpace X]
    [CutPointSpace X] : ¬AntiUrysohnSpace X := by
  intro h
  obtain ⟨p, hp⟩ := (CutPointSpace.hasClosedPoint (X := X)).exists_isClosed
  have hn : ({p}ᶜ : Set X).Nonempty := by
    by_contra he
    apply CutPointSpace.cut p
    rw [not_nonempty_iff_eq_empty.mp he]
    exact isPreconnected_empty
  obtain ⟨r, hr⟩ := hn
  obtain ⟨a⟩ := closed_split (r := r) (Ne.symm hr) hp
  obtain ⟨q, hq, hc⟩ := a.far_closed_member
  have hqr : q ≠ r := fun he ↦ disjoint_left.mp a.disjoint (he.symm ▸ a.root) hq
  obtain ⟨b⟩ := closed_split hqr hc
  obtain ⟨hs, hout⟩ := a.nested b hq
  obtain ⟨z, ha, hb⟩ := h.meet a.near b.far a.near_open ⟨r, a.root⟩ b.far_open b.other
  have h₁ : z ∉ a.far :=
    closure_minimal (show a.near ⊆ a.farᶜ from fun _ hx hy ↦ disjoint_left.mp a.disjoint hx hy)
      a.far_open.isClosed_compl ha
  have h₂ : z ∈ b.nearᶜ :=
    closure_minimal (show b.far ⊆ b.nearᶜ from fun _ hx hy ↦ disjoint_left.mp b.disjoint hy hx)
      b.near_open.isClosed_compl hb
  exact hout (a.only (hs h₂) h₁ ▸ h₂)

end TopologyByExample.ForbiddenTriples
