/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Fibre

/-!
# Factoring homomorphisms from perfect subdirect products

For a target with no commuting normal subgroups inside a nontrivial
perfect image, one of the two projection kernels must be killed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Subgroup

namespace TopologyByExample.TriangleGroups

variable {L R A G : Type*} [Group L] [Group R] [Group A] [Group G]

/-- In a perfect subgroup, commuting with all conjugates of one
nonidentity element forces an element to be trivial. -/
@[expose] def NoCommutingPair (G : Type*) [Group G] : Prop :=
  ∀ H : Subgroup G, Group.IsPerfect H →
    ∀ x ∈ H, ∀ y ∈ H, (∀ z ∈ H, Commute (z * x * z⁻¹) y) → x = 1 ∨ y = 1

namespace fibre

variable {f : L →* A} {g : R →* A}

private theorem kernels [Group.IsPerfect (fibre f g)] (F : fibre f g →* G)
    (hp : NoCommutingPair G) : (left f g).ker ≤ F.ker ∨ (right f g).ker ≤ F.ker := by
  by_contra! hn
  obtain ⟨x, hx, hx'⟩ := Set.not_subset.mp hn.1
  obtain ⟨y, hy, hy'⟩ := Set.not_subset.mp hn.2
  have ht : ∀ z ∈ F.range, Commute (z * F x * z⁻¹) (F y) := by
    rintro _ ⟨z, rfl⟩
    rw [← map_mul, ← map_inv, ← map_mul]
    have hzx : z * x * z⁻¹ ∈ (left f g).ker := by
      simp [MonoidHom.mem_ker, MonoidHom.mem_ker.mp hx]
    exact (ker_commute hzx hy).map F
  rcases hp F.range (Group.IsPerfect.range F) _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ ht with h | h
  · exact hx' h
  · exact hy' h

/-- Every such homomorphism factors through one of the two coordinates. -/
theorem factor [Group.IsPerfect (fibre f g)] (F : fibre f g →* G)
    (hp : NoCommutingPair G) (h : f.range = g.range) :
    (∃ u : L →* G, ∀ x, F x = u (left f g x)) ∨
      (∃ v : R →* G, ∀ x, F x = v (right f g x)) := by
  rcases kernels F hp with hl | hr
  · exact .inl ⟨(left f g).liftOfSurjective (left_surj h.le) ⟨F, hl⟩,
      fun x ↦ by simp⟩
  · exact .inr ⟨(right f g).liftOfSurjective (right_surj h.ge) ⟨F, hr⟩,
      fun x ↦ by simp⟩

end fibre

end TopologyByExample.TriangleGroups
