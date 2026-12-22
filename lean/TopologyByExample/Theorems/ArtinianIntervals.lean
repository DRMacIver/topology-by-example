/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianConstructions
public import TopologyByExample.Theorems.ArtinianOrdinal
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.HasClosedPoint
import Mathlib.Tactic.TypeStar

/-!
# Two sheets of intervals over a well-order

On one sheet compare both endpoints in the given order. Between sheets
compare intervals only when the first ends strictly before the second
starts. The lower set topology is Artinian over a well-order, and a
later diagonal interval gives a common specialisation of any two points
if there is no greatest element.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample

/-- A closed interval in a linear order, on one of two sheets. -/
structure PairedInterval (A : Type*) [LinearOrder A] where
  /-- The sheet. -/
  sheet : Bool
  /-- The lower endpoint. -/
  lo : A
  /-- The upper endpoint. -/
  hi : A
  /-- The interval is nonempty. -/
  valid : lo ≤ hi

namespace PairedInterval

variable {A : Type*} [LinearOrder A]

@[ext] theorem ext {x y : PairedInterval A} (hb : x.sheet = y.sheet)
    (hl : x.lo = y.lo) (hh : x.hi = y.hi) : x = y := by
  cases x; cases y
  simp_all

instance : PartialOrder (PairedInterval A) where
  le x y := x.lo ≤ y.lo ∧ x.hi ≤ y.hi ∧ (x.sheet = y.sheet ∨ x.hi < y.lo)
  le_refl x := ⟨le_rfl, le_rfl, Or.inl rfl⟩
  le_trans x y z h k := by
    refine ⟨h.1.trans k.1, h.2.1.trans k.2.1, ?_⟩
    rcases h.2.2 with h' | h'
    · exact k.2.2.imp (Eq.trans h') (lt_of_le_of_lt h.2.1)
    exact Or.inr (h'.trans_le k.1)
  le_antisymm x y h k := ext
    (h.2.2.resolve_right (not_lt.mpr (y.valid.trans k.2.1)))
    (h.1.antisymm k.1) (h.2.1.antisymm k.2.1)

/-- The order compares endpoints, requiring strict separation on different sheets. -/
theorem le_iff {x y : PairedInterval A} :
    x ≤ y ↔ x.lo ≤ y.lo ∧ x.hi ≤ y.hi ∧ (x.sheet = y.sheet ∨ x.hi < y.lo) := Iff.rfl

/-- A strict gap suffices, regardless of the sheets. -/
theorem le_of_gap {x y : PairedInterval A} (h : x.hi < y.lo) : x ≤ y :=
  ⟨x.valid.trans h.le, h.le.trans y.valid, Or.inr h⟩

instance : TopologicalSpace (PairedInterval A) := Topology.lowerSet _

instance : Topology.IsLowerSet (PairedInterval A) := ⟨rfl⟩

/-- In the lower topology specialisation is precisely the interval order. -/
theorem spec {x y : PairedInterval A} : x ⤳ y ↔ x ≤ y :=
  Topology.IsLowerSet.specializes_iff_le

/-- The singleton interval at the given point on a chosen sheet. -/
def diagonal (b : Bool) (t : A) : PairedInterval A := ⟨b, t, t, le_rfl⟩

/-- The intervals with least lower endpoint on a chosen sheet. -/
def spine [OrderBot A] (b : Bool) (t : A) : PairedInterval A := ⟨b, ⊥, t, bot_le⟩

instance [Nonempty A] : Nonempty (PairedInterval A) := ⟨diagonal false (Classical.arbitrary A)⟩

/-- Recording both endpoints and the sheet is injective. -/
theorem injective : Function.Injective (fun x : PairedInterval A ↦ (x.sheet, x.lo, x.hi)) :=
  fun _ _ h ↦ ext (congrArg Prod.fst h) (congrArg (fun p ↦ p.2.1) h)
    (congrArg (fun p ↦ p.2.2) h)

/-- The interval space has the same infinite cardinality as its underlying order. -/
theorem cardinality [Infinite A] : #(PairedInterval A) = #A := by
  have ha := aleph0_le_mk A
  refine le_antisymm ((mk_le_of_injective (injective (A := A))).trans ?_)
    (mk_le_of_injective (f := diagonal false) (fun _ _ h ↦ congrArg hi h))
  rw [mk_prod, mk_prod, lift_id, lift_uzero, Cardinal.mul_eq_self ha]
  exact (Cardinal.mul_le_max _ _).trans (max_le (max_le
    ((Cardinal.lift_lt_aleph0.mpr (mk_lt_aleph0_iff.mpr inferInstance)).le.trans ha)
    le_rfl) ha)

instance [WellFoundedLT A] : ArtinianSpace (PairedInterval A) := by
  let : TopologicalSpace A := Topology.lowerSet _
  have : Topology.IsLowerSet A := ⟨rfl⟩
  have : ArtinianSpace A := OrdinalLower.artinian
  have : ArtinianSpace (A × A) := ArtinianSpace.prod
  let : TopologicalSpace Bool := ⊥
  have : DiscreteTopology Bool := ⟨rfl⟩
  have : ArtinianSpace Bool := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens Bool))
  have h : ArtinianSpace (Bool × A × A) := ArtinianSpace.prod
  apply ArtinianSpace.iff_wellQuasiOrdered.mpr
  intro f
  obtain ⟨i, j, hij, hs⟩ := ArtinianSpace.iff_wellQuasiOrdered.mp h
    (fun n ↦ ((f n).sheet, (f n).lo, (f n).hi))
  obtain ⟨hb, ht⟩ := specializes_prod.mp hs
  obtain ⟨hl, hh⟩ := specializes_prod.mp ht
  exact ⟨i, j, hij, spec.mpr ⟨Topology.IsLowerSet.specializes_iff_le.mp hl,
    Topology.IsLowerSet.specializes_iff_le.mp hh, Or.inl hb.eq⟩⟩

/-- Each sheet has a cofinal diagonal. -/
theorem cofinal [NoMaxOrder A] (b : Bool) (x : PairedInterval A) :
    ∃ t : A, x ≤ diagonal b t := by
  obtain ⟨t, ht⟩ := exists_gt x.hi
  exact ⟨t, le_of_gap ht⟩

/-- There is no closed point when the order has no last element. -/
theorem no_closed [NoMaxOrder A] : ¬HasClosedPoint (PairedInterval A) := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isClosed
  obtain ⟨t, ht⟩ := exists_gt x.hi
  have he : diagonal false t = x :=
    (spec.mpr (le_of_gap ht)).mem_closed hx (mem_singleton _)
  exact ht.ne (congrArg hi he).symm

/-- A later diagonal gives a common specialisation. -/
theorem ultraconnected [NoMaxOrder A] : UltraconnectedSpace (PairedInterval A) := by
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ?_
  obtain ⟨t, ht⟩ := exists_gt (max x.hi y.hi)
  exact ⟨diagonal false t, spec.mpr (le_of_gap ((le_max_left _ _).trans_lt ht)),
    spec.mpr (le_of_gap ((le_max_right _ _).trans_lt ht))⟩

end PairedInterval

end TopologyByExample
