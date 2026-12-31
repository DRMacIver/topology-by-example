/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Face

/-!
# Counting the faces at each edge

The dual equations with edge degrees at most two force all face
weights to be equal, and a lone boundary edge forces them to vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Steps

variable {α : Type*} {s : Steps α} {q : Marks α}

open Squares

/-- An exposed edge of a wall. -/
def Lone (s : Steps α) (q : Marks α) : Prop :=
  ∃ (e : Seg s q) (a : Chosen q), ∀ b : Chosen q, s.onEdge e.val b.val ↔ b = a

/-- Every edge of a wall belongs to two distinct faces. -/
def Paired (s : Steps α) (q : Marks α) : Prop :=
  ∀ e : Seg s q, ∃ a c : Chosen q, a ≠ c ∧ ∀ b : Chosen q,
    s.onEdge e.val b.val ↔ b = a ∨ b = c

/-- No edge of this wall belongs to three distinct faces. -/
def Thin (s : Steps α) (q : Marks α) : Prop :=
  ∀ ⦃a c b : Chosen q⦄ {e}, s.onEdge e a.val → s.onEdge e c.val →
    s.onEdge e b.val → a ≠ c → b = a ∨ b = c

theorem Paired.thin (h : s.Paired q) : s.Thin q := by
  intro a c b e ha hc hb hac
  obtain ⟨x, y, -, he⟩ := h ⟨e, edge_iff.mpr ⟨a, ha⟩⟩
  rcases (he a).mp ha with h' | h' <;> rcases (he c).mp hc with h'' | h'' <;>
    have := (he b).mp hb <;> grind

theorem Paired.two (h : s.Paired q) (hg : s.Genuine q) : Two (s.d₁ q) := by
  intro e
  obtain ⟨a, c, hn, he⟩ := h e
  exact ⟨a, c, hg.column_two hn he⟩

theorem Thin.common (h : s.Thin q) (hg : s.Genuine q) (hj : s.FaceJoined q) :
    Common (s.d₁ q) := by
  intro φ hφ
  apply hj
  intro a c e ha hc
  by_cases hac : a = c
  · rw [hac]
  let y : Seg s q := ⟨e, edge_iff.mpr ⟨a, ha⟩⟩
  have he (b : Chosen q) : s.onEdge y.val b.val ↔ b = a ∨ b = c := by
    refine ⟨fun hb ↦ h ha hc hb hac, ?_⟩
    rintro (rfl | rfl)
    · exact ha
    exact hc
  apply bit_eq_of_add
  rw [← map_add, ← hg.column_two hac he]
  exact DFunLike.congr_fun (show (s.d₁ q).dualMap φ = 0 from hφ) _

theorem paired_or_lone (h : s.Thin q) : s.Paired q ∨ s.Lone q := by
  by_cases hl : s.Lone q
  · exact .inr hl
  left
  intro e
  obtain ⟨a, ha⟩ := edge_iff.mp e.property
  have hn : ∃ c : Chosen q, s.onEdge e.val c.val ∧ a ≠ c := by
    by_contra! he
    exact hl ⟨e, a, fun b ↦ ⟨fun hb ↦ (he b hb).symm, fun h' ↦ h' ▸ ha⟩⟩
  obtain ⟨c, hc, hac⟩ := hn
  refine ⟨a, c, hac, fun b ↦ ⟨fun hb ↦ h ha hc hb hac, ?_⟩⟩
  rintro (rfl | rfl)
  · exact ha
  exact hc

end TopologyByExample.FixedPointIndex.Cubical.Steps
