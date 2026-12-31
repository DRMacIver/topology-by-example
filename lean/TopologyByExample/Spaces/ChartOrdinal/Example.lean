/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrdinal.Cozero
public import TopologyByExample.Spaces.GoodManifoldPart01
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# The ordinal example and its countable clopen initial segments

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

open GoodManifold OrdinalCombinatorics Order

open GoodDowker

variable (G : ClubGuessingStarSequence) (S : StationaryLevels)

/-- Good's topology for a given set of ladders and stationary levels. -/
abbrev Example := Space G S.level

/-- The enumeration by countable ordinals. -/
def enum : Index ≃ Example G S := Equiv.refl _

/-- The underlying set has cardinality ℵ₁. -/
theorem cardinality : Cardinal.mk (Example G S) = Cardinal.aleph 1 := by
  rw [← Cardinal.mk_congr (enum G S)]
  simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0

/-- The ordinal example is uncountable. -/
theorem uncountable : Uncountable (Example G S) :=
  not_countable_iff.mp fun hc ↦ Cardinal.aleph0_lt_aleph_one.not_ge
    ((cardinality G S).symm.trans_le (Cardinal.mk_le_aleph0_iff.mpr hc))

/-- Club guessing forces any two uncountable closed sets to intersect. -/
theorem intersects : ClosedIntersection (Example G S) :=
  fun _ _ ha hb ↦ closed_inter_nonempty G S ha hb

/-- Proper initial segments ending at a given ordinal are clopen. -/
theorem initial_clopen (c : Index) : IsClopen (enum G S '' Iic c) := by
  have he : enum G S '' Iic c = {x : Example G S | (x : Index) ≤ c} := by
    ext x
    exact ⟨by rintro ⟨z,hz,rfl⟩; exact hz, fun hx ↦ ⟨x,hx,rfl⟩⟩
  exact he.symm ▸ isClopen_initial G S.level c

/-- Every countable set lies in a countable clopen initial segment. -/
theorem clopen_cover (A : Set (Example G S)) (ha : A.Countable) :
    ∃ K : Set (Example G S), K.Countable ∧ IsClopen K ∧ A ⊆ K := by
  obtain ⟨b,hb⟩ := exists_bound_of_countable (show (A : Set Index).Countable from ha)
  refine ⟨_, ?_, isClopen_initial G S.level b, fun x hx ↦ (show (x : Index) ≤ b from (hb hx).le)⟩
  exact countable_coe_iff.mp (countable_initial G S.level b)

/-- The cover by proper clopen initial segments has no countable
subfamily with dense union. -/
theorem not_weak : ¬ WeaklyLindelofSpace (Example G S) := by
  intro _
  obtain ⟨D,hd,he⟩ := WeaklyLindelofSpace.elim
    (fun b : Index ↦ {x : Example G S | (x : Index) ≤ b})
    (isOpen_initial G S.level) (fun x ↦ ⟨x,show (x : Index) ≤ x from le_rfl⟩)
  obtain ⟨b,hb⟩ := exists_bound_of_countable hd
  have hl : ∀ x : Example G S, (x : Index) ≤ b := by
    intro x
    refine closure_minimal ?_ (isClopen_initial G S.level b).isClosed (he x)
    rintro y hy
    obtain ⟨z,hz,hy'⟩ := mem_iUnion₂.mp hy
    exact (show (y : Index) ≤ z from hy').trans (hb hz).le
  exact (lt_next b).not_ge (hl (next b))

/-- The ordinary ordinal topology is coarser, giving a continuous
bijection to the first uncountable ordinal. -/
theorem continuous_enum_inverse :
    Continuous (indexEquiv ∘ (enum G S).symm) := by
  refine OrderTopology.continuous_iff.mpr fun b ↦ ⟨?_, ?_⟩
  · have he : (indexEquiv ∘ (enum G S).symm) ⁻¹' Ioi b =
        {x : Example G S | indexEquiv.symm b < (x : Index)} := by
      ext x
      let z : Index := x
      change b < indexEquiv z ↔ indexEquiv.symm b < z
      rw [← indexEquiv.lt_iff_lt (x := indexEquiv.symm b), indexEquiv.apply_symm_apply]
    rw [he]
    exact isOpen_tail G S.level _
  intro x hx
  exact ⟨0, fun y hy ↦ (indexEquiv.monotone (basic_le G S.level hy)).trans_lt hx⟩

end TopologyByExample.ChartOrdinal
