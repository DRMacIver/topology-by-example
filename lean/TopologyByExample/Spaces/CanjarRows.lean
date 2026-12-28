/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarPowers
public import TopologyByExample.Theorems.MengerTree
import Mathlib.Order.Filter.Curry
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# A free non-Menger ultrafilter in ZFC

Write the naturals as a grid. A free ultrafilter containing the sets
cofinite on all but finitely many rows admits a simple sequence of open
covers for which every finite selection misses a point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open CoverGames ReznichenkoUltrafilter MengerMore

/-- The ultrafilter contains every set cofinite on cofinitely many rows. -/
def RowLarge (p : Ultrafilter ℕ) : Prop :=
  ∀ s : Set ℕ, (∀ᶠ i in atTop, ∀ᶠ j in atTop, Nat.pair i j ∈ s) → s ∈ p

/-- A row-large ultrafilter exists without any extra hypothesis. -/
theorem exists_rowLarge : ∃ p : Ultrafilter ℕ, RowLarge p := by
  let F := Filter.map Nat.pairEquiv ((atTop : Filter ℕ).curry atTop)
  have : F.NeBot := by
    constructor
    intro he
    have h : (∅ : Set ℕ) ∈ F := by rw [he]; simp
    change ∀ᶠ i in (atTop : Filter ℕ), ∀ᶠ j in (atTop : Filter ℕ),
      Nat.pair i j ∈ (∅ : Set ℕ) at h
    obtain ⟨i, hi⟩ := h.exists
    obtain ⟨j, hj⟩ := hi.exists
    exact hj
  exact ⟨Ultrafilter.of F, fun _ hs ↦ Ultrafilter.of_le F hs⟩

variable {p : Ultrafilter ℕ}

/-- Cofinite sets in the grid belong to a row-large ultrafilter. -/
theorem RowLarge.free (hp : RowLarge p) : p.toFilter ≤ cofinite := by
  rw [Nat.cofinite_eq_atTop]
  intro s hs
  obtain ⟨m, hm⟩ := mem_atTop_sets.mp hs
  exact hp _ (Eventually.of_forall fun i ↦ (eventually_ge_atTop m).mono fun j hj ↦
    hm _ (hj.trans (Nat.right_le_pair i j)))

private def window (hp : RowLarge p) (n : ℕ) : Sweep (Space p) where
  sets m := ⋃ i ≥ n, ⋃ j ≤ m, coordinate p (Nat.pair i j)
  opened _ := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦
    isOpen_iUnion fun _ ↦ (isClopen_coordinate p _).isOpen
  mono _ _ hab _ hx := by
    obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp hx
    obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨i, hi, mem_iUnion₂.mpr ⟨j, hj.trans hab, h⟩⟩
  full x := by
    have hm : {k : ℕ | n ≤ k.unpair.1} ∈ p.toFilter :=
      hp _ ((eventually_ge_atTop n).mono fun i hi ↦
        Eventually.of_forall fun j ↦ by simpa using hi)
    obtain ⟨k, hk, hx⟩ := Filter.nonempty_of_mem (inter_mem hm x.property)
    refine ⟨k.unpair.2, mem_iUnion₂.mpr ⟨_, hk, mem_iUnion₂.mpr ⟨_, le_rfl, ?_⟩⟩⟩
    rw [Nat.pair_unpair]
    exact hx

/-- The selected windows hit only finitely many positions in each fixed row. -/
theorem RowLarge.not_menger (hp : RowLarge p) : ¬Wins .point .fin .sequence (Space p) := by
  intro h
  obtain ⟨g, hg⟩ := bounded (window hp) h
  let s : Set ℕ := {k | ∀ n ≤ k.unpair.1, g n < k.unpair.2}
  have hs : s ∈ p := by
    apply hp
    apply Eventually.of_forall
    intro i
    obtain ⟨m, hm⟩ := ((finite_Iic i).image g).bddAbove
    refine (eventually_gt_atTop m).mono fun j hj ↦ ?_
    change ∀ n ≤ (Nat.pair i j).unpair.1, g n < (Nat.pair i j).unpair.2
    rw [Nat.unpair_pair]
    exact fun n hn ↦ (hm (mem_image_of_mem g hn)).trans_lt hj
  obtain ⟨x, hx⟩ := point hs
  obtain ⟨n, hn⟩ := hg x
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp hn
  obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp h
  have hk : Nat.pair i j ∈ ones x.val := h
  rw [hx] at hk
  change ∀ n ≤ (Nat.pair i j).unpair.1, g n < (Nat.pair i j).unpair.2 at hk
  rw [Nat.unpair_pair] at hk
  exact hj.not_gt (hk n hi)

end TopologyByExample.Canjar
