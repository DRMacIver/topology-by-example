/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Advance
import Mathlib.Tactic.TypeStar

/-!
# Two disjoint crossings by alternating detours

A label is reached when it lies inside the span of the last detour
with enough room on both sides. At a new label use a wide detour
across it. A position reaching the left contact either reaches the
new label already or can be extended.

This is the buffered interval argument of Albrechtsen, Huynh, Jacobs,
Knappe and Wollan, A Menger-type theorem for two induced paths, §2,
applied to the components of the complement of a closed chain.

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

theorem Position.terminal {c : Chain d} {a b e : ℕ} {L R : Set X}
    (p : c.Position a b e L R) (hb : b = c.stop) : d.Split := by
  have hstop : c.last + 10 = b := hb.symm
  have hl := p.last.resolve_right fun h ↦ by have := h.1.2; omega
  obtain ⟨x, hx, hx'⟩ := p.touch
  have ht : (R ∩ c.band e c.last).Nonempty := ⟨x, hx, c.band_left _ _ hx'⟩
  obtain ⟨y, hy, hy'⟩ := c.goal
  obtain ⟨z, hz, hz'⟩ := p.right.start
  have hr : d.Arm (R ∪ c.band e c.last) :=
    ⟨p.right.closed.union (c.band_closed _ _),
      p.right.connected.union ht (c.band_connected p.earlier c.last_ordinary),
      union_subset p.right.sub (c.band_sub _ _), z, Or.inl hz, hz'⟩
  refine ⟨L, _, p.left, hr, hl.2, ⟨y, Or.inr (c.band_right _ _ hy), hy'⟩,
    p.disjoint.union_right ?_⟩
  refine disjoint_left.mpr fun w hw hm ↦ ?_
  obtain ⟨k, hk, hwk⟩ := mem_iUnion₂.mp hm
  have := p.left_labels k (c.ordinary_between p.earlier c.last_ordinary hk) ⟨w, hw, hwk⟩
  have hkl := mem_uIcc.mp hk
  have := p.before
  have := p.earlier.2
  omega

variable [LocallyConnectedSpace X]

/-- A pair of partial connections can be made to straddle each ordinary label. -/
theorem good (h : Hereditary X) {z : ℕ} (hz : c.Ordinary z) : c.Good z := by
  induction z using Nat.strong_induction_on with
  | ind z ih =>
    obtain ⟨i, j, K, hi, hj, hk⟩ := c.detour h hz
    rcases hk.first with h₁ | h₁
    · obtain rfl := h₁.1
      exact c.begin_detour hz hj hk
    obtain ⟨a, b, e, L, R, p, ha, hb, he⟩ := ih i (by omega) h₁.1
    rcases le_or_gt (z + 4) b with g | g
    · exact ⟨a, b, e, L, R, p, by omega, g, by omega⟩
    have ps := p.advance h₁.1 ha hb he (by omega : b + 7 ≤ j) hk
    exact ⟨_, _, _, _, _, ps, by omega, by omega, g⟩

include c in
/-- A shortest chain admits a pair of disjoint closed crossings. -/
theorem split (h : Hereditary X) : d.Split := by
  obtain ⟨_, b, _, _, _, hp, -, hb, -⟩ := c.good h c.last_ordinary
  exact hp.terminal ((hp.last.resolve_right fun he ↦ by have := he.1.2; omega).1)

end Chain

/-- A domain with no local cut points has two disjoint closed connected
sets each meeting both ends. -/
theorem split [LocallyConnectedSpace X] (d : Domain X)
    (h : Hereditary X) (hn : NoLocalCuts X) : d.Split := by
  obtain ⟨c⟩ := exists_chain d hn
  exact c.split h

end Domain

end TopologyByExample.HlcDimension
