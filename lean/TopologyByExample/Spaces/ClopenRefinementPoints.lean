/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ClopenRefinementCylinders
public import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Data.Finset.Lattice.Fold

/-!
# The points and their initial coordinates

The points are nonempty finite sets of triples. A triple of greatest height
supplies a label and a color. By inserting a single fresh high triple, one can
prescribe both without changing any given finite list of membership tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal Function

namespace TopologyByExample.ClopenRefinement

/-- A height, a label for a dense set, and a color for the auxiliary coordinates. -/
abbrev Mark (A : Type) := ℕ × A × A

/-- A point is determined by its nonempty finite support. -/
@[ext] structure Point (A : Type) where
  /-- The membership coordinates at which the point is positive. -/
  support : Finset (Mark A)
  /-- Omitting the empty support makes the singletons a closed discrete set. -/
  nonempty : support.Nonempty

variable {A J : Type}

/-- A point supported by a single triple. -/
def single (m : Mark A) : Point A := ⟨{m}, Finset.singleton_nonempty _⟩

/-- The singleton supports give a copy of the index set. -/
theorem single_injective : Injective (single (A := A)) :=
  fun _ _ he ↦ Finset.singleton_injective (congrArg Point.support he)

instance [Infinite A] : Infinite (Point A) :=
  Infinite.of_injective single single_injective

/-- The markers have the same cardinality as the infinite set of labels. -/
theorem mk_mark (A : Type) [Infinite A] : #(Mark A) = #A := by
  simp only [Mark, mk_prod, lift_id, mk_nat, mul_eq_self (aleph0_le_mk A),
    aleph0_mul_eq (aleph0_le_mk A)]

/-- The nonempty finite supports preserve that cardinality as well. -/
theorem mk_point (A : Type) [Infinite A] : #(Point A) = #A := by
  rw [← mk_mark A]
  refine le_antisymm ?_ (mk_le_of_injective single_injective)
  exact (mk_le_of_injective (show Injective (Point.support (A := A)) from
    fun _ _ h ↦ Point.ext h)).trans (mk_finset_of_infinite _).le

open scoped Classical in
/-- The original bit of a point at a given mark. -/
noncomputable def initial (m : Mark A) (x : Point A) : Bool := decide (m ∈ x.support)

/-- Positive initial bits are exactly the elements of the support. -/
theorem initial_true {m : Mark A} {x : Point A} : initial m x = true ↔ m ∈ x.support := by
  classical
  exact decide_eq_true_iff

/-- Choose one of the highest marks of a point. -/
noncomputable def highest (x : Point A) : Mark A :=
  (x.support.exists_max_image Prod.fst x.nonempty).choose

/-- The label is left free by all auxiliary coordinates. -/
noncomputable def label (x : Point A) : A := (highest x).2.1

/-- Use the color of the highest mark to supply all auxiliary bits. -/
noncomputable def auxiliary (h : J → A → Bool) (j : J) (x : Point A) : Bool :=
  h j (highest x).2.2

/-- Choose the label and the color arbitrarily inside any initial cylinder. -/
theorem exists_highest (F : Finset (Mark A)) (p : Mark A → Bool) (u v : A) :
    ∃ x : Point A, (∀ i ∈ F, initial i x = p i) ∧ (highest x).2 = (u, v) := by
  classical
  let m : Mark A := (F.sup Prod.fst + 1, u, v)
  have hm (i : Mark A) (hi : i ∈ F) : i.1 < m.1 := Nat.lt_succ_of_le (Finset.le_sup hi)
  let x : Point A := ⟨insert m (F.filter fun i ↦ p i = true),
    ⟨m, Finset.mem_insert_self _ _⟩⟩
  refine ⟨x, fun i hi ↦ ?_, ?_⟩
  · have hne : i ≠ m := fun he ↦ (hm i hi).ne (congrArg Prod.fst he)
    rw [Bool.eq_iff_iff, initial_true]
    simp only [x, Finset.mem_insert, hne, Finset.mem_filter, hi, false_or, true_and]
  · have hs : highest x ∈ x.support ∧ ∀ i ∈ x.support, i.1 ≤ (highest x).1 :=
      (x.support.exists_max_image Prod.fst x.nonempty).choose_spec
    rcases Finset.mem_insert.mp hs.1 with he | h
    · exact congrArg Prod.snd he
    · exact ((hm _ (Finset.mem_filter.mp h).1).not_ge (hs.2 m (Finset.mem_insert_self _ _))).elim

/-- An independent family on the colors realizes any prescribed finite bits along
with the initial membership tests and an arbitrary label. -/
theorem cylinder_label {h : J → A → Bool}
    (hi : ∀ (G : Finset J) (q : J → Bool), ∃ v, ∀ j ∈ G, h j v = q j)
    (F : Finset (Mark A)) (G : Finset J) (p : Mark A → Bool) (q : J → Bool) (u : A) :
    ∃ x ∈ cylinder initial (auxiliary h) F G p q, label x = u := by
  obtain ⟨v, hv⟩ := hi G q
  obtain ⟨x, hx, he⟩ := exists_highest F p u v
  refine ⟨x, ⟨hx, fun j hj ↦ ?_⟩, congrArg Prod.fst he⟩
  exact (congrArg (h j) (congrArg Prod.snd he)).trans (hv j hj)

end TopologyByExample.ClopenRefinement
