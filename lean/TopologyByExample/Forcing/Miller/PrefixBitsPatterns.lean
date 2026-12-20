/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.PrefixBitsForce
import Mathlib.Data.Set.Finite.Powerset
import Mathlib.Data.Fintype.EquivFin

/-!
# Finite sets of ground patterns

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

variable (M : CTM.{u}) {i z : ZFSet.{u}}

/-- Every external pattern of finite length has a matching ground subset. -/
theorem exists_match (hi : i ∈ ZFSet.omega) (x : ZFSet.{u}) :
    ∃ z ∈ powersetIn M.carrier i, Match i z x := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  clear hi
  induction n with
  | zero =>
    exact ⟨∅, (mem_powersetIn (empty_mem _)).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩,
      fun j hj ↦ (ZFSet.notMem_empty j hj).elim⟩
  | succ n ih =>
    obtain ⟨z, hz, h⟩ := ih
    have hn : zfNat n ∈ M.carrier := trans omega_mem (zfNat_mem_omega n)
    obtain ⟨hz, hs⟩ := (mem_powersetIn hn).mp hz
    rw [show zfNat (n + 1) = insert (zfNat n) (zfNat n) from rfl]
    by_cases hx : zfNat n ∈ x
    · refine ⟨insert (zfNat n) z, (mem_powersetIn (insert_mem hn hn)).mpr
        ⟨insert_mem hn hz, fun j hj ↦ ?_⟩, fun j hj ↦ ?_⟩
      · exact ZFSet.mem_insert_iff.mpr ((ZFSet.mem_insert_iff.mp hj).imp_right (fun h ↦ hs h))
      · rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
        · exact iff_of_true hx (ZFSet.mem_insert _ _)
        · rw [ZFSet.mem_insert_iff, h j hj, or_iff_right]
          exact fun he ↦ ZFSet.mem_irrefl _ (he ▸ hj)
    · refine ⟨z, (mem_powersetIn (insert_mem hn hn)).mpr
        ⟨hz, fun _ hj ↦ ZFSet.mem_insert_of_mem _ (hs hj)⟩, fun j hj ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
      · exact iff_of_false hx (fun h ↦ ZFSet.mem_irrefl _ (hs h))
      · exact h j hj


/-- Enumerate all the ground patterns by a finite type of universe zero. -/
theorem patterns (hi : i ∈ ZFSet.omega) :
    ∃ n : ℕ, ∃ e : Fin n → ZFSet.{u},
      ∀ z, z ∈ powersetIn M.carrier i ↔ ∃ j, e j = z := by
  classical
  have hf : {j | j ∈ i}.Finite := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    refine ((Set.finite_lt_nat n).image zfNat).subset fun j hj ↦ ?_
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hi hj)
    exact ⟨r, zfNat_mem_iff.mp hj, rfl⟩
  let X : Set ZFSet.{u} := {z | z ∈ powersetIn M.carrier i}
  have hx : X.Finite := by
    refine hf.powerset.of_injOn (f := fun z ↦ {j | j ∈ z}) ?_ ?_
    · exact fun _ h ↦ Set.mem_powerset
        (fun _ hj ↦ ((mem_powersetIn (trans omega_mem hi)).mp h).2 hj)
    · exact fun _ _ _ _ he ↦ ZFSet.ext (Set.ext_iff.mp he)
  let _ : Fintype X := hx.fintype
  let e := (Fintype.equivFin X).symm
  refine ⟨_, fun j ↦ (e j).val, fun z ↦ ⟨?_, ?_⟩⟩
  · intro hz
    exact ⟨e.symm ⟨z, hz⟩, congrArg Subtype.val (e.apply_symm_apply ⟨z, hz⟩)⟩
  · rintro ⟨j, rfl⟩
    exact (e j).property

end TopologyByExample.Forcing.MillerApprox
