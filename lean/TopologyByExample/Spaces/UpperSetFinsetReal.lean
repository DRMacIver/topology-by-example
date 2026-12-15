/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Metacompactness
public import Mathlib.Topology.Order.UpperLowerSetTopology

/-!
# A ccc metacompact space that is not Lindelöf

The space is the set of nonempty finite sets of real numbers, ordered by inclusion, with the
upper set topology (the open sets are the upward closed sets).

* Any two nonempty open sets meet (they both contain the union of one member of each), so every
  family of pairwise disjoint nonempty open sets has at most one member.
* The principal upper sets `Ici s` refine every open cover, and a point `t` lies in `Ici s` only
  for the finitely many `s ⊆ t`: the space is metacompact.
* The open cover by the sets `Ici {a}` has no countable subcover, since `{a}` lies only in
  `Ici {a}`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.UpperSetFinsetReal

/-- Nonempty finite sets of real numbers. -/
def Space : Type := {s : Finset ℝ // s.Nonempty}

/-- Inclusion of finite sets. -/
instance : PartialOrder Space := inferInstanceAs (PartialOrder {s : Finset ℝ // s.Nonempty})

/-- The upper set topology. -/
instance : TopologicalSpace Space := Topology.upperSet Space

/-- The open sets are the upper sets. -/
theorem isOpen_iff {s : Set Space} : IsOpen s ↔ IsUpperSet s := Iff.rfl

/-- Two nonempty open sets meet. -/
theorem inter_nonempty {s t : Set Space} (hs : IsOpen s) (ht : IsOpen t) (hs' : s.Nonempty)
    (ht' : t.Nonempty) : (s ∩ t).Nonempty := by
  obtain ⟨a, ha⟩ := hs'
  obtain ⟨b, hb⟩ := ht'
  let c : Space := ⟨a.val ∪ b.val, a.property.mono Finset.subset_union_left⟩
  exact ⟨c, isOpen_iff.1 hs (show a.val ⊆ c.val from Finset.subset_union_left) ha,
    isOpen_iff.1 ht (show b.val ⊆ c.val from Finset.subset_union_right) hb⟩

/-- The countable chain condition. -/
theorem ccc : ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  intro S hS hd
  refine Set.Subsingleton.countable fun s hs t ht ↦ ?_
  by_contra hne
  obtain ⟨x, hx⟩ := inter_nonempty (hS s hs).1 (hS t ht).1 (hS s hs).2 (hS t ht).2
  exact (Set.disjoint_left.1 (hd hs ht hne)) hx.1 hx.2

/-- The elements below a point form a finite set. -/
theorem finite_Iic (y : Space) : (Iic y).Finite := by
  have : Iic y ⊆ Subtype.val ⁻¹' (y.val.powerset : Set (Finset ℝ)) := fun x hx ↦
    Finset.mem_powerset.2 (show x.val ⊆ y.val from hx)
  exact ((y.val.powerset.finite_toSet).preimage Subtype.val_injective.injOn).subset this

/-- The space is metacompact. -/
theorem metacompactSpace : MetacompactSpace Space := by
  refine ⟨fun U hU hcov ↦ ?_⟩
  refine ⟨{v | ∃ x, v = Ici x ∧ ∃ u ∈ U, x ∈ u}, ?_, ?_, ?_, ?_⟩
  · rintro v ⟨x, rfl, -⟩
    exact isOpen_iff.2 (IsUpperSet.Ici _)
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu, hx⟩ := mem_sUnion.1 (hcov ▸ mem_univ x)
    exact mem_sUnion.2 ⟨Ici x, ⟨x, rfl, u, hu, hx⟩, self_mem_Ici⟩
  · intro y
    have hfin : ((fun x ↦ Ici x) '' Iic y).Finite := (finite_Iic y).image _
    refine (hfin.preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨v, x, rfl, -⟩ (hy : y ∈ Ici x)
    exact ⟨x, hy, rfl⟩
  · rintro v ⟨x, rfl, u, hu, hx⟩
    exact ⟨u, hu, fun z hz ↦ isOpen_iff.1 (hU u hu) hz hx⟩

/-- The singleton `{a}` as a point of the space. -/
def single (a : ℝ) : Space := ⟨{a}, Finset.singleton_nonempty a⟩

/-- The space is not Lindelöf. -/
theorem not_lindelofSpace : ¬ LindelofSpace Space := by
  intro h
  obtain ⟨r, hr, hcov⟩ := (isLindelof_univ (X := Space)).elim_countable_subcover
    (fun a : ℝ ↦ Ici (single a)) (fun _ ↦ isOpen_iff.2 (IsUpperSet.Ici _))
    (fun x _ ↦ by
      obtain ⟨a, ha⟩ := x.property
      exact mem_iUnion.2 ⟨a, (show ({a} : Finset ℝ) ⊆ x.val from Finset.singleton_subset_iff.2 ha)⟩)
  obtain ⟨a, ha⟩ : ∃ a, a ∉ r := by
    by_contra hall
    push Not at hall
    exact Cardinal.not_countable_real (hr.mono fun a _ ↦ hall a)
  obtain ⟨b, hb, hab⟩ := mem_iUnion₂.1 (hcov (mem_univ (single a)))
  have : b = a := by
    have h' : ({b} : Finset ℝ) ⊆ {a} := hab
    simpa using h'
  exact ha (this ▸ hb)

end TopologyByExample.UpperSetFinsetReal
