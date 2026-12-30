/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Roots

/-!
# Choosing one earlier neighbourhood at a time

After finitely many choices the remainder is again a compact open neighbourhood
of the centre. Choose its first other point in a fixed enumeration and remove
a previously constructed basic neighbourhood of that point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Roots

variable {X : Type} [TopologicalSpace X] {R : Roots X} {x : X}

/-- A possible remainder at a finite stage. -/
structure Remainder (R : Roots X) (x : X) where
  /-- Its points. -/
  set : Set X
  /-- The centre must remain. -/
  mem : x ∈ set
  /-- Openness. -/
  opened : IsOpen set
  /-- Compactness. -/
  compact : IsCompact set
  /-- No other points are added. -/
  subset : set ⊆ R.patch x

/-- Initial numbering of the patch, arbitrary off the patch. -/
def number (R : Roots X) (x : X) : X → ℕ := by
  classical
  have := (R.countable x).to_subtype
  exact fun y ↦ if h : y ∈ R.patch x then (Countable.exists_injective_nat (R.patch x)).choose
    ⟨y, h⟩ else 0

theorem number_inj (R : Roots X) (x : X) : InjOn (R.number x) (R.patch x) := by
  intro u hu v hv he
  have := (R.countable x).to_subtype
  simp only [number, dite_eq_left hu, dite_eq_left hv] at he
  exact congrArg Subtype.val ((Countable.exists_injective_nat (R.patch x)).choose_spec he)

namespace Remainder

variable (V : R.Remainder x) (h : x ∉ leaves X)

theorem nontrivial (V : R.Remainder x) (h : x ∉ leaves X) : (V.set \ {x}).Nonempty := by
  by_contra hn
  have he : V.set = {x} := Subset.antisymm
    (fun y hy ↦ by_contra fun ne ↦ hn ⟨y, hy, ne⟩)
    (singleton_subset_iff.mpr V.mem)
  exact h (show IsOpen ({x} : Set X) by rw [← he]; exact V.opened)

theorem first_exists (V : R.Remainder x) (h : x ∉ leaves X) :
    ∃ y ∈ V.set \ {x}, ∀ z ∈ V.set \ {x}, R.number x y ≤ R.number x z := by
  obtain ⟨_, ⟨y, hy, rfl⟩, hm⟩ := Nat.lt_wfRel.wf.has_min
    (R.number x '' (V.set \ {x})) ((V.nontrivial h).image _)
  exact ⟨y, hy, fun z hz ↦ not_lt.mp (hm _ (mem_image_of_mem _ hz))⟩

/-- The first remaining point, omitting the centre. -/
def first (V : R.Remainder x) (h : x ∉ leaves X) : X := (V.first_exists h).choose

theorem first_mem : V.first h ∈ V.set := (V.first_exists h).choose_spec.1.1

theorem first_ne : V.first h ≠ x := (V.first_exists h).choose_spec.1.2

theorem first_min {y : X} (hy : y ∈ V.set) (hne : y ≠ x) :
    R.number x (V.first h) ≤ R.number x y :=
  (V.first_exists h).choose_spec.2 y ⟨hy, hne⟩

theorem first_lower : R.lower (V.first h) x :=
  R.before x _ (V.subset (V.first_mem h)) (V.first_ne h)

variable [T2Space X] (E : R.Earlier x)

/-- Earlier row at the chosen point. -/
abbrev previous (V : R.Remainder x) (h : x ∉ leaves X) (E : R.Earlier x) : Row (V.first h) :=
  E _ (V.first_lower h)

theorem small (V : R.Remainder x) (h : x ∉ leaves X) (E : R.Earlier x) :
    ∃ n, (V.previous h E).K n ⊆ V.set \ {x} :=
  (V.previous h E).refine _ ((V.opened.sdiff isClosed_singleton).mem_nhds
    ⟨V.first_mem h, V.first_ne h⟩)

/-- Index of an earlier basic neighbourhood to be removed. -/
def index (V : R.Remainder x) (h : x ∉ leaves X) (E : R.Earlier x) : ℕ :=
  (V.small h E).choose

/-- The set chosen at this step. -/
abbrev part (V : R.Remainder x) (h : x ∉ leaves X) (E : R.Earlier x) : Set X :=
  (V.previous h E).K (V.index h E)

theorem part_subset : V.part h E ⊆ V.set \ {x} := (V.small h E).choose_spec

theorem first_part : V.first h ∈ V.part h E := (V.previous h E).mem _

/-- Delete the chosen neighbourhood. -/
def next (V : R.Remainder x) (h : x ∉ leaves X) (E : R.Earlier x) : R.Remainder x where
  set := V.set \ V.part h E
  mem := ⟨V.mem, fun hp ↦ (V.part_subset h E hp).2 rfl⟩
  opened := V.opened.sdiff ((V.previous h E).compact _).isClosed
  compact := V.compact.diff ((V.previous h E).opened _)
  subset := sdiff_subset.trans V.subset

theorem first_lt :
    R.number x (V.first h) < R.number x ((V.next h E).first h) := by
  have hu := (V.next h E).first_mem h
  refine lt_of_le_of_ne (V.first_min h hu.1 ((V.next h E).first_ne h)) ?_
  intro he
  have he' := R.number_inj x (V.subset (V.first_mem h)) (V.subset hu.1) he
  exact hu.2 (he' ▸ V.first_part h E)

end Remainder

end Roots

end TopologyByExample.HalfLineBridges
