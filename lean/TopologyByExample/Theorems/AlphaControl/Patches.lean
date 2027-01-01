/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Polish

/-!
# Refining positive codes by cylinders

Use the countable basis of cylinders of Baire space. At step n keep only
cylinders fixing coordinate n. A branch of refinements then specifies a
single parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace PiNat

namespace TopologyByExample.Alpha.Control

/-- The common parameter space for all the refinements. -/
abbrev Param := ℕ → ℕ

/-- The family of basic clopen cylinders. -/
def patches : Set (Set Param) := {V | ∃ (p : Param) (n : ℕ), V = cylinder p n}

/-- No restrictions on the parameter at the first step. -/
theorem univ_mem_patches : univ ∈ patches :=
  ⟨fun _ ↦ 0, 0, (cylinder_zero _).symm⟩

/-- The cylinders form a countable family. -/
theorem countable_patches : patches.Countable := by
  let F (u : ℕ × List ℕ) := {p : Param | res p u.1 = u.2}
  refine (countable_range F).mono ?_
  rintro _ ⟨p, n, rfl⟩
  exact ⟨(n, res p n), (cylinder_eq_res _ _).symm⟩

/-- Cylinders are open. -/
theorem open_patch {V : Set Param} (hv : V ∈ patches) : IsOpen V := by
  obtain ⟨p, n, rfl⟩ := hv
  exact isOpen_cylinder (fun _ ↦ ℕ) p n

/-- The value of the given coordinate is constant throughout the patch. -/
def Fixes (n : ℕ) (V : Set Param) : Prop :=
  ∀ p ∈ V, ∀ q ∈ V, p n = q n

/-- Any point in an open set lies in a smaller cylinder fixing one
prescribed coordinate. -/
theorem patch_inside {U : Set Param} (ho : IsOpen U) {p : Param} (hp : p ∈ U) (n : ℕ) :
    ∃ V ∈ patches, V ⊆ U ∧ Fixes n V ∧ p ∈ V := by
  have hb : IsTopologicalBasis patches := isTopologicalBasis_cylinders (fun _ ↦ ℕ)
  obtain ⟨_, ⟨q, k, rfl⟩, hq, hs⟩ := hb.exists_subset_of_mem_open hp ho
  let m := max k (n + 1)
  have hm : n < m := Nat.lt_of_succ_le (le_max_right _ _)
  refine ⟨cylinder p m, ⟨p, m, rfl⟩, ?_, ?_, self_mem_cylinder _ _⟩
  · exact fun r hr ↦ hs fun i hi ↦ (hr i (hi.trans_le (le_max_left _ _))).trans (hq i hi)
  exact fun r hr t ht ↦ (hr n hm).trans (ht n hm).symm

/-- An infinite sequence of refinements fixing successive coordinates
has a common parameter. -/
theorem branch {V : ℕ → Set Param} (hv : ∀ n, V n ∈ patches)
    (hn : ∀ n, V (n + 1) ⊆ V n) (hf : ∀ n, Fixes n (V (n + 1))) :
    ∃ p, ∀ n, p ∈ V n := by
  choose q k he using hv
  have ha : Antitone V := antitone_nat_of_succ_le hn
  have hq (n : ℕ) : q n ∈ V n := by
    rw [he n]
    exact self_mem_cylinder _ _
  refine ⟨fun i ↦ q (i + 1) i, fun n ↦ ?_⟩
  rw [he n]
  intro i hi
  let m := max n (i + 1)
  have hm : q m ∈ cylinder (q n) (k n) := he n ▸ ha (le_max_left _ _) (hq m)
  exact (hf i _ (hq _) _ (ha (le_max_right _ _) (hq m))).trans (hm i hi)

end TopologyByExample.Alpha.Control
