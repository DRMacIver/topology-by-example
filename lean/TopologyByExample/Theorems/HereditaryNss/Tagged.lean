/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Adjoin

/-!
# Two subgroups with paired projected generators

Adjoin generators together with translates by prescribed central elements.
Choosing their projections to avoid both earlier images keeps the projection
injective on each subgroup separately.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set

variable {G B : Type} [Group G] [Group B]

/-- Two increasing subgroups, both projecting injectively, obtained by
inserting paired generators in the same coset. -/
theorem tagged (q : G →* B) (A : Set G) (ha : A ⊆ Subgroup.centralizer A)
    (t : ℕ → G) (hc : ∀ n, t n ∈ Subgroup.center G) (ht : ∀ n, q (t n) = 1)
    (P : ℕ → G → Prop)
    (choosePoint : ∀ n (S : Set B), S.Countable →
      ∃ x ∈ A, P n x ∧ ∀ k : ℤ, k ≠ 0 → q x ^ k ∉ S) :
    ∃ D E : Subgroup G, (∀ y ∈ D, q y = 1 → y = 1) ∧ (∀ y ∈ E, q y = 1 → y = 1) ∧
      ∀ n, ∃ x, P n x ∧ x ∈ D ∧ x * t n ∈ E := by
  let C := Subgroup.centralizer A
  let I := {D : Subgroup G // (D : Set G).Countable ∧ D ≤ C ∧ ∀ y ∈ D, q y = 1 → y = 1}
  have add (D : I) (x : G) (h : x ∈ C) (hc : ∀ y ∈ C, Commute x y)
      (he : ∀ k : ℤ, k ≠ 0 → q x ^ k ∉ q '' (D.val : Set G)) :
      ∃ E : I, D.val ≤ E.val ∧ x ∈ E.val := by
    obtain ⟨h₁, h₂, h₃⟩ := D.property
    obtain ⟨h₄, h₅⟩ := enlarge q D.val h₁ h₃ (fun y hy ↦ hc y (h₂ hy)) he
    exact ⟨⟨_, h₄, (Subgroup.closure_le _).mpr (insert_subset h h₂), h₅⟩,
      fun y hy ↦ Subgroup.subset_closure (mem_insert_of_mem _ hy),
      Subgroup.subset_closure (mem_insert _ _)⟩
  have step (n : ℕ) (d : I × I) : ∃ e : I × I,
      d.1.val ≤ e.1.val ∧ d.2.val ≤ e.2.val ∧
      ∃ x, P n x ∧ x ∈ e.1.val ∧ x * t n ∈ e.2.val := by
    obtain ⟨x, hx, hp, he⟩ := choosePoint n _
      ((d.1.property.1.image q).union (d.2.property.1.image q))
    have hcx (y : G) (hy : y ∈ C) : Commute x y := Subgroup.mem_centralizer_iff.mp hy _ hx
    obtain ⟨D, hd, hx'⟩ := add d.1 x (ha hx) hcx (fun k hk h ↦ he k hk (.inl h))
    have htc : t n ∈ C :=
      Subgroup.mem_centralizer_iff.mpr fun y _ ↦ Subgroup.mem_center_iff.mp (hc n) y
    obtain ⟨E, hE, he'⟩ := add d.2 (x * t n) (C.mul_mem (ha hx) htc)
      (fun y hy ↦ (hcx y hy).mul_left (Subgroup.mem_center_iff.mp (hc n) y).symm)
      (fun k hk ↦ by rw [map_mul, ht, mul_one]; exact fun h ↦ he k hk (.inr h))
    exact ⟨⟨D, E⟩, hd, hE, x, hp, hx', he'⟩
  choose f hf using step
  let z : I := ⟨⊥, by simp, bot_le, fun y hy _ ↦ Subgroup.mem_bot.mp hy⟩
  let d : ℕ → I × I := Nat.rec (z, z) f
  let D (n : ℕ) := (d n).1.val
  let E (n : ℕ) := (d n).2.val
  have hd : Monotone D := monotone_nat_of_le_succ fun n ↦ (hf n (d n)).1
  have he : Monotone E := monotone_nat_of_le_succ fun n ↦ (hf n (d n)).2.1
  refine ⟨iSup D, iSup E, ?_, ?_, fun n ↦ ?_⟩
  · intro y hy
    obtain ⟨i, hi⟩ := (Subgroup.mem_iSup_of_directed hd.directed_le).mp hy
    exact (d i).1.property.2.2 y hi
  · intro y hy
    obtain ⟨i, hi⟩ := (Subgroup.mem_iSup_of_directed he.directed_le).mp hy
    exact (d i).2.property.2.2 y hi
  · obtain ⟨x, hp, hx, ht⟩ := (hf n (d n)).2.2
    exact ⟨x, hp, le_iSup D (n + 1) hx, le_iSup E (n + 1) ht⟩

end TopologyByExample.HereditaryNss
