/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Detour
import Mathlib.Tactic.TypeStar

/-!
# Two partial connections along a chain

One arm has just used a detour ending at b. The other still reaches
the earlier link e. A record of the possible contacts with the chain
and the maximal right ends of used components allows us to continue
with a distinct detour without retaining the whole list.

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

variable {a b e : ℕ} {K L R : Set X}

theorem Detour.contacts {c : Chain d} (h : c.Detour a b K) (hi : c.Ordinary i)
    (hm : (K ∩ c.piece i).Nonempty) : i ≤ a + 1 ∨ (b ≤ i + 1 ∧ i ≤ b + 1) := by
  obtain ⟨x, hx, he⟩ := hm
  rcases h.on_chain x hx (c.piece_sub_strip hi he) with hs | hs
  · exact Or.inl (c.close_labels hi hs.1 ⟨x, he, hs.2⟩)
  · exact Or.inr ⟨c.close_labels hs.1 hi ⟨x, hs.2, he⟩,
      c.close_labels hi hs.1 ⟨x, he, hs.2⟩⟩

theorem BoundedAt.mono {c : Chain d} (h : c.BoundedAt a L) (he : a ≤ b) : c.BoundedAt b L :=
  fun x hx ho k hk ↦ (h x hx ho k hk).trans he

theorem BoundedAt.union {c : Chain d} (h : c.BoundedAt b L) (g : c.BoundedAt b R) :
    c.BoundedAt b (L ∪ R) :=
  fun x hx ↦ hx.elim (h x) (g x)

theorem bounded_strip (hs : K ⊆ c.strip) : c.BoundedAt b K :=
  fun _ he ho ↦ (ho.2 (hs he)).elim

/-- A pair of partial connections and bounds on the links and components
that they have used. -/
structure Position (a b e : ℕ) (L R : Set X) : Prop where
  /-- The leading arm. -/
  left : d.Arm L
  /-- The other arm. -/
  right : d.Arm R
  /-- The two arms avoid one another. -/
  disjoint : Disjoint L R
  /-- The end of L is either the second end of the domain or a specified link. -/
  last : (b = c.stop ∧ (L ∩ d.goal).Nonempty) ∨
    (c.Ordinary b ∧ (L ∩ c.piece b).Nonempty)
  /-- The end of R is an ordinary link. -/
  earlier : c.Ordinary e
  /-- The link in question meets R. -/
  touch : (R ∩ c.piece e).Nonempty
  /-- Clearance before the earlier link. -/
  before : a + 4 ≤ e
  /-- Clearance after the earlier link. -/
  after : e + 7 ≤ b
  /-- The old parts of L avoid links close to e. -/
  left_labels : ∀ k, c.Ordinary k → (L ∩ c.piece k).Nonempty →
    k ≤ a + 1 ∨ k + 6 ≤ e ∨ (b ≤ k + 1 ∧ k ≤ b + 1)
  /-- R has no contact beyond the neighbor of e. -/
  right_labels : ∀ k, c.Ordinary k → (R ∩ c.piece k).Nonempty → k ≤ e + 1
  /-- Components used by L are bounded on the right. -/
  left_bound : c.BoundedAt b L
  /-- Components used by R are bounded on the right. -/
  right_bound : c.BoundedAt b R

/-- A connection that has crossed z with room to extend further. -/
def Good (z : ℕ) : Prop :=
  ∃ a b e L R, c.Position a b e L R ∧ a + 4 ≤ z ∧ z + 4 ≤ b ∧ e < z + 4

theorem begin_detour {z : ℕ} (hz : c.Ordinary z) (hb : z + 10 ≤ b)
    (h : c.Detour 0 b K) : c.Good z := by
  have hz' := hz.1
  have hp : (K ∩ d.start).Nonempty := h.first.elim And.right
    (fun e ↦ (show ¬c.Ordinary 0 from fun z ↦ by have := z.1; omega) e.1 |>.elim)
  have hg : c.Position 0 b 10 K (c.piece 10) := by
    refine ⟨⟨h.closed, h.connected, h.sub, hp⟩,
      ⟨(c.atIndex 10).closed, (c.atIndex 10).connected, (c.atIndex 10).sub, c.start⟩,
      ?_, h.last, c.first_ordinary, ?_, by decide, by omega, ?_, ?_, h.bound,
      c.bounded_strip (c.piece_sub_strip c.first_ordinary)⟩
    · refine disjoint_left.mpr fun x hx hx' ↦ ?_
      have := h.contacts c.first_ordinary ⟨x, hx, hx'⟩
      omega
    · exact ((c.atIndex 10).connected.1).mono fun _ he ↦ ⟨he, he⟩
    · intro k hk hm
      have := h.contacts hk hm
      omega
    · intro k hk hm
      exact c.close_labels hk c.first_ordinary (by rwa [inter_comm])
  exact ⟨_, _, _, _, _, hg, by omega, by omega, by omega⟩

end Chain

end Domain

end TopologyByExample.HlcDimension
