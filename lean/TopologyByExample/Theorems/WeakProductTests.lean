/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductMarkers

/-!
# Two copies of the marker labels

Use one copy of the labels for each of two disjoint closed sets.
A test retains all the coordinates on a finite set and remembers
only marker hits elsewhere.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

/-- Finite sets represented as binary sequences. -/
abbrev Mask (J : Type) := Space (fun _ : J ↦ false)

/-- Two copies of each coordinate and label pair. -/
abbrev Tags (I L : Type) := Bool × I × L

variable {I : Type} {X : I → Type} {L : Type}

variable (X L) in
/-- The test space retains all values on the indicated coordinates. -/
abbrev Test (Q : Set I) := Face X Q × Mask (Tags I L)

variable [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}
variable (M : ∀ i, Markers (b i) L) (Q : Set I) (c : Bool)

open Classical in
/-- Record the marker hits away from Q using one of the two channels. -/
def record (x : Space b) : Mask (Tags I L) :=
  ⟨fun p ↦ decide (p.1 = c ∧ p.2.1 ∉ Q ∧ p.2 ∈ hits M x), by
    refine ((finite_hits M x).image (Prod.mk c)).subset ?_
    rintro ⟨e, p⟩ hp
    simp only [mem_ofPred_eq, ne_eq, decide_eq_false_iff_not, not_not] at hp
    exact ⟨p, hp.2.2, Prod.ext hp.1.symm rfl⟩⟩

theorem record_true (x : Space b) (p : Tags I L) :
    (record M Q c x).val p = true ↔ p.1 = c ∧ p.2.1 ∉ Q ∧ p.2 ∈ hits M x :=
  by simp only [record, decide_eq_true_iff]

/-- The projection with its marker record. -/
def test (x : Space b) : Test X L Q := (project Q x, record M Q c x)

/-- Put both marker records into a single mask. -/
def overlay {J : Type} (v w : Mask J) : Mask J :=
  ⟨fun p ↦ v.val p || w.val p, (v.property.union w.property).subset fun p hp ↦ by
    by_contra hn
    exact hp (by
      have hv : v.val p = false := not_not.mp (fun h ↦ hn (Or.inl h))
      have hw : w.val p = false := not_not.mp (fun h ↦ hn (Or.inr h))
      simp only [hv, hw, Bool.false_or])⟩

theorem overlay_comm {J : Type} (v w : Mask J) : overlay v w = overlay w v :=
  Subtype.ext (funext fun _ ↦ Bool.or_comm _ _)

end TopologyByExample.WeakProduct
