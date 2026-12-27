/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsCompact
public import Mathlib.Topology.DerivedSet

/-!
# The Cantor–Bendixson derivatives of a band

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

variable {D : Type} [Infinite D] {k n : ℕ}

/-- Every neighbourhood of a nonmaximal point contains a one-element extension. -/
theorem adds_one (x : Point D k n) (hx : x.val.card < n)
    {U : Set (Point D k n)} (hu : U ∈ 𝓝 x) :
    ∃ y ∈ U, x.val ⊆ y.val ∧ y.val.card = x.val.card + 1 := by
  classical
  obtain ⟨F, hf⟩ := control hu
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset (F ∪ x.val)
  have hi' := not_or.mp (mt Finset.mem_union.mpr hi)
  have he := Finset.card_insert_of_notMem hi'.2
  refine ⟨⟨insert i x.val, x.lower.trans ((Nat.le_succ _).trans_eq he.symm),
    he.le.trans hx⟩, hf _ ?_, Finset.subset_insert _ _, he⟩
  exact fun d hd ↦ Finset.mem_insert.trans (or_iff_right (ne_of_mem_of_not_mem hd hi'.1))

/-- The r-th derived set consists precisely of the elements with room
for at least r more coordinates. -/
theorem derivative (r : ℕ) :
    derivedSet^[r] (univ : Set (Point D k n)) = {x | x.val.card + r ≤ n} := by
  induction r with
  | zero => exact Set.ext fun x ↦ iff_of_true (mem_univ _) x.upper
  | succ r ih =>
    rw [Function.iterate_succ_apply', ih]
    ext x
    rw [mem_derivedSet, accPt_iff_nhds]
    change _ ↔ x.val.card + r.succ ≤ n
    constructor
    · intro h
      obtain ⟨y, ⟨hxy, hy⟩, hne⟩ :=
        h _ ((clopen x.val).isOpen.mem_nhds (Finset.Subset.refl _))
      have hl : x.val.card < y.val.card :=
        lt_of_not_ge fun he ↦ hne (Point.ext (Finset.eq_of_subset_of_card_le hxy he).symm)
      change y.val.card + r ≤ n at hy
      omega
    intro h U hu
    obtain ⟨y, hy, _, he⟩ := adds_one x (by omega) hu
    refine ⟨y, ⟨hy, show y.val.card + r ≤ n by omega⟩, ?_⟩
    rintro rfl
    omega

/-- The first empty derivative occurs just after the bottom level. -/
theorem height (h : k ≤ n) :
    (derivedSet^[n - k] (univ : Set (Point D k n))).Nonempty ∧
      derivedSet^[n - k + 1] (univ : Set (Point D k n)) = ∅ := by
  rw [derivative, derivative]
  obtain ⟨s, _, hs⟩ := (infinite_univ (α := D)).exists_subset_card_eq k
  refine ⟨⟨⟨s, hs.ge, hs.le.trans h⟩, show s.card + (n - k) ≤ n by omega⟩, ?_⟩
  refine eq_empty_of_forall_notMem fun x ↦ ?_
  change ¬x.val.card + (n - k + 1) ≤ n
  have := x.lower
  omega

end Point

end TopologyByExample.FiniteLevels
