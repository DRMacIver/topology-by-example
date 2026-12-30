/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Sizes
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Cardinal bounds for small supports and the Boolean coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints

/-- An uncountable regular cardinal bounding the compact coordinate. -/
structure Scale where
  /-- The cardinal itself. -/
  κ : Cardinal.{0}
  reg : κ.IsRegular
  unc : ℵ₀ < κ

namespace Scale

variable (t : Scale)

/-- The common index for avoidance, disjoint supports and cover selection. -/
abbrev Stage := Index t.κ

theorem mk_stage : #t.Stage = t.κ := mk_index _

/-- There are uncountably many stages. -/
instance : Uncountable t.Stage :=
  Cardinal.aleph0_lt_mk_iff.mp (t.unc.trans_eq t.mk_stage.symm)

/-- An upper bound for the number of ultrafilters carried by a set of
size at most κ. -/
def bound : Cardinal.{0} := 2 ^ ((2 : Cardinal.{0}) ^ t.κ)

theorem stage_le_bound : t.κ ≤ t.bound := by
  unfold bound
  exact (cantor _).le.trans (cantor _).le

theorem bound_infinite : ℵ₀ ≤ t.bound := t.unc.le.trans t.stage_le_bound

/-- The discrete set on which the ultrafilters are taken. -/
abbrev Atom := Index (2 ^ t.bound)

theorem mk_atom : #t.Atom = 2 ^ t.bound := mk_index _

theorem many_atoms : t.bound < #t.Atom := (cantor _).trans_eq t.mk_atom.symm

theorem atom_infinite : ℵ₀ ≤ #t.Atom := t.bound_infinite.trans t.many_atoms.le

/-- There are infinitely many atoms. -/
instance : Infinite t.Atom := aleph0_le_mk_iff.mp t.atom_infinite

end Scale

variable {X Y : Type} {κ : Cardinal.{0}}

theorem small_union (hκ : ℵ₀ ≤ κ) (hx : #X ≤ κ) {S : X → Set Y} (hs : ∀ i, #(S i) ≤ κ) :
    #(⋃ i, S i) ≤ κ :=
  (mk_iUnion_le S).trans (mul_le_of_le hκ hx (ciSup_le' hs))

/-- Repeat entries to write a nonempty set as a range. -/
theorem list_set {S : Set Y} (hs : #S ≤ #X) (hne : S.Nonempty) :
    ∃ f : X → Y, range f = S := by
  have := hne.to_subtype
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hs
  refine ⟨fun x ↦ (invFun e x).val, Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact (invFun e x).property
  intro y hy
  exact ⟨e ⟨y, hy⟩, congrArg Subtype.val (leftInverse_invFun e.injective _)⟩

namespace Scale

variable (t : Scale)

theorem small_functions (hx : #X ≤ t.bound) (hy : #Y ≤ #t.Atom) :
    #(X → Y) ≤ #t.Atom := by
  rw [mk_arrow, lift_id, lift_id]
  refine (power_le_power_right hy).trans ((power_le_power_left
    (aleph0_pos.trans_le t.atom_infinite |>.ne') hx).trans ?_)
  rw [t.mk_atom, ← power_mul, mul_eq_self t.bound_infinite]

/-- Each small set of atoms receives many copies of its membership test. -/
abbrev Column := (t.Stage → t.Atom) × t.Atom

theorem mk_column : #t.Column ≤ #t.Atom :=
  mk_pairs_le t.atom_infinite
    (t.small_functions (t.mk_stage.le.trans t.stage_le_bound) le_rfl) le_rfl

/-- A family of at most `t.bound` coordinates, together with proposed
answers and a value in the compact factor. -/
abbrev Request (K : Type) := K × (Index t.bound → t.Column) × (Index t.bound → Bool)

theorem mk_request {K : Type} (hk : #K ≤ #t.Atom) : #(t.Request K) ≤ #t.Atom :=
  mk_pairs_le t.atom_infinite hk (mk_pairs_le t.atom_infinite
    (t.small_functions (mk_index t.bound).le t.mk_column)
    (t.small_functions (mk_index t.bound).le (mk_le_aleph0.trans t.atom_infinite)))

end Scale

end

end TopologyByExample.StarUltrafilters
