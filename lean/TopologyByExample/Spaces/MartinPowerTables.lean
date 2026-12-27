/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic

/-!
# Finite tables on binary coordinate labels

The labels on finitely many coordinates become distinct after
retaining a finite set of bits. The family of all such tables
is no larger than the cardinal bound on bits and entries.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open Cardinal

namespace Table

universe u

variable {I B D : Type u}

/-- A finite list of coordinates and a table of outputs for their binary patterns. -/
abbrev Code (B D : Type u) := Σ S : Finset B, (S → Bool) → D

theorem size {κ : Cardinal.{u}} [Infinite B] (hk : ℵ₀ ≤ κ) (hb : #B ≤ κ) (hd : #D ≤ κ) :
    #(Code B D) ≤ κ := by
  classical
  rw [Code, mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans (Cardinal.mul_le_of_le hk ?_ (ciSup_le' ?_))
  · rwa [mk_finset_of_infinite]
  intro S
  rw [mk_arrow, lift_id, lift_id, mk_fintype (S → Bool), power_natCast]
  exact (pow_le_pow_left' hd _).trans (power_nat_le hk)

theorem restrict (e : I → B → Bool) (he : Injective e) (F : Finset I) [Nonempty B] :
    ∃ S : Finset B, Injective (fun (i : F) (j : S) ↦ e i j) := by
  classical
  have edge (p : F × F) : ∃ j, p.1 ≠ p.2 → e p.1 j ≠ e p.2 j := by
    by_cases h : p.1 = p.2
    · exact ⟨Classical.arbitrary B, fun he ↦ (he h).elim⟩
    obtain ⟨j, hj⟩ := Function.ne_iff.mp (he.ne (Subtype.val_injective.ne h))
    exact ⟨j, fun _ ↦ hj⟩
  choose cut hc using edge
  refine ⟨Finset.univ.image cut, fun i j hij ↦ ?_⟩
  by_contra h
  exact hc (i, j) h (congrFun hij ⟨cut (i, j), Finset.mem_image_of_mem _
    (Finset.mem_univ _)⟩)

/-- The table entry for the restriction of the code of an index. -/
def read (e : I → B → Bool) (t : Code B D) (i : I) : D :=
  t.2 fun j ↦ e i j

theorem write (e : I → B → Bool) (he : Injective e) (F : Finset I) [Nonempty B] [Nonempty D]
    (d : F → D) : ∃ t : Code B D, ∀ i : F, read e t i = d i := by
  obtain ⟨S, hS⟩ := restrict e he F
  exact ⟨⟨S, extend (fun (i : F) (j : S) ↦ e i j) d (fun _ ↦ Classical.arbitrary D)⟩,
    hS.extend_apply d (fun _ ↦ Classical.arbitrary D)⟩

end Table

end TopologyByExample.MartinPower
