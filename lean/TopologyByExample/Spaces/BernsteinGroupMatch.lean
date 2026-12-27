/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupSchedule
public import TopologyByExample.Spaces.BernsteinGroupUnion

/-!
# Matching the two dense sets within an enlarged subgroup

All members of the increasing union occur on each side of the
matching. The analytic limit is therefore a bijection of the union,
mapping the two dense sets onto one another.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

namespace Stage

variable {A : Task} {s : ∀ n, Stage A n}

/-- The union of all the subgroups in a sequence of finite stages. -/
theorem allowed_union (hk : ∀ i j, i ≤ j → Keeps (s i) (s j)) :
    A.allowed (⋃ n, (s n).X) := by
  have mx : Monotone (fun i ↦ (s i).X) := fun i j h ↦ (hk i j h).1
  refine ⟨countable_iUnion (fun i ↦ (s i).ok.1), ?_, ?_⟩
  · simpa only [iUnion_const] using Stable.union (fun i ↦ (s i).ok.2.1) mx (fun _ _ _ ↦ Subset.rfl)
  · exact disjoint_iUnion_left.mpr fun i ↦ (s i).ok.2.2

/-- A limit respecting the records preserves the union. -/
theorem images {h : ℝ ≃ₜ ℝ} (he : ∀ n x, x ∈ (s n).P → h x = (s n).h x)
    (hc : ∀ i x, x ∈ (s i).X → ∀ b : Bool, ∃ n, (s n).Covers b x) :
    h '' (⋃ n, (s n).X) = ⋃ n, (s n).X ∧ h '' A.D = A.E := by
  have forward (i : ℕ) (x : ℝ) (hx : x ∈ (s i).X) :
      h x ∈ ⋃ n, (s n).X ∧ (x ∈ A.D ↔ h x ∈ A.E) := by
    obtain ⟨n, hn⟩ := hc i x hx false
    rw [he n _ hn]
    exact ⟨mem_iUnion.mpr ⟨n, (s n).outputs _ hn⟩, (s n).aligned _ hn⟩
  have backward (i : ℕ) (y : ℝ) (hy : y ∈ (s i).X) :
      ∃ x ∈ ⋃ n, (s n).X, h x = y ∧ (x ∈ A.D ↔ y ∈ A.E) := by
    obtain ⟨n, hn⟩ := hc i y hy true
    obtain ⟨x, hx, rfl⟩ := show y ∈ (s n).h '' (s n).P from hn
    exact ⟨x, mem_iUnion.mpr ⟨n, (s n).inputs hx⟩, he n x hx, (s n).aligned x hx⟩
  constructor
  · refine Subset.antisymm (image_subset_iff.mpr fun x hx ↦ ?_) (fun y hy ↦ ?_)
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact (forward i x hi).1
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hy
      obtain ⟨x, hx, he, -⟩ := backward i y hi
      exact ⟨x, hx, he⟩
  · refine Subset.antisymm (image_subset_iff.mpr fun x hx ↦ ?_) (fun y hy ↦ ?_)
    · exact (forward 0 x ((s 0).source hx)).2.mp hx
    · obtain ⟨x, -, he, ha⟩ := backward 0 y ((s 0).target hy)
      exact ⟨x, ha.mpr hy, he⟩

end Stage

/-- Extend the subgroup and realise a given pair of countable dense
subsets by an analytic homeomorphism with analytic inverse. -/
theorem Task.matching {A : Task} {X : Set ℝ} (ho : A.allowed X)
    (hd : A.D ⊆ X) (he : A.E ⊆ X) :
    ∃ (Z : Set ℝ) (h : ℝ ≃ₜ ℝ), X ⊆ Z ∧ A.allowed Z ∧
      AnalyticOnNhd ℝ h univ ∧ AnalyticOnNhd ℝ h.symm univ ∧
      h '' Z = Z ∧ h '' A.D = A.E := by
  obtain ⟨s, h₀, hs, hk, hc⟩ := Stage.schedule (Stage.start ho hd he)
  have hid (x : ℝ) : (s 0).h x = x := by rw [h₀]; rfl
  obtain ⟨h, ha, hi, hlim⟩ := limit (g := fun n ↦ (s n).h) hid (fun n ↦ (hs n).2)
  have hm (n : ℕ) (x : ℝ) (hx : x ∈ (s n).P) : h x = (s n).h x :=
    hlim x _ ((eventually_ge_atTop n).mono fun j hj ↦ (hk n j hj).2.2 x hx)
  refine ⟨_, h, ?_, Stage.allowed_union hk, ha, hi, Stage.images hm hc⟩
  intro x hx
  exact mem_iUnion.mpr ⟨0, by rw [h₀]; exact hx⟩

end TopologyByExample.BernsteinGroup
