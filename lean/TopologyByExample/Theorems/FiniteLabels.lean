/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PartialLabels
import all TopologyByExample.Theorems.PartialLabels
import all TopologyByExample.Theorems.LabelCover
import Mathlib.Tactic.TypeStar

/-!
# The finite supports in the partial-label covering

The group action preserves each support. The contraction adds at most
the successors of the original positions and the first position, so it
also preserves finiteness of the support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FiniteLabels

/-- Nonempty partial sequences of finite support, with the subspace topology. -/
abbrev Total (G : Type*) := {x : PartialLabels.Total G // {n | x.val n ≠ none}.Finite}

variable {G : Type*}

/-- A single label condition on the finite supports. -/
def slice (n : ℕ) (a : G) : Set (Total G) := Subtype.val ⁻¹' PartialLabels.slice n a

theorem open_slice (n : ℕ) (a : G) : IsOpen (slice n a) :=
  (PartialLabels.open_slice n a).preimage continuous_subtypeVal

/-- The sequence carrying only the identity label at coordinate zero. -/
def first (G : Type*) [One G] : Total G :=
  ⟨PartialLabels.first G, by
    refine (finite_singleton 0).subset ?_
    rintro (_ | n) hn
    · exact rfl
    · exact (hn rfl).elim⟩

instance [One G] : Nonempty (Total G) := ⟨first G⟩

variable [Group G]

instance : MulAction G (Total G) where
  smul g x := ⟨g • x.val, by simpa [PartialLabels.smul_val] using x.property⟩
  one_smul x := Subtype.ext (one_smul _ _)
  mul_smul g h x := Subtype.ext (mul_smul g h x.val)

theorem smul_val (g : G) (x : Total G) (n : ℕ) :
    (g • x).val.val n = (x.val.val n).map (g * ·) := rfl

/-- Orbits of the nonempty finite partial sequences under a common left translation. -/
abbrev Space (G : Type*) [Group G] := Quotient (MulAction.orbitRel G (Total G))

/-- The projection to the orbit space. -/
def project : Total G → Space G := Quotient.mk _

/-- Intersecting a sheet of the partial-label covering with the finite supports
still separates all of its translates. -/
theorem quotient_covering : IsQuotientCoveringMap (project (G := G)) G where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := by
    have h := PartialLabels.quotient_covering.continuous_const_smul g
    exact (h.comp continuous_subtypeVal).subtype_mk _
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint x := by
    obtain ⟨U, hu, hd⟩ := PartialLabels.quotient_covering.disjoint x.val
    refine ⟨Subtype.val ⁻¹' U, continuous_subtypeVal.continuousAt.preimage_mem_nhds hu, ?_⟩
    rintro g ⟨_, ⟨y, hy, rfl⟩, hg⟩
    exact hd g ⟨_, ⟨y.val, hy, rfl⟩, hg⟩

private theorem move_finite (t : I) (x : Total G) :
    {n | (PartialLabels.move (t, x.val)).val n ≠ none}.Finite := by
  refine ((x.property.union (x.property.image Nat.succ)).insert 0).subset ?_
  rintro (_ | n) hn
  · exact Or.inl rfl
  right
  by_cases h : x.val.val (n + 1) = none
  · refine Or.inr ⟨n, ?_, rfl⟩
    intro he
    exact hn (by simp [PartialLabels.move, PartialLabels.entry, PartialLabels.replacement, h, he])
  · exact Or.inl h

/-- The shift contraction of the partial sequences restricts to the finite supports. -/
theorem contractible : ContractibleSpace (Total G) := by
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨first G, ⟨{
    toFun := fun z ↦ ⟨_, move_finite z.1 z.2⟩
    continuous_toFun := (PartialLabels.continuous_move.comp
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
    map_zero_left := ?_
    map_one_left := fun x ↦ Subtype.ext (PartialLabels.Total.ext
      (funext (PartialLabels.entry_one x.val)))
  }⟩⟩
  intro x
  refine Subtype.ext (PartialLabels.Total.ext (funext fun n ↦ ?_))
  change PartialLabels.entry (0, x.val) n = x.val.val n
  simp [PartialLabels.entry, LabelCover.cut_pos]

end TopologyByExample.FiniteLabels
