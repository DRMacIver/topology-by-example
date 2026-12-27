/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxLetters
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# A dense set of branches with a common finite bound

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

open PiNat

theorem contains_cylinder {U : Set Branch} {t : Branch} (hu : U ∈ 𝓝 t) :
    ∃ n, cylinder t n ⊆ U := by
  obtain ⟨_, ⟨p, n, rfl⟩, ht, hs⟩ :=
    (isTopologicalBasis_cylinders (E := fun _ : ℕ ↦ ℕ)).mem_nhds_iff.mp hu
  exact ⟨n, by rw [mem_cylinder_iff_eq.mp ht]; exact hs⟩

/-- An arbitrary bound on the branches is bounded on a dense subset of
a smaller cylinder. No measurability of the bound is needed. -/
theorem decide_bound (q : Branch → ℕ) (p : Branch) (m : ℕ) :
    ∃ (t : Branch) (i : ℕ), cylinder t i ⊆ cylinder p m ∧
      cylinder t i ⊆ closure {y | q y ≤ i} := by
  let D (n : ℕ) := {y | q y ≤ n}
  have he : ⋃ n, closure (D n) = univ := univ_subset_iff.mp
    fun y _ ↦ mem_iUnion.mpr ⟨q y, subset_closure (show q y ≤ q y from le_rfl)⟩
  have hd := dense_iUnion_interior_of_closed (fun n ↦ isClosed_closure (s := D n)) he
  have ho := isOpen_cylinder (fun _ ↦ ℕ) p m
  obtain ⟨t, ht, hn⟩ := hd.inter_open_nonempty _ ho ⟨p, self_mem_cylinder _ _⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hn
  obtain ⟨b, hb⟩ := contains_cylinder
    ((ho.inter isOpen_interior).mem_nhds (show t ∈ cylinder p m ∩ interior (closure (D n))
      from ⟨ht, hn⟩))
  have h := (cylinder_anti t (le_max_left b n)).trans hb
  refine ⟨t, max b n, h.trans inter_subset_left,
    (h.trans (inter_subset_right.trans interior_subset)).trans (closure_mono ?_)⟩
  exact fun y hy ↦ show q y ≤ max b n from (show q y ≤ n from hy).trans (le_max_right b n)

/-- Within that cylinder the next entry may be made arbitrarily large
without changing any of the other entries tested up to L. -/
theorem move_one {q : Branch → ℕ} {t : Branch} {i : ℕ}
    (h : cylinder t i ⊆ closure {y | q y ≤ i}) {L : ℕ} (hi : i < L) :
    ∃ y ∈ cylinder t i, q y ≤ i ∧ L ≤ y i ∧ ∀ j < L, j ≠ i → y j = t j := by
  let z := update t i L
  have hz : z ∈ cylinder t i :=
    mem_cylinder_iff.mpr fun _ hj ↦ update_of_ne hj.ne _ _
  obtain ⟨y, hy, hq⟩ := mem_closure_iff.mp (h hz) _
    (isOpen_cylinder (fun _ ↦ ℕ) z L) (self_mem_cylinder _ _)
  have he := mem_cylinder_iff.mp hy
  have hj (j) (hl : j < L) (hn : j ≠ i) : y j = t j :=
    (he j hl).trans (update_of_ne hn _ _)
  exact ⟨y, mem_cylinder_iff.mpr (fun j h ↦ hj j (h.trans hi) h.ne), hq,
    ((he i hi).trans (update_self _ _ _)).symm.le, hj⟩

end TopologyByExample.BranchBox
