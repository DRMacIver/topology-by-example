/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Traversal
import Mathlib.Tactic.Tauto

/-!
# Recovering vertex colours by parity

Suppose the two ranks on an edge determine its arm. For each arm, switch a bit
whenever the line crosses a pair of ranks carrying this arm. Along an edge this
switches exactly when the indicator for being on the arm switches. Hence the
bit and the indicator agree either everywhere or nowhere on the component.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

/-- A line assignment preserving edges, for which the unordered pair of
ranks on any edge determines its arm. -/
structure PairRanks (F : T → T) where
  /-- Rank assigned to each vertex in the distinguished component. -/
  r : T → ℕ
  step : ∀ {x y}, Reach F x → Edge F x y → Neighbor (r x) (r y)
  same : ∀ {x y z v i}, Reach F x → Reach F z → Edge F x y → Edge F z v →
    min (r x) (r y) = min (r z) (r v) → Outer (F y) i → Outer (F v) i

namespace PairRanks

variable {F : T → T} {x y : T} {i : Arm} (P : PairRanks F)

private def boundary (i : Arm) (k : ℕ) : Prop :=
  ∃ x y, Reach F x ∧ Edge F x y ∧ min (P.r x) (P.r y) = k ∧ Outer (F y) i

private theorem boundary_iff (hx : Reach F x) (he : Edge F x y) (i : Arm) :
    P.boundary i (min (P.r x) (P.r y)) ↔ Outer (F y) i := by
  constructor
  · rintro ⟨z, v, hz, hv, hm, hi⟩
    exact P.same hz hx hv he hm hi
  · exact fun hi ↦ ⟨_, _, hx, he, rfl, hi⟩

private def toggle (i : Arm) : ℕ → Prop
  | 0 => False
  | k + 1 => toggle i k ↔ ¬ P.boundary i k

private def agreement (i : Arm) (x : T) : Prop := P.toggle i (P.r x) ↔ Outer (F x) i

private theorem agreement_step (hx : Reach F x) (he : Edge F x y) (i : Arm) :
    P.agreement i x ↔ P.agreement i y := by
  have hn : ¬ Outer (F x) i := fun h ↦ h.ne_origin he.hub
  have h := P.boundary_iff hx he i
  unfold agreement
  rcases P.step hx he with h' | h'
  · rw [min_eq_left (by omega)] at h
    rw [← h', toggle, h]
    tauto
  · rw [min_eq_right (by omega)] at h
    rw [← h', toggle, h]
    tauto

private theorem agreement_link (h : Linked F x y) (hx : Reach F x) (i : Arm) :
    P.agreement i x ↔ P.agreement i y := by
  induction h with
  | rel x y h => exact P.agreement_step hx h i
  | refl => exact Iff.rfl
  | symm x y h ih => exact (ih (hx.linked (.symm _ _ h))).symm
  | trans x y z h h' ih ih' => exact (ih hx).trans (ih' (hx.linked h))

theorem respect (hx : Reach F x) (hy : Reach F y) (he : P.r x = P.r y) (hi : Outer (F x) i) :
    Outer (F y) i := by
  have h := P.agreement_link (.trans _ _ _ (.symm _ _ hx) hy) hx i
  unfold agreement at h
  rw [he] at h
  tauto

end PairRanks

end TopologyByExample.Hoehn
