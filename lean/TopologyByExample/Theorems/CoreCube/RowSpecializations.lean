/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.RowComponent
public import Mathlib.Topology.Connected.Clopen

/-!
# Excluding clopen copies of labelled rows

The tail beyond the branch has no closed point. Thus an attachment
in which every point has a closed specialization cannot contain such
a summand, even if infinite specialization chains occur. Preconnected
uncountable spaces also exclude such a summand.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.CoreCube.RowComponent

variable {X : Type} [TopologicalSpace X] {k : ℕ}

/-- The open initial segments force exactly the prescribed order. -/
theorem specializes_iff (R : RowComponent X k) (i j : Option ℕ) :
    R.point i ⤳ R.point j ↔ Below k i j := by
  refine ⟨fun h ↦ ?_, R.spec i j⟩
  have ho := R.open_lower {l | Below k l j} (fun _ _ hl hm ↦ hl.trans hm)
  exact (R.point.injective.mem_set_image).mp
    (h.mem_open ho (mem_image_of_mem _ (Below.refl j)))

/-- The hypothesis forbidding infinite strict specialization chains
rules out every clopen row component. -/
theorem isEmpty_of_no_chain
    (h : ¬ ∃ y : ℕ → X, ∀ n, y n ⤳ y (n + 1) ∧ y n ≠ y (n + 1)) (k : ℕ) :
    IsEmpty (RowComponent X k) := by
  refine ⟨fun R ↦ h ⟨fun n ↦ R.point (some n), fun n ↦ ⟨R.spec _ _ (Nat.le_succ n), ?_⟩⟩⟩
  exact fun he ↦ n.succ_ne_self (Option.some.inj (R.point.injective he)).symm

/-- Existence of closed specializations suffices, even for attachments
in which some points start infinite strict chains. -/
theorem isEmpty_of_closed_specialization
    (h : ∀ x : X, ∃ y : X, x ⤳ y ∧ IsClosed ({y} : Set X)) (k : ℕ) :
    IsEmpty (RowComponent X k) := by
  refine ⟨fun R ↦ ?_⟩
  obtain ⟨y, hy, hc⟩ := h (R.point (some (k + 1)))
  obtain ⟨i, rfl⟩ := hy.mem_closed R.closed (mem_range_self _)
  cases i with
  | none => exact (Nat.lt_succ_self k).not_ge ((R.specializes_iff _ _).mp hy)
  | some m =>
    have hs := R.spec (some m) (some (m + 1)) (Nat.le_succ m)
    have he := mem_singleton_iff.mp (hs.mem_closed hc (mem_singleton _))
    exact m.succ_ne_self (Option.some.inj (R.point.injective he))

/-- An uncountable preconnected attachment cannot be a single row. -/
theorem isEmpty_of_preconnected [PreconnectedSpace X] [Uncountable X] (k : ℕ) :
    IsEmpty (RowComponent X k) := by
  refine ⟨fun R ↦ ?_⟩
  have he := R.isClopen.eq_univ (range_nonempty R.point)
  exact Set.not_countable_univ (he ▸ countable_range R.point)

end TopologyByExample.CoreCube.RowComponent
