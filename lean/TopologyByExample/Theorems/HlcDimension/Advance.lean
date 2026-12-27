/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Positions
import Mathlib.Tactic.TypeStar

/-!
# Extending one of two disjoint connections

Continue the earlier arm from its last link to the next detour along
the chain. The new detour ends beyond all previously used components.
Its only possible contacts with the leading arm would be at the two
attachment links, both of which are clear.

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

namespace Position

variable {c} (p : c.Position a b e L R)

include p

private theorem clear (hk : c.Ordinary i) (hm : a + 4 ≤ i)
    (hn : i + 4 ≤ b) (he : e < i + 4) : Disjoint L (c.piece i) := by
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  have := p.left_labels i hk ⟨x, hx, hy⟩
  omega

private theorem past (hk : c.Ordinary j) (hm : b + 7 ≤ j) :
    Disjoint L (c.piece j) := by
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  have := p.left_labels j hk ⟨x, hx, hy⟩
  have := p.before
  have := p.after
  omega

private theorem along (hi : c.Ordinary i) (hm : a + 4 ≤ i)
    (hn : i + 4 ≤ b) (he : e < i + 4) : Disjoint L (c.band e i) := by
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  obtain ⟨k, hk, hk'⟩ := mem_iUnion₂.mp hy
  have hko := c.ordinary_between p.earlier hi hk
  have := mem_uIcc.mp hk
  have := p.before
  have := p.after
  exact disjoint_left.mp (p.clear hko (by omega) (by omega) (by omega)) hx hk'

private theorem bypasses (hm : a + 4 ≤ i) (hn : i + 4 ≤ b)
    (he : e < i + 4) (hj : b + 7 ≤ j) (h : c.Detour i j K) : Disjoint L K := by
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  by_cases hs : x ∈ c.strip
  · rcases h.on_chain x hy hs with hl | hr
    · exact disjoint_left.mp (p.clear hl.1 hm hn he) hx hl.2
    · exact disjoint_left.mp (p.past hr.1 hj) hx hr.2
  · have ho : x ∈ c.outside := ⟨h.sub hy, hs⟩
    have := p.left_bound x hx ho j (h.reaches x hy ho)
    omega

private theorem labels (hi : c.Ordinary i) (h : c.Detour i j K) (k : ℕ) (hk : c.Ordinary k)
    (ht : ((R ∪ c.band e i ∪ K) ∩ c.piece k).Nonempty) :
    k ≤ i + 1 ∨ k + 6 ≤ b ∨ (j ≤ k + 1 ∧ k ≤ j + 1) := by
  have := p.after
  obtain ⟨x, (hr | hw) | hl, hx⟩ := ht
  · have := p.right_labels k hk ⟨x, hr, hx⟩
    omega
  · obtain ⟨m, hm, hxm⟩ := mem_iUnion₂.mp hw
    have := c.close_labels hk (c.ordinary_between p.earlier hi hm) ⟨x, hx, hxm⟩
    have := mem_uIcc.mp hm
    omega
  · have := h.contacts hk ⟨x, hl, hx⟩
    omega

/-- Switch the two arms after extending the earlier one. -/
theorem advance (hi : c.Ordinary i) (hm : a + 4 ≤ i) (hn : i + 4 ≤ b)
    (he : e < i + 4) (hj : b + 7 ≤ j) (h : c.Detour i j K) :
    c.Position i j b (R ∪ c.band e i ∪ K) L := by
  have hstop : j ≤ c.stop := by
    rcases h.last with h' | h'
    · exact h'.1.le
    exact h'.1.2.trans (Nat.add_le_add_left (by decide : 10 ≤ 20) c.n)
  have hl := p.last.resolve_left (fun e' ↦ by have := e'.1; omega)
  have h₀ := h.first.resolve_left (fun e' ↦ by have := hi.1; have := e'.1; omega)
  have hr : IsConnected (R ∪ c.band e i) := by
    obtain ⟨x, hx, hx'⟩ := p.touch
    exact p.right.connected.union ⟨x, hx, c.band_left _ _ hx'⟩
      (c.band_connected p.earlier hi)
  have ht : ((R ∪ c.band e i ∪ K) ∩ d.start).Nonempty := by
    obtain ⟨x, hx, hx'⟩ := p.right.start
    exact ⟨x, Or.inl (Or.inl hx), hx'⟩
  have hs := union_subset (union_subset p.right.sub (c.band_sub e i)) h.sub
  refine ⟨⟨(p.right.closed.union (c.band_closed e i)).union h.closed, ?_, hs, ht⟩,
    p.left, ?_, ?_, hl.1, hl.2, hn, hj, p.labels hi h, ?_, ?_, p.left_bound.mono (by omega)⟩
  · obtain ⟨x, hx, hx'⟩ := h₀.2
    exact hr.union ⟨x, Or.inr (c.band_right _ _ hx'), hx⟩ h.connected
  · exact ((p.disjoint.union_right (p.along hi hm hn he)).union_right
      (p.bypasses hm hn he hj h)).symm
  · have join {U : Set X} (ht' : (K ∩ U).Nonempty) :
        ((R ∪ c.band e i ∪ K) ∩ U).Nonempty := by
      obtain ⟨x, hx, hx'⟩ := ht'
      exact ⟨x, Or.inr hx, hx'⟩
    exact h.last.imp (fun hz ↦ ⟨hz.1, join hz.2⟩) (fun hz ↦ ⟨hz.1, join hz.2⟩)
  · intro k hk ht'
    have := p.left_labels k hk ht'
    have := p.after
    have := p.before
    omega
  · exact ((p.right_bound.mono (by omega : b ≤ j)).union
      (c.bounded_strip (c.band_sub_strip p.earlier hi))).union h.bound

end Position

end Chain

end Domain

end TopologyByExample.HlcDimension
