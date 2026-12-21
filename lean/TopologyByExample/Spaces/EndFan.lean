/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.NhdsKer
public import Mathlib.Data.Int.Basic

/-!
# An infinite tree with one end and countably many branches at each vertex

Open sets containing a vertex must also contain its incident edges.
The extra point has neighbourhoods containing all sufficiently high levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.EndFan

/-- The spine, its pendant edges and their endpoints, and the positive end. -/
inductive Space
  | v (n : ℤ)
  | e (n : ℤ)
  | w (n : ℤ) (k : ℕ)
  | s (n : ℤ) (k : ℕ)
  | tip

open Space

instance : Nonempty Space := ⟨tip⟩

/-- All points forced by a single point. -/
def near : Space → Set Space
  | v n => {v n, e (n - 1), e n} ∪ range (s n)
  | w n k => {w n k, s n k}
  | z => {z}

/-- The tail starting at a vertex includes the incoming spine edge. -/
def tail (m : ℤ) : Set Space := {z | match z with
  | v n | w n _ | s n _ => m ≤ n
  | e n => m ≤ n + 1
  | tip => True}

@[simp] theorem mem_near (z : Space) : z ∈ near z := by cases z <;> simp [near]

@[simp] theorem tip_tail (n : ℤ) : tip ∈ tail n := trivial

theorem tail_mono {m n : ℤ} (h : m ≤ n) : tail n ⊆ tail m := by
  rintro (_ | _ | _ | _ | _) hx <;> first | exact h.trans hx | trivial

instance : TopologicalSpace Space where
  IsOpen U := (∀ x ∈ U, near x ⊆ U) ∧ (tip ∈ U → ∃ n, tail n ⊆ U)
  isOpen_univ := ⟨fun x _ ↦ subset_univ _, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨fun x h ↦ subset_inter (hu.1 x h.1) (hv.1 x h.2), fun h ↦ ?_⟩
    obtain ⟨m, hm⟩ := hu.2 h.1
    obtain ⟨n, hn⟩ := hv.2 h.2
    exact ⟨max m n, subset_inter ((tail_mono (le_max_left _ _)).trans hm)
      ((tail_mono (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion _ hs := by
    constructor
    · rintro x ⟨U, hu, hx⟩
      exact ((hs U hu).1 x hx).trans (subset_sUnion_of_mem hu)
    rintro ⟨U, hu, h⟩
    obtain ⟨n, hn⟩ := (hs U hu).2 h
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

theorem near_open {z : Space} (hz : z ≠ tip) : IsOpen (near z) := by
  constructor
  · intro y hy u hu
    cases z <;> cases y <;> simp_all [near]
  · cases z <;> simp_all [near]

theorem tail_open (n : ℤ) : IsOpen (tail n) := by
  refine ⟨?_, fun _ ↦ ⟨n, subset_rfl⟩⟩
  intro x hx y hy
  cases x <;> cases y <;> simp_all [near, tail]
  omega

theorem near_sub {z : Space} {U : Set Space} (ho : IsOpen U) (hz : z ∈ U) : near z ⊆ U :=
  ho.1 z hz

end TopologyByExample.EndFan
