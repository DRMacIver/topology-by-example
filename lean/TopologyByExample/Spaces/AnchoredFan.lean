/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.DenseSets
public import Mathlib.Tactic.DeriveCountable
public import Mathlib.Topology.AlexandrovDiscrete

/-!
# The anchored fan

Two points share a sequence of isolated neighbours. One sees all the
isolated points in every neighbourhood. The other requires the first
point and a tail of the sequence. The first point supplies a path to
the second vertex, whose neighbourhoods have no least member.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.AnchoredFan

/-- The isolated points and the two vertices of the anchored fan. -/
inductive Space
  /-- An isolated point. -/
  | d (n : ℕ)
  /-- The vertex requiring all isolated points. -/
  | r
  /-- The vertex requiring the first isolated point and a tail. -/
  | q
  deriving Countable

open Space

instance : Nontrivial Space := ⟨r, q, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := (r ∈ U → ∀ n, d n ∈ U) ∧
    (q ∈ U → d 0 ∈ U ∧ ∃ k, ∀ n ≥ k, d n ∈ U)
  isOpen_univ := ⟨fun _ _ ↦ trivial, fun _ ↦ ⟨trivial, 0, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun h n ↦ ⟨hu.1 h.1 n, hv.1 h.2 n⟩, fun h ↦ ?_⟩
    obtain ⟨hu₀, i, hi⟩ := hu.2 h.1
    obtain ⟨hv₀, j, hj⟩ := hv.2 h.2
    exact ⟨⟨hu₀, hv₀⟩, max i j, fun n hn ↦
      ⟨hi n (le_of_max_le_left hn), hj n (le_of_max_le_right hn)⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨U, hu, hr⟩ n
      exact ⟨U, hu, (hs U hu).1 hr n⟩
    rintro ⟨U, hu, hq⟩
    obtain ⟨hu₀, k, hk⟩ := (hs U hu).2 hq
    exact ⟨⟨U, hu, hu₀⟩, k, fun n hn ↦ ⟨U, hu, hk n hn⟩⟩

/-- Every isolated point joins the first vertex, and the anchor joins the second. -/
theorem path_connected : PathPreconnectedSpace Space := by
  have toR (n : ℕ) : Joined (d n) r := by
    have h : d n ⤳ r := specializes_iff_forall_open.mpr fun _ hu hr ↦ hu.1 hr n
    exact (h.joinedIn (F := univ) (mem_univ _) (mem_univ _)).joined
  have all (x : Space) : Joined x r := by
    cases x with
    | d n => exact toR n
    | r => exact .refl _
    | q =>
      have h : d 0 ⤳ q := specializes_iff_forall_open.mpr fun _ hu hq ↦ (hu.2 hq).1
      exact (h.joinedIn (F := univ) (mem_univ _) (mem_univ _)).joined.symm.trans (toR 0)
  exact ⟨fun x y ↦ (all x).trans (all y).symm⟩

/-- A dense set contains every isolated point and hence satisfies both open set conditions. -/
theorem submaximal : SubmaximalSpace Space := by
  intro U hu
  have hd (n : ℕ) : d n ∈ U := by
    apply hu.mem_of_isOpen_singleton
    constructor <;> intro h <;> cases h
  exact ⟨fun _ ↦ hd, fun _ ↦ ⟨hd 0, 0, fun n _ ↦ hd n⟩⟩

private def tail (k : ℕ) : Set Space :=
  {x | x = q ∨ x = d 0 ∨ ∃ n ≥ k, x = d n}

private theorem isOpen_tail (k : ℕ) : IsOpen (tail k) := by
  refine ⟨?_, fun _ ↦ ⟨Or.inr (Or.inl rfl), k, fun n hn ↦ Or.inr (Or.inr ⟨n, hn, rfl⟩)⟩⟩
  rintro (h | h | ⟨_, _, h⟩) <;> cases h

/-- Intersecting the basic neighbourhoods of the second vertex loses every positive index. -/
theorem not_alexandrov : ¬ AlexandrovDiscrete Space := by
  intro h
  have ho : IsOpen (⋂ k, tail k) := isOpen_iInter isOpen_tail
  obtain ⟨k, hk⟩ := (ho.2 (mem_iInter.mpr fun _ ↦ Or.inl rfl)).2
  have hx := mem_iInter.mp (hk (k + 1) (Nat.le_succ k)) (k + 2)
  rcases hx with he | he | ⟨n, hn, he⟩
  · cases he
  · cases he
  exact Nat.not_succ_le_self _ ((d.inj he).symm ▸ hn)

end TopologyByExample.AnchoredFan
