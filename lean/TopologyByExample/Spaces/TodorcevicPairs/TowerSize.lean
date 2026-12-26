/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.TowerSpace
public import TopologyByExample.Spaces.TodorcevicPairs.TowerPower

/-!
# An upper bound for the tower compactum

Each point is determined by its restriction to a bounded initial segment of the tower.
Each such segment has fewer indices than the tower number, allowing at most continuum many
restrictions. There are at most continuum many possible bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Cardinal
open scoped Ordinal

namespace TopologyByExample.TodorcevicPairs.Tower

private def level (i : Index) : Set (Index → Bool) :=
  {x | ∀ j ∈ support x, j < i}

private theorem card_level (i : Index) : #(level i) ≤ 𝔠 := by
  have hi : #(Iio i) < 𝔱 := by
    have h : Cardinal.ord #Index = typeLT Index := by
      rw [mk_toType_towerLength, ord_towerNumber, Ordinal.type_toType]
    exact (mk_Iio_lt i h).trans_eq mk_toType_towerLength
  let r (x : level i) (j : Iio i) := x.val j.val
  have hr : Function.Injective r := by
    intro x y h
    apply Subtype.ext
    funext j
    by_cases hj : j < i
    · exact congrFun h ⟨j, hj⟩
    have he (z : level i) : z.val j = false :=
      Bool.eq_false_iff.mpr fun h ↦ hj (z.property j h)
    exact (he x).trans (he y).symm
  exact (mk_le_of_injective hr).trans (Branch.card_le_continuum hi)

/-- There are at most continuum many points in the tower compactum. -/
public theorem cardinality_le : #Space ≤ 𝔠 := by
  have h : carrier ⊆ ⋃ i, level i := fun _ hx ↦
    mem_iUnion.mpr (Allowed.bounded hx)
  have hi : #Index ≤ 𝔠 := mk_toType_towerLength.le.trans towerNumber_le_continuum
  exact (mk_le_mk_of_subset h).trans ((mk_iUnion_le level).trans
    ((mul_le_mul' hi (ciSup_le' card_level)).trans_eq (mul_eq_self aleph0_le_continuum)))

end TopologyByExample.TodorcevicPairs.Tower
