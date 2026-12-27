/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointBlocks
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Simulating late replies by blocks of the original play

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

variable {X : Type} [TopologicalSpace X]

/-- After the nth point it suffices to forbid the first n+1 bounds
at that point to ensure finite visits to every compact set. -/
def Bounds.Late (B : Bounds X) : Prop :=
  ∀ p : ℕ → X, (∀ n i : ℕ, i ≤ n → ∀ m > n, p m ∉ B.atPoint i (p n)) →
    ∀ K : Set X, IsCompact K → (p ⁻¹' K).Finite

namespace Blocks

variable {s : Strategy X}

/-- Late visits to a fixed compact set can be used for all the
designated moves of a play against the bounded-memory strategy. -/
theorem late (d : Blocks s) (hw : s.Wins) : d.toBounds.Late := by
  intro p hp K hk
  by_contra hn
  have hu (n : ℕ) : ∃ m ≥ n, p m ∈ K := by
    by_contra! h
    exact hn ((finite_Iio n).subset fun m hm ↦ lt_of_not_ge fun hl ↦ h m hl hm)
  let A := {h : List X // d.state h ∧ ∃ n, ∀ m ≥ n, p m ∉ s.spent h}
  let a : A := ⟨[], d.start, 1, fun m hm hx ↦ hp 0 0 le_rfl m hm (d.covers _ _ hx)⟩
  apply hw.no_visits hk a Subtype.val (fun b ↦ d.legal b.val b.property.1)
  intro b
  obtain ⟨n, hn⟩ := b.property.2
  obtain ⟨i, hi⟩ := d.step b.val b.property.1
  obtain ⟨m, hm, hk⟩ := hu (max n i)
  obtain ⟨hnm, him⟩ := max_le_iff.mp hm
  obtain ⟨l, hl, he, hs⟩ := hi (p m) (hn m hnm)
  refine ⟨_, hk, ⟨l, hl, m + 1, ?_⟩, he⟩
  intro r hr hx
  exact (hs hx).elim (hn r (by omega)) (hp m i him r hr)

end Blocks

end TopologyByExample.CompactPoint
