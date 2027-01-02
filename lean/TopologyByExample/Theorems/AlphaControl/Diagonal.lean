/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Rank

/-!
# Sharpness of the two completeness statements

Use a single matrix H of closed subsets of Baire space. For every other
matrix of closed sets there is a point at which the two membership matrices
agree. Diagonalization then excludes the dual classes at both ranks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function PiNat Filter Topology

namespace TopologyByExample.Alpha.Control

/-- A point outside a closed set has a finite prefix witnessing this. -/
theorem cylinder_avoids {C : Set Param} (hc : IsClosed C) {p : Param} (hp : p ∉ C) :
    ∃ k, Disjoint (cylinder p k) C := by
  obtain ⟨_, ⟨q, k, rfl⟩, hs, -, hq⟩ := patch_inside hc.isOpen_compl hp 0
  exact ⟨k, disjoint_left.mpr fun _ hy ↦ hs ((mem_cylinder_iff_eq.mp hq).subset hy)⟩

namespace Diagonal

private noncomputable def serial : (ℕ × ℕ × List ℕ) → ℕ :=
  (Countable.exists_injective_nat _).choose

private theorem serial_injective : Injective serial :=
  (Countable.exists_injective_nat _).choose_spec

private noncomputable def query (i j k : ℕ) (p : Param) : ℕ := p (serial (i, j, res p k))

private theorem continuous_query (i j k : ℕ) : Continuous (query i j k) := by
  apply continuous_iff_continuousAt.mpr
  intro p
  apply (continuousAt_const (x := p) (y := query i j k p)).congr_of_eventuallyEq
  let n := serial (i, j, res p k)
  let m := max k (n + 1)
  filter_upwards [(isOpen_cylinder (fun _ ↦ ℕ) p m).mem_nhds (self_mem_cylinder _ _)]
    with q hq
  have hr : res q k = res p k :=
    res_eq_res.mpr fun _ hi ↦ hq _ (hi.trans_le (le_max_left _ _))
  change query i j k q = query i j k p
  unfold query
  rw [hr]
  exact hq n (Nat.lt_of_succ_le (le_max_right _ _))

private def H (i j : ℕ) : Set Param := ⋂ k, {p | query i j k p = 0}

private theorem closed_H (i j : ℕ) : IsClosed (H i j) :=
  isClosed_iInter fun k ↦ isClosed_eq (continuous_query i j k) continuous_const

private theorem complement_H (i j : ℕ) : FSigma (H i j)ᶜ := by
  unfold H
  rw [compl_iInter]
  exact ⟨_, fun k ↦ (isClosed_discrete ({0}ᶜ : Set ℕ)).preimage
    (continuous_query i j k), rfl⟩

private theorem agree_point {C : ℕ → ℕ → Set Param} (hc : ∀ i j, IsClosed (C i j)) :
    ∃ p, ∀ i j, p ∈ H i j ↔ p ∈ C i j := by
  classical
  let hit (a : ℕ × ℕ × List ℕ) := ∃ y ∈ C a.1 a.2.1, res y a.2.2.length = a.2.2
  let p (n : ℕ) := if hit (invFun serial n) then 0 else 1
  have he (i j k : ℕ) : query i j k p = 0 ↔ ∃ y ∈ C i j, y ∈ cylinder p k := by
    unfold query
    change (if hit (invFun serial (serial (i, j, res p k))) then 0 else 1) = 0 ↔ _
    rw [leftInverse_invFun serial_injective, cylinder_eq_res]
    simp [hit]
  refine ⟨p, fun i j ↦ ⟨fun hp ↦ ?_, fun hp ↦ mem_iInter.mpr fun k ↦
    (he i j k).mpr ⟨p, hp, self_mem_cylinder _ _⟩⟩⟩
  by_contra hn
  obtain ⟨k, hk⟩ := cylinder_avoids (hc i j) hn
  obtain ⟨y, hy, hm⟩ := (he i j k).mp (mem_iInter.mp hp k)
  exact disjoint_left.mp hk hm hy

private theorem first : ∃ A : Set Param, FSigma A ∧ FSigmaDelta Aᶜ ∧ ¬ FSigma Aᶜ := by
  refine ⟨⋃ j, H 0 j, ⟨H 0, closed_H 0, rfl⟩,
    ⟨fun j ↦ (H 0 j)ᶜ, complement_H 0, compl_iUnion _⟩, ?_⟩
  rintro ⟨C, hc, he⟩
  obtain ⟨p, hp⟩ := agree_point (C := fun _ ↦ C) (fun _ ↦ hc)
  have hm : p ∈ ⋃ j, H 0 j ↔ p ∈ ⋃ j, C j :=
    mem_iUnion.trans ((exists_congr (hp 0)).trans mem_iUnion.symm)
  rw [← he] at hm
  exact iff_not_self hm

private theorem second : ∃ A : Set Param, FSigmaDelta A ∧ ¬ FSigmaDelta Aᶜ := by
  refine ⟨⋂ i, ⋃ j, H i j, FSigmaDelta.of_closed ⟨H, closed_H, rfl⟩, fun h ↦ ?_⟩
  obtain ⟨C, hc, he⟩ := h.closed_representation
  obtain ⟨p, hp⟩ := agree_point hc
  have hm : p ∈ ⋂ i, ⋃ j, H i j ↔ p ∈ ⋂ i, ⋃ j, C i j := by
    simp only [mem_iInter, mem_iUnion, hp]
  rw [← he] at hm
  exact iff_not_self hm

end Diagonal

variable {Z : Type*} [TopologicalSpace Z] {B : Set Z}

/-- The complement of an Fσ-hard set is never Fσ. -/
theorem FSigmaHard.not_compl (h : FSigmaHard B) : ¬ FSigma Bᶜ := by
  obtain ⟨A, ha, -, hn⟩ := Diagonal.first
  exact fun hc ↦ hn ((h A ha).compl.fSigma hc)

/-- An Fσδ-hard set cannot itself be Fσ. -/
theorem FSigmaDeltaHard.not_fSigma (h : FSigmaDeltaHard B) : ¬ FSigma B := by
  obtain ⟨A, -, ha, hn⟩ := Diagonal.first
  exact fun hc ↦ hn ((h Aᶜ ha).fSigma hc)

/-- The complement of an Fσδ-hard set is never Fσδ. -/
theorem FSigmaDeltaHard.not_compl (h : FSigmaDeltaHard B) : ¬ FSigmaDelta Bᶜ := by
  obtain ⟨A, ha, hn⟩ := Diagonal.second
  exact fun hc ↦ hn ((h A ha).compl.fSigmaDelta hc)

end TopologyByExample.Alpha.Control
