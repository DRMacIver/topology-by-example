/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphBipartite
public import Mathlib.Basic.Finite.Prod

/-!
# A bipartite graph testing strong developments

A demand consists of a point and a neighbourhood index. A proposed
member of a cover conflicts with it if it meets a prescribed smaller
neighbourhood but extends outside the demanded one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs

open Set Topology TopologicalSpace

/-- Decreasing local bases and a closed neighbourhood inside every member. -/
structure Bases (X : Type) [TopologicalSpace X] where
  /-- Open neighbourhoods. -/
  U : X → ℕ → Set X
  /-- Each sequence is decreasing. -/
  anti (x : X) : Antitone (U x)
  /-- The sets are open neighbourhoods. -/
  at_point (x : X) (n : ℕ) : x ∈ U x n ∧ IsOpen (U x n)
  /-- Basis property. -/
  basis (x : X) (W : Set X) : W ∈ 𝓝 x → ∃ n, U x n ⊆ W
  /-- The closed neighbourhoods. -/
  K : X × ℕ → Set X
  /-- Each closed neighbourhood is contained in the corresponding open one. -/
  closed (d : X × ℕ) : K d ∈ 𝓝 d.1 ∧ IsClosed (K d) ∧ K d ⊆ U d.1 d.2

namespace Bases

variable {X : Type} [TopologicalSpace X] (B : Bases X)

theorem exists_bases (X : Type) [TopologicalSpace X] [RegularSpace X]
    [FirstCountableTopology X] : Nonempty (Bases X) := by
  choose U hu hb using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  choose K hk hK using fun d : X × ℕ ↦
    exists_mem_nhds_isClosed_subset ((hu d.1 d.2).2.mem_nhds (hu d.1 d.2).1)
  refine ⟨⟨U, fun x ↦ (hb x).antitone, hu, ?_, K, fun d ↦ ⟨hk d, hK d⟩⟩⟩
  intro x W hw
  obtain ⟨n, _, hn⟩ := (hb x).toHasBasis.mem_iff.mp hw
  exact ⟨n, hn⟩

/-- A neighbourhood of the demanding point that a late cover member may meet
only if it stays inside the demanded set. -/
def inner (d : X × ℕ) (s : ℕ) : Set X := B.K d ∩ B.U d.1 s

theorem inner_nhds (d : X × ℕ) (s : ℕ) : B.inner d s ∈ 𝓝 d.1 :=
  Filter.inter_mem (B.closed d).1 ((B.at_point d.1 s).2.mem_nhds (B.at_point d.1 s).1)

/-- A conflict with the demand d at level s and the cover index r at depth k. -/
def Conflict (d r : X × ℕ) (s k : ℕ) : Prop :=
  s ≤ r.2 ∧ (B.inner d s ∩ B.U r.1 k).Nonempty ∧
    (B.U r.1 k \ B.U d.1 d.2).Nonempty

private theorem eventually_clear (d r : X × ℕ) :
    ∃ m, ∀ s k, B.Conflict d r s k → k < m := by
  by_cases h : r.1 ∈ B.U d.1 d.2
  · obtain ⟨m, hm⟩ := B.basis _ _ ((B.at_point d.1 d.2).2.mem_nhds h)
    refine ⟨m, fun _ k he ↦ lt_of_not_ge fun hk ↦ ?_⟩
    obtain ⟨p, hp, hp'⟩ := he.2.2
    exact hp' (hm (B.anti _ hk hp))
  have h' : r.1 ∈ (B.K d)ᶜ := fun hp ↦ h ((B.closed d).2.2 hp)
  obtain ⟨m, hm⟩ := B.basis _ _ ((B.closed d).2.1.isOpen_compl.mem_nhds h')
  refine ⟨m, fun _ k he ↦ lt_of_not_ge fun hk ↦ ?_⟩
  obtain ⟨p, ⟨hp, _⟩, hp'⟩ := he.2.1
  exact hm (B.anti _ hk hp') hp

/-- Each block of the conflict matrix is finite by regularity. -/
def matrix : Matrix (X × ℕ) (X × ℕ) where
  rel := B.Conflict
  finite d r := by
    obtain ⟨m, hm⟩ := B.eventually_clear d r
    refine ((finite_lt_nat (r.2 + 1)).prod (finite_lt_nat m)).subset ?_
    exact fun p hp ↦ ⟨Nat.lt_succ_of_le hp.1, hm p.1 p.2 hp⟩

end Bases

end TopologyByExample.MooreGraphs
