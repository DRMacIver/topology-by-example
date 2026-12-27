/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Chain
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Order.Interval.Set.UnorderedInterval
import Mathlib.Order.SuccPred.Nat
import Mathlib.Tactic.TypeStar

/-!
# Connected subchains and the open complement

A subchain can be traversed in either direction. The complement of
the full chain inside the region will supply the alternative connections.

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

/-- The union of all links with labels between i and j inclusive. -/
def band (i j : ℕ) : Set X := ⋃ k ∈ uIcc i j, c.piece k

theorem ordinary_between {k : ℕ} (hi : c.Ordinary i) (hj : c.Ordinary j)
    (hk : k ∈ uIcc i j) : c.Ordinary k :=
  uIcc_subset_Icc (show i ∈ Icc 10 c.last from hi) hj hk

theorem band_closed (i j : ℕ) : IsClosed (c.band i j) :=
  (finite_Icc _ _).isClosed_biUnion fun k _ ↦ (c.atIndex k).closed

theorem band_sub (i j : ℕ) : c.band i j ⊆ d.area :=
  iUnion_subset fun k ↦ iUnion_subset fun _ ↦ (c.atIndex k).sub

theorem band_left (i j : ℕ) : c.piece i ⊆ c.band i j :=
  subset_iUnion₂_of_subset i left_mem_uIcc Subset.rfl

theorem band_right (i j : ℕ) : c.piece j ⊆ c.band i j :=
  subset_iUnion₂_of_subset j right_mem_uIcc Subset.rfl

theorem band_connected (hi : c.Ordinary i) (hj : c.Ordinary j) :
    IsConnected (c.band i j) := by
  refine IsConnected.biUnion_of_chain ⟨i, left_mem_uIcc⟩ ordConnected_Icc
    (fun k _ ↦ (c.atIndex k).connected) ?_
  intro k hk hk'
  have h₁ := c.ordinary_between hi hj hk
  have h₂ := c.ordinary_between hi hj hk'
  exact c.adjacent h₁.1 h₂.2

/-- The whole closed chain. -/
def strip : Set X := c.band 10 c.last

/-- The open region remaining after removal of the chain. -/
def outside : Set X := d.area \ c.strip

theorem outside_open : IsOpen c.outside := d.area_open.sdiff (c.band_closed _ _)

theorem mem_strip {x : X} : x ∈ c.strip ↔ ∃ i, c.Ordinary i ∧ x ∈ c.piece i := by
  unfold strip band
  rw [uIcc_of_le c.last_ordinary.1]
  simp only [mem_iUnion, exists_prop, mem_Icc, Ordinary]

theorem piece_sub_strip (hi : c.Ordinary i) : c.piece i ⊆ c.strip :=
  fun _ hx ↦ c.mem_strip.mpr ⟨i, hi, hx⟩

theorem band_sub_strip (hi : c.Ordinary i) (hj : c.Ordinary j) :
    c.band i j ⊆ c.strip := by
  intro x hx
  obtain ⟨k, hk, hm⟩ := mem_iUnion₂.mp hx
  exact c.mem_strip.mpr ⟨k, c.ordinary_between hi hj hk, hm⟩

/-- A closed portion selected by a predicate on the finite label set. -/
def portion (p : ℕ → Prop) : Set X := ⋃ i ∈ {i | c.Ordinary i ∧ p i}, c.piece i

theorem portion_closed (p : ℕ → Prop) : IsClosed (c.portion p) := by
  have hf : {i | c.Ordinary i ∧ p i}.Finite :=
    (finite_Icc 10 c.last).subset fun _ hi ↦ hi.1
  exact hf.isClosed_biUnion fun i _ ↦ (c.atIndex i).closed

theorem mem_portion {x : X} {p : ℕ → Prop} :
    x ∈ c.portion p ↔ ∃ i, c.Ordinary i ∧ p i ∧ x ∈ c.piece i := by
  simp only [portion, mem_iUnion, exists_prop, mem_ofPred, and_assoc]

end Chain

end Domain

end TopologyByExample.HlcDimension
