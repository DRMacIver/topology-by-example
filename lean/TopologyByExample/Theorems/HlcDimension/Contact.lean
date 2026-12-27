/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Blocks
public import TopologyByExample.Theorems.HlcDimension.Bands
public import TopologyByExample.Theorems.HlcDimension.Between
import Mathlib.Tactic.TypeStar

/-!
# Components bypassing a central block

A crossing missing the block at z gives a component in the complement
of the whole chain with contacts on both sides of the block. Each end
can also be reached directly instead of through a chain link.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

open Metric

variable {X : Type*} [MetricSpace X]

namespace Domain

variable {d : Domain X}

namespace Chain

variable (c : Chain d) {i j : ℕ}

/-- A left contact is a meeting with the first end or an attachment
in closure to an ordinary link. -/
def Left (H : Set X) (i : ℕ) : Prop :=
  (i = 0 ∧ (H ∩ d.start).Nonempty) ∨
    (c.Ordinary i ∧ (closure H ∩ c.piece i).Nonempty)

/-- A right contact is a meeting with the second end or an attachment
in closure to an ordinary link. -/
def Right (H : Set X) (j : ℕ) : Prop :=
  (j = c.stop ∧ (H ∩ d.goal).Nonempty) ∨
    (c.Ordinary j ∧ (closure H ∩ c.piece j).Nonempty)

theorem Right.le_stop {H : Set X} (h : c.Right H j) : j ≤ c.stop := by
  rcases h with h | h
  · exact h.1.le
  have := h.1.2
  unfold last at this
  unfold stop
  omega

variable [LocallyConnectedSpace X]

/-- A component outside the chain gives a detour with room to spare
on both sides of z. -/
theorem contacts (h : Hereditary X) {z : ℕ} (hz : c.Ordinary z) :
    ∃ x ∈ c.outside, ∃ i j, i + 10 ≤ z ∧ z + 10 ≤ j ∧
      c.Left (connectedComponentIn c.outside x) i ∧
      c.Right (connectedComponentIn c.outside x) j := by
  obtain ⟨V, hv, hav⟩ := c.bypass hz
  let A := c.portion (fun i ↦ i + 10 ≤ z)
  let B := c.portion (fun j ↦ z + 10 ≤ j)
  have hd : Disjoint A B := by
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    obtain ⟨i, hi, hi', hxi⟩ := c.mem_portion.mp hx
    obtain ⟨j, hj, hj', hxj⟩ := c.mem_portion.mp hy
    have := c.close_labels hj hi ⟨x, hxj, hxi⟩
    omega
  obtain ⟨p, hpv, hp⟩ := hv.start
  obtain ⟨q, hqv, hq⟩ := hv.goal
  have hp' : p ∈ V \ B := by
    refine ⟨hpv, fun e ↦ ?_⟩
    obtain ⟨i, hi, hi', hpi⟩ := c.mem_portion.mp e
    have := c.label_start hi ⟨p, hpi, hp⟩
    have := hz.1
    omega
  have hq' : q ∈ V \ A := by
    refine ⟨hqv, fun e ↦ ?_⟩
    obtain ⟨i, hi, hi', hqi⟩ := c.mem_portion.mp e
    have := c.label_goal hi ⟨q, hqi, hq⟩
    have := hz.2
    omega
  obtain ⟨H, -, hc, hs, ha, hb, h₁, h₂⟩ := h.between hv.isOpen hv.connected
    (c.portion_closed _) (c.portion_closed _) hd hp' hq'
  have he : H ⊆ c.outside := by
    intro y hy
    refine ⟨hv.sub (hs hy), fun e ↦ ?_⟩
    obtain ⟨k, hk, hyk⟩ := c.mem_strip.mp e
    by_cases h₁ : k + 10 ≤ z
    · exact disjoint_left.mp ha hy (c.mem_portion.mpr ⟨k, hk, h₁, hyk⟩)
    by_cases h₂ : z + 10 ≤ k
    · exact disjoint_left.mp hb hy (c.mem_portion.mpr ⟨k, hk, h₂, hyk⟩)
    exact disjoint_left.mp (hav k hk (by omega) (by omega)) (hs hy) hyk
  obtain ⟨x, hx⟩ := hc.1
  let W := connectedComponentIn c.outside x
  have hw : H ⊆ W := hc.2.subset_connectedComponentIn hx he
  have hl : ∃ i, i + 10 ≤ z ∧ c.Left W i := by
    rcases h₁ with h₁ | ⟨y, hy, hm⟩
    · exact ⟨0, hz.1, Or.inl ⟨rfl, p, hw h₁, hp⟩⟩
    obtain ⟨i, hi, hi', hyi⟩ := c.mem_portion.mp hm
    exact ⟨i, hi', Or.inr ⟨hi, y, closure_mono hw hy, hyi⟩⟩
  obtain ⟨i, hi, hl'⟩ := hl
  rcases h₂ with h₂ | ⟨y, hy, hm⟩
  · exact ⟨x, he hx, i, c.stop, hi, Nat.add_le_add_right hz.2 10,
      hl', Or.inl ⟨rfl, q, hw h₂, hq⟩⟩
  obtain ⟨j, hj, hj', hyj⟩ := c.mem_portion.mp hm
  exact ⟨x, he hx, i, j, hi, hj', hl', Or.inr ⟨hj, y, closure_mono hw hy, hyj⟩⟩

end Chain

end Domain

end TopologyByExample.HlcDimension
