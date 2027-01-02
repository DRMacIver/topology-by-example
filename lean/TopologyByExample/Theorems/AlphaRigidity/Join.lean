/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Kernel

/-!
# Joining two compactified labelled families along their first derivatives

Use the even and odd ground points for the two families, and take the
union of the traces carrying each label. The two compacta embed as a
closed cover and meet in exactly their common first derivative.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology OnePoint

namespace TopologyByExample.Alpha.Labelled

open PsiPartitions PsiSpace

/-- The first copy of the ground set. -/
def even : ℕ ↪ ℕ :=
  ⟨fun n ↦ Equiv.natSumNatEquivNat (.inl n), Equiv.natSumNatEquivNat.injective.comp
    Sum.inl_injective⟩

/-- The second copy of the ground set. -/
def odd : ℕ ↪ ℕ :=
  ⟨fun n ↦ Equiv.natSumNatEquivNat (.inr n), Equiv.natSumNatEquivNat.injective.comp
    Sum.inr_injective⟩

private theorem disjoint_sides (n m : ℕ) : even n ≠ odd m := by
  intro h
  cases Equiv.natSumNatEquivNat.injective h

variable (A B : Labelled)

/-- Keep both copies of the isolated points on the trace over each label. -/
def joinedTrace (x : Bits) := even '' A.data.trace x ∪ odd '' B.data.trace x

/-- Each isolated point keeps the label it had in its original family. -/
def joinedLabel (n : ℕ) := Sum.elim A.label B.label (Equiv.natSumNatEquivNat.symm n)

/-- The two labellings agree on the limiting tips. -/
theorem joinedLimit (x : Bits) (U : Set Bits) (ho : IsOpen U) (hx : x ∈ U) :
    (joinedTrace A B x \ joinedLabel A B ⁻¹' U).Finite := by
  refine (((A.limit x U ho hx).image even).union ((B.limit x U ho hx).image odd)).subset ?_
  rintro _ ⟨(⟨n, hn, rfl⟩ | ⟨n, hn, rfl⟩), hu⟩
  · exact .inl ⟨n, ⟨hn, by simpa [joinedLabel, even] using hu⟩, rfl⟩
  exact .inr ⟨n, ⟨hn, by simpa [joinedLabel, odd] using hu⟩, rfl⟩

/-- Join two labelled families over all their labels. -/
def join : Labelled where
  data := dataOfLimits (joinedTrace A B)
    (fun x ↦ ((A.data.infinite x).image even.injective.injOn).mono subset_union_left)
    injective_id (joinedLimit A B)
  label := joinedLabel A B
  limit := joinedLimit A B

/-- The first inclusion. -/
def left : Inclusion A (join A B) where
  send := even
  trace x n := by
    change even n ∈ joinedTrace A B x ↔ _
    rw [joinedTrace, mem_union, even.injective.mem_set_image]
    exact or_iff_left (by rintro ⟨m, _, hm⟩; exact disjoint_sides n m hm.symm)

/-- The second inclusion. -/
def right : Inclusion B (join A B) where
  send := odd
  trace x n := by
    change odd n ∈ joinedTrace A B x ↔ _
    rw [joinedTrace, mem_union, odd.injective.mem_set_image]
    exact or_iff_right (by rintro ⟨m, _, hm⟩; exact disjoint_sides m n hm)

/-- The two included compacta cover the new compactum. -/
theorem cover : range (left A B).map ∪ range (right A B).map = univ := by
  rw [Inclusion.range_map, Inclusion.range_map]
  apply eq_univ_of_forall
  intro z
  rcases (join A B).cases_compactum z with rfl | ⟨x, rfl⟩ | ⟨n, rfl⟩
  · exact .inl (.inl (.inl rfl))
  · exact .inl (.inl (.inr (mem_range_self x)))
  obtain ⟨m | m, rfl⟩ := Equiv.natSumNatEquivNat.surjective n
  · exact .inl (.inr (mem_image_of_mem _ (mem_range_self m)))
  exact .inr (.inr (mem_image_of_mem _ (mem_range_self m)))

/-- The two compacta meet exactly in the common derivative. -/
theorem intersection :
    range (left A B).map ∩ range (right A B).map = cbDerivedSet univ := by
  rw [Inclusion.range_map, Inclusion.range_map, first_derivative]
  refine Subset.antisymm ?_ (subset_inter subset_union_left subset_union_left)
  rintro _ ⟨(h | ⟨_, ⟨n, rfl⟩, rfl⟩), h'⟩
  · exact h
  rcases h' with h | ⟨_, ⟨m, rfl⟩, hm⟩
  · exact h
  exact (disjoint_sides n m (nat.inj (coe_injective hm.symm))).elim

end TopologyByExample.Alpha.Labelled
