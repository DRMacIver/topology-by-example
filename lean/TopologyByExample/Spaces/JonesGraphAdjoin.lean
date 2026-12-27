/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphPieces
public import Mathlib.Tactic.Abel

/-!
# Adding one point to a partial Jones graph

In the linear case an equality of the new first coordinates with
unequal coefficients would put the fresh coordinate in the old
projection. Equal coefficients reduce to an old equality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Cardinal

/-- The one-point extension, with or without rational combinations. -/
def grow {V : Type} [AddCommGroup V] [Module ℚ V] (m : Mode) (S : Set V) (x : V) : Set V :=
  match m with
  | .rigid => insert x S
  | .linear => {v | ∃ u ∈ S, ∃ r : ℚ, u + r • x = v}

namespace PartialGraph

variable {m : Mode} (p : PartialGraph m)

theorem included (a : Plane) : p.graph ⊆ grow m p.graph a := by
  cases m
  · exact subset_insert _ _
  intro x hx
  exact ⟨x, hx, 0, by simp⟩

theorem added (a : Plane) : a ∈ grow m p.graph a := by
  cases m
  · exact mem_insert _ _
  exact ⟨0, p.zero, 1, by simp⟩

theorem first (a : Plane) :
    Prod.fst '' grow m p.graph a ⊆ grow m (Prod.fst '' p.graph) a.1 := by
  cases m
  · simp [grow]
  rintro _ ⟨_, ⟨u, hu, r, rfl⟩, rfl⟩
  exact ⟨u.1, mem_image_of_mem _ hu, r, rfl⟩

theorem bound {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) (hp : #p.graph ≤ κ) (a : Plane) :
    #(grow m p.graph a) ≤ κ := by
  cases m
  · exact mk_insert_le.trans (add_le_of_le hk hp (one_le_aleph0.trans hk))
  let f (z : p.graph × ℚ) : Plane := z.1.val + z.2 • a
  have he : grow .linear p.graph a ⊆ range f := by
    rintro _ ⟨x, hx, r, rfl⟩
    exact ⟨(⟨x, hx⟩, r), rfl⟩
  refine (mk_le_mk_of_subset he).trans (mk_range_le.trans ?_)
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le hk hp ((mk_le_aleph0_iff.mpr inferInstance).trans hk)

theorem linear_grow (a : Plane) (h : m = .linear) : Linear (grow m p.graph a) := by
  subst m
  rintro _ ⟨u, hu, r, rfl⟩ _ ⟨v, hv, s, rfl⟩ t
  refine ⟨_, p.linear rfl _ hu _ hv t, r + t * s, ?_⟩
  rw [add_smul, mul_smul, smul_add]
  abel

theorem single_grow {a : Plane} (ha : a.1 ∉ Prod.fst '' p.graph) :
    Single (grow m p.graph a) := by
  cases m
  · rintro x (rfl | hx) y (rfl | hy) he
    · rfl
    · exact (ha ⟨y, hy, he.symm⟩).elim
    · exact (ha ⟨x, hx, he⟩).elim
    exact p.single hx hy he
  rintro _ ⟨u, hu, r, rfl⟩ _ ⟨v, hv, s, rfl⟩ he
  change u.1 + r • a.1 = v.1 + s • a.1 at he
  by_cases hr : r = s
  · subst r
    rw [p.single hu hv (add_right_cancel he)]
  have ht : (r - s) • a.1 = v.1 - u.1 := by
    rw [sub_smul, sub_eq_sub_iff_add_eq_add, add_comm _ u.1, he]
  have hm : v - u ∈ p.graph := by
    simpa [sub_eq_add_neg] using p.linear rfl v hv u hu (-1)
  apply (ha _).elim
  refine ⟨_, p.linear rfl _ p.zero _ hm (r - s)⁻¹, ?_⟩
  change 0 + (r - s)⁻¹ • (v.1 - u.1) = a.1
  rw [zero_add, ← ht, inv_smul_smul₀ (sub_ne_zero.mpr hr)]

end PartialGraph

end TopologyByExample.JonesGraph
