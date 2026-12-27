/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanMaximal
public import TopologyByExample.Spaces.TransversalFanPairs
public import TopologyByExample.Spaces.TransversalFanCapture

/-!
# Selection of saturated levels in ZFC

Use finite or countable sets as small sets. The maximality
argument automatically places all two-point transversals among
the selected ones.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans

open Set

variable {K : Type}

theorem Split.pair {n : ℕ} {x y : ℕ → K} (h : Split n x y) : Transversal n {x, y} := by
  rintro a (rfl | ha) b (rfl | hb) hne
  · exact (hne rfl).elim
  · exact (mem_singleton_iff.mp hb).symm ▸ h
  · obtain rfl := mem_singleton_iff.mp ha
    exact ⟨fun i hi ↦ (h.1 i hi).symm, h.2.symm⟩
  exact (hne ((mem_singleton_iff.mp ha).trans (mem_singleton_iff.mp hb).symm)).elim

namespace Data

/-- Adjoining every two-point transversal suffices for fullness. -/
theorem full_of_pairs {M : Data K} (h : ∀ n x y, Split n x y → {x, y} ∈ M.level n) :
    M.Full := by
  intro x y hne
  obtain ⟨n, hn⟩ := split_of_ne hne
  exact ⟨⟨n, {x, y}, h n x y hn⟩, mem_insert _ _, mem_insert_of_mem _ rfl⟩

theorem overlaps {M : Data K} {small : Set (ℕ → K) → Prop}
    (hf : ∀ B, B.Finite → small B)
    (hs : ∀ n, (M.level n).Pairwise fun A B ↦ small (A ∩ B))
    (u v : M.Node) (h : u ≠ v) : small (u.points ∩ v.points) := by
  by_cases he : u.n = v.n
  · have hv : v.points ∈ M.level u.n := he.symm ▸ v.mem_level
    exact hs _ u.mem_level hv fun he' ↦ h (Node.ext he he')
  exact hf _ (Node.subsingleton he).finite

/-- Choose one saturated family on each level. -/
def saturated (small : Set (ℕ → K) → Prop) : Data K where
  level n := (saturated_exists small n).choose
  valid n := (saturated_exists small n).choose_spec.valid

theorem saturated_full (small : Set (ℕ → K) → Prop)
    (hf : ∀ B, B.Finite → small B) : (saturated small).Full := by
  apply full_of_pairs
  intro n x y h
  apply (saturated_exists small n).choose_spec.closed _ h.pair
  exact fun _ _ ↦ hf _ (((finite_singleton y).insert x).subset inter_subset_left)

theorem saturated_pairwise (small : Set (ℕ → K) → Prop)
    (hf : ∀ B, B.Finite → small B) :
    ∀ u v : (saturated small).Node, u ≠ v → small (u.points ∩ v.points) :=
  overlaps hf fun n ↦ (saturated_exists small n).choose_spec.pairwise

end Data

end TopologyByExample.TransversalFans
