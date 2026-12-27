/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceBasic
public import Mathlib.Data.Nat.Pairing

/-!
# Traces sampled along a dense sequence

Repeating every term infinitely often gives unbounded integer traces
on every nonempty basic open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Filter TopologicalSpace

variable {X : Type} [TopologicalSpace X] {B : Set (Set X)} {u : ℕ → X}

/-- Repeat every term of the sequence. -/
def repeated (u : ℕ → X) (n : ℕ) : X :=
  u (Nat.unpair n).1

/-- Sample each basic open set along the repeated dense sequence. -/
def sampled (hb : IsTopologicalBasis B) (hu : DenseRange u) : MooreTraces.Data X where
  base := B
  basis := hb
  trace i := repeated u ⁻¹' i.val
  valid := by
    constructor
    · intro i hi m
      have hd : Dense (range u) := hu
      obtain ⟨_, ⟨k, rfl⟩, hk⟩ := hd.exists_mem_open (hb.isOpen i.property) hi
      exact ⟨Nat.pair k m, Nat.right_le_pair _ _, by simpa [repeated] using hk⟩
    · intro i j hij
      exact Eventually.of_forall fun _ hi hj ↦ disjoint_left.mp hij hi hj
    intro T _ i hs
    refine Eventually.of_forall fun n hn ↦ ?_
    obtain ⟨j, hj, hp⟩ := mem_iUnion₂.mp (hs hn)
    exact ⟨j, hj, hp⟩

end TopologyByExample.EscapingTraces
