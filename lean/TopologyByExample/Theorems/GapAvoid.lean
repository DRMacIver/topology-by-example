/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GapFilterCH
public import TopologyByExample.Theorems.SparseTwin009
public import Mathlib.Topology.Compactness.Compact
import Mathlib.Tactic.TypeStar

/-!
# Prescribed gaps outside small families of compact sets

Suppose a space labels a filter basis and membership of each coordinate
is open. Compactness gives a uniform bound on the first coordinate of
each label above a prescribed threshold. A common eventual bound for
these functions lets us choose a label with arbitrarily late gaps
outside every compact set in a family of size less than 𝔟.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter
open scoped Cardinal

namespace TopologyByExample.GapFilter

open CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X] {F : Filter ℕ} {B : X → Set ℕ}

private theorem compact_bound (hf : CofiniteBasis F) (hm : ∀ x, B x ∈ F)
    (ho : ∀ i, IsOpen {x | i ∈ B x}) {K : Set X} (hk : IsCompact K) (n : ℕ) :
    ∃ m : ℕ, ∀ x ∈ K, ∃ i ∈ B x, i ∈ Icc n m := by
  let U (m : ℕ) := ⋃ i ∈ Icc n m, {x | i ∈ B x}
  have hu : ∀ m, IsOpen (U m) := fun _ ↦ isOpen_biUnion fun i _ ↦ ho i
  have hd : Directed (· ⊆ ·) U :=
    directed_of_isDirected_le fun _ _ h ↦ biUnion_subset_biUnion_left (Icc_subset_Icc_right h)
  have ht : Ici n ∈ F := hf.2 (by rw [Nat.cofinite_eq_atTop]; exact Ici_mem_atTop n)
  have hc : K ⊆ ⋃ m, U m := by
    have : F.NeBot := hf.1
    intro x _
    obtain ⟨i, hi, hin⟩ := Filter.nonempty_of_mem (inter_mem (hm x) ht)
    exact mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨i, ⟨hin, le_rfl⟩, hi⟩⟩
  obtain ⟨m, h⟩ := hk.elim_directed_cover U hu hc hd
  refine ⟨m, fun x hx ↦ ?_⟩
  obtain ⟨i, hnm, hi⟩ := mem_iUnion₂.mp (h hx)
  exact ⟨i, hi, hnm⟩

/-- A label with prescribed arbitrarily late gaps can be found outside
any family of fewer than 𝔟 compact sets. -/
theorem exists_gap_outside_of_small {ι : Type u} (hf : CofiniteBasis F) (hg : Gaps F)
    (hm : ∀ x, B x ∈ F) (hb : ∀ A ∈ F, ∃ x, B x ⊆ A) (ho : ∀ i, IsOpen {x | i ∈ B x})
    (K : ι → Set X) (hk : ∀ j, IsCompact (K j))
    (hι : #ι < Cardinal.lift.{u, 0} boundingNumber) (h : ℕ → ℕ) :
    ∃ x, (∀ j, x ∉ K j) ∧ ∀ k : ℕ, ∃ n ≥ k, Disjoint (B x) (Icc n (h n)) := by
  choose f hcov using fun j n ↦ compact_bound hf hm ho (hk j) n
  have hcard : #(range f) < boundingNumber := by
    apply Cardinal.lift_lt.{0, u}.mp
    exact Cardinal.mk_range_le_lift.trans_lt (by rwa [Cardinal.lift_uzero])
  obtain ⟨g, hdom⟩ := isEventuallyBounded_of_cardinal_lt hcard
  obtain ⟨A, ha, hgap⟩ := hg (fun n ↦ max (g n) (h n))
  obtain ⟨x, hx⟩ := hb A ha
  refine ⟨x, ?_, fun k ↦ ?_⟩
  · intro j hj
    obtain ⟨k, hk⟩ := eventually_atTop.mp (hdom _ (mem_range_self j))
    obtain ⟨n, hn, hd⟩ := hgap k
    obtain ⟨i, hi, hin⟩ := hcov j n x hj
    exact disjoint_left.mp hd (hx hi)
      (Icc_subset_Icc_right ((hk n hn).trans (le_max_left _ _)) hin)
  obtain ⟨n, hn, hd⟩ := hgap k
  exact ⟨n, hn, hd.mono hx (Icc_subset_Icc_right (le_max_right _ _))⟩

/-- A countable list of compact sets can be avoided while prescribing gaps. -/
theorem exists_gap_outside (hf : CofiniteBasis F) (hg : Gaps F) (hm : ∀ x, B x ∈ F)
    (hb : ∀ A ∈ F, ∃ x, B x ⊆ A) (ho : ∀ i, IsOpen {x | i ∈ B x})
    (K : ℕ → Set X) (hk : ∀ n, IsCompact (K n)) (h : ℕ → ℕ) :
    ∃ x, (∀ n, x ∉ K n) ∧ ∀ k : ℕ, ∃ n ≥ k, Disjoint (B x) (Icc n (h n)) :=
  exists_gap_outside_of_small hf hg hm hb ho K hk
    (by simpa only [Cardinal.mk_nat, Cardinal.lift_uzero] using aleph0_lt_boundingNumber) h

end TopologyByExample.GapFilter
