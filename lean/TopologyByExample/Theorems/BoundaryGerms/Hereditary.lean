/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Finite
import Mathlib.Tactic.TypeStar

/-!
# Lifting hereditary Lindelöfness through a finite-to-one open map

For each open cover we choose a countable subfamily in countably
many rounds. Every round covers at least one new point in each
fibre where an uncovered point remains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace FiniteOpen

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (ho : IsOpenMap f) (hf : ∀ y, (f ⁻¹' {y}).Finite)

variable [GDeltaSpace X] [HereditarilyLindelofSpace Y]

include ho hf

/-- Choose countably many sets, reaching one uncovered point in each
fibre where such a point exists. -/
private theorem step {ι : Type*} (U : ι → Set X) (hu : ∀ i, IsOpen (U i))
    {W : Set X} (hw : IsOpen W) :
    ∃ L : Set ι, L.Countable ∧ ∀ x ∈ ⋃ i, U i, x ∉ W →
      ∃ z, f z = f x ∧ z ∉ W ∧ z ∈ ⋃ i ∈ L, U i := by
  obtain ⟨V, hv, ht, hs⟩ := traces hf (GDeltaSpace.out hw.isClosed_compl)
  choose L hl he using fun s ↦ eq_open_union_countable
    (fun i ↦ f '' (U i ∩ V s)) (fun i ↦ ho _ ((hu i).inter (hv s)))
  refine ⟨⋃ s, L s, countable_iUnion hl, fun x hx hw ↦ ?_⟩
  obtain ⟨s, h⟩ := hs (f x)
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  have hm : f x ∈ ⋃ i, f '' (U i ∩ V s) :=
    mem_iUnion.mpr ⟨i, x, ⟨hi, ht s hw⟩, rfl⟩
  rw [← he] at hm
  obtain ⟨j, hj, z, ⟨hz, hz'⟩, hzx⟩ := mem_iUnion₂.mp hm
  exact ⟨z, hzx, h z hzx hz', mem_iUnion₂.mpr ⟨j, mem_iUnion.mpr ⟨s, hj⟩, hz⟩⟩

theorem hereditary : HereditarilyLindelofSpace X := by
  classical
  constructor
  intro A _
  apply isLindelof_iff_countable_subcover.mpr
  intro ι U hu hs
  let W (K : Set ι) := ⋃ i ∈ K, U i
  have hw (K : Set ι) : IsOpen (W K) := isOpen_biUnion fun i _ ↦ hu i
  choose L hl he using fun K ↦ step ho hf U hu (hw K)
  let K : ℕ → Set ι := Nat.rec ∅ (fun _ k ↦ k ∪ L k)
  have hk (n : ℕ) : (K n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih => exact ih.union (hl (K n))
  let V (n : ℕ) := W (K n)
  have hv : Monotone V := by
    apply monotone_nat_of_le_succ
    intro n x hx
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨i, .inl hi, hi'⟩
  refine ⟨⋃ n, K n, countable_iUnion hk, fun x hx ↦ ?_⟩
  suffices x ∈ ⋃ n, V n by
    obtain ⟨n, hn⟩ := mem_iUnion.mp this
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp hn
    exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨n, hi⟩, hm⟩
  by_contra h
  obtain ⟨n, hn⟩ := ((hf (f x)).inter_of_left (⋃ n, V n)).isCompact.elim_directed_cover
    V (fun n ↦ hw _) inter_subset_right hv.directed_le
  obtain ⟨z, hz, hnz, hz'⟩ := he (K n) x (hs hx)
    (fun hn ↦ h (mem_iUnion.mpr ⟨n, hn⟩))
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hz'
  exact hnz (hn ⟨hz, mem_iUnion.mpr ⟨n + 1, mem_iUnion₂.mpr ⟨i, .inr hi, hi'⟩⟩⟩)

end FiniteOpen

end TopologyByExample.BoundaryGerms
