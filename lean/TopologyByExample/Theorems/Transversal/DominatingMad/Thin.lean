/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.DominatingMad.Retain
import TopologyByExample.Theorems.SparseTwin010
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Order.Interval.Set.Infinite

/-!
# Defeating finite unions of earlier members

A finite union meets every sufficiently late input row in a finite set.
It suffices to exceed each such bound infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.DominatingMad

open CardinalCharacteristics
open Cardinal hiding univ

variable {X : Type}

/-- The finite subfamilies to take into account at a stage. -/
abbrev Parts (F : Set (Set X)) := {C : Finset (Set X) // (C : Set (Set X)) ⊆ F}

/-- The finite subfamilies still number less than 𝔡. -/
theorem parts_lt {F : Set (Set X)} (hf : #F < dominatingNumber) :
    #(Parts F) < dominatingNumber :=
  (Morita.Balogh.mk_finset_subset_le (le_max_left ℵ₀ #F) (le_max_right ℵ₀ #F)).trans_lt
    (max_lt (aleph0_lt_boundingNumber.trans_le boundingNumber_le_dominatingNumber) hf)

/-- The set of indices missed by a finite union of generators. -/
def missed (t : ℕ → Set X) (C : Set (Set X)) : Set ℕ :=
  {n | Disjoint (t n) (⋃₀ C)}

/-- Every finite union of generators misses infinitely many cells. -/
def Protected (F : Set (Set X)) (t : ℕ → Set X) : Prop :=
  ∀ C : Set (Set X), C.Finite → C ⊆ F → (missed t C).Infinite

/-- Thin to disjoint cells while protecting the array against every
finite union of members of the old family. -/
theorem thin {F : Set (Set X)} (hf : #F < dominatingNumber) {s : ℕ → Set X}
    (hs : ∀ n, (s n).Infinite) (he : ∀ B ∈ F, ∀ᶠ n in atTop, (s n ∩ B).Finite) :
    ∃ t : ℕ → Set X, Pairwise (Disjoint on t) ∧
      (∀ n, t n ⊆ s n ∧ (t n).Infinite) ∧ Protected F t := by
  classical
  obtain ⟨a, ha, hm⟩ := choose_distinct (fun n ↦ s (Nat.unpair n).1) (fun _ ↦ hs _)
  let u (n k : ℕ) := a (Nat.pair n k)
  have hu (n) : Injective (u n) := fun _ _ e ↦ (Nat.pair_eq_pair.mp (ha e)).2
  have hem (n k) : u n k ∈ s n := by simpa only [u, Nat.unpair_pair] using hm (Nat.pair n k)
  let f (C : Parts F) (n : ℕ) := sSup (u n ⁻¹' (⋃₀ (C.val : Set (Set X))))
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt
    (F := range f) (mk_range_le.trans_lt (parts_lt hf))
  refine ⟨fun n ↦ u n '' Ioi (g n), ?_, fun n ↦ ?_, fun C hc hC ↦ ?_⟩
  · intro n m hne
    apply disjoint_left.mpr
    rintro _ ⟨k, _, rfl⟩ ⟨l, _, heq⟩
    exact hne (Nat.pair_eq_pair.mp (ha heq)).1.symm
  · exact ⟨image_subset_iff.mpr fun k _ ↦ hem n k, (Ioi_infinite _).image (hu n).injOn⟩
  let c : Parts F := ⟨hc.toFinset, by rw [hc.coe_toFinset]; exact hC⟩
  by_contra hn
  obtain ⟨N, hN⟩ := (not_infinite.mp hn).bddAbove
  apply hg _ (mem_range_self c)
  filter_upwards [eventually_gt_atTop N, hc.eventually_all.mpr
    (fun B hB ↦ he B (hC hB))] with n hn' hall
  have hfin : (u n ⁻¹' ⋃₀ C).Finite := by
    refine ((hc.biUnion (t := fun B ↦ s n ∩ B) hall).preimage (hu n).injOn).subset ?_
    intro k hk
    obtain ⟨B, hB, h⟩ := mem_sUnion.mp hk
    exact mem_iUnion₂.mpr ⟨B, hB, hem n k, h⟩
  have hnd : ¬Disjoint (u n '' Ioi (g n)) (⋃₀ C) := fun h ↦ hn'.not_ge (hN h)
  obtain ⟨_, ⟨k, hk, rfl⟩, hx⟩ := not_disjoint_iff.mp hnd
  change g n ≤ sSup (u n ⁻¹' ⋃₀ (hc.toFinset : Set (Set X)))
  rw [hc.coe_toFinset]
  exact (mem_Ioi.mp hk).le.trans (le_csSup hfin.bddAbove hx)

end TopologyByExample.Alpha.Transversal.DominatingMad
