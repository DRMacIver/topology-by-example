/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerCells.Bridges
public import TopologyByExample.Theorems.GraphInvolutions.FixedSets

/-!
# Arbitrary closed fixed sets on the Menger curve

The dual boxes, with the two interior frames providing disjoint connections, form a
resolution of the cubical Menger curve. Thus every closed set, even the empty set, is
exactly the fixed set of an involutive self-homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MengerCells

open MengerCurve
open GraphInvolutions

/-- Each dual box is connected. -/
theorem connected_cell (n : ℕ) (v : Vertex n) : IsConnected (cell n v) := by
  have h := connected_cluster (s := {v}) ((net n).linked_singleton v) (singleton_nonempty _)
  unfold cluster at h
  rwa [biUnion_singleton] at h

/-- The closed cover of the Menger curve by the dual boxes at a given level. -/
def boxes (n : ℕ) : Cover MengerCurve (net n) where
  cell := cell n
  closed v := closed_box n v.val
  connected := connected_cell n
  covers := boxes_cover n
  nerve := Iff.rfl
  orderTwo := cell_order
  contact := contact_points

/-- A finer level refines a coarser level by grouping along successive parent maps. -/
theorem later {m n : ℕ} (h : n ≤ m) :
    ∃ f : Vertex m → Vertex n, (boxes m).Refines (boxes n) f := by
  induction m, h using Nat.le_induction with
  | base => exact ⟨id, (boxes n).refines_self⟩
  | succ m _ ih =>
    obtain ⟨f, hf⟩ := ih
    have hr : (boxes (m + 1)).Refines (boxes m) parent := cell_children
    exact ⟨_, hr.trans hf⟩

/-- The dual boxes resolve the Menger curve with disjoint bridges. -/
def resolution : Resolution MengerCurve where
  graph := net
  cover := boxes
  refine := by
    intro n ε hε
    obtain ⟨k, hk⟩ := mesh_small hε
    obtain ⟨f, hf⟩ := later (le_max_left n k)
    exact ⟨_, f, hf, fun _ _ hx _ hy ↦
      (box_dist hx hy).trans (hk _ (le_max_right n k)).le⟩
  bridges _ _ := bridges

/-- Every closed subset of the Menger universal curve is the fixed-point set of a
self-homeomorphism whose square is the identity. -/
theorem exists_involution {A : Set MengerCurve} (hA : IsClosed A) :
    ∃ h : MengerCurve ≃ₜ MengerCurve, Involutive h ∧ {x | h x = x} = A := by
  have : ConnectedSpace MengerCurve := { toNonempty := inferInstance }
  exact resolution.exists_involution hA

end TopologyByExample.MengerCells
