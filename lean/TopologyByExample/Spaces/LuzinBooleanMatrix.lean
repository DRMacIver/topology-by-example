/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinBooleanCylinders
public import TopologyByExample.Spaces.LuzinBooleanSums
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# The triangular matrix construction

Above the diagonal the entries of each column are fixed beforehand. These bits
realise every assignment on countably many rows. The remaining entries of a row
are free to meet a prescribed cylinder and avoid the earlier nowhere dense sets
after every finite sum of earlier rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

/-- The characteristic function of the coordinates mentioned by a code. -/
noncomputable def test (q : Code) (a : OmegaOne) : ZMod 2 := by
  classical
  exact if a ∈ support q then 1 else 0

/-- The three conditions on the generators. -/
structure Fits (q : OmegaOne → Code) (r : OmegaOne → Cube) : Prop where
  /-- The part of a column above its diagonal is fixed in advance. -/
  column : ∀ a i, a < i → r a i = test (q i) a
  /-- The first cylinder of the current code is met as soon as its coordinates are free. -/
  hit : ∀ a, (cylinder (q a 0)).Nonempty → support (q a) ⊆ Iic a → r a ∈ cylinder (q a 0)
  /-- At every stage, the row and all translates by sums of earlier rows lie in each
  earlier dense open union whose coordinates are free. -/
  translate : ∀ a i, i ≤ a → Dense (cylinders (q i)) → support (q i) ⊆ Iic a →
    ∀ s : Finset OmegaOne, (∀ j ∈ s, j < a) → r a + total r s ∈ cylinders (q i)

private theorem choose_row (p : Pattern) (a : OmegaOne) (z : Iio a → Cube)
    (A : Set Code) (hc : A.Countable) :
    ∃ y : Cube, ((cylinder p).Nonempty → y ∈ cylinder p) ∧
      ∀ t ∈ A, Dense (cylinders t) → ∀ s : Finset (Iio a),
        y + ∑ j ∈ s, z j ∈ cylinders t := by
  have : Countable A := hc.to_subtype
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  let I := {t : A // Dense (cylinders t)}
  let shift (s : Finset (Iio a)) (x : Cube) := x + ∑ j ∈ s, z j
  let U (j : I × Finset (Iio a)) := shift j.2 ⁻¹' cylinders j.1.val
  have hd : Dense (⋂ p, U p) := by
    refine dense_iInter_of_isOpen (fun p ↦ ?_) fun p ↦ ?_
    · exact (isOpen_cylinders _).preimage (continuous_id.add continuous_const)
    · exact p.1.property.preimage (isOpenMap_add_right _)
  have aux : ∃ y ∈ ⋂ j, U j, (cylinder p).Nonempty → y ∈ cylinder p := by
    by_cases h : (cylinder p).Nonempty
    · obtain ⟨y, hy, hm⟩ := hd.exists_mem_open (isOpen_cylinder _) h
      exact ⟨y, hy, fun _ ↦ hm⟩
    obtain ⟨y, hy⟩ := hd.nonempty
    exact ⟨y, hy, fun hn ↦ (h hn).elim⟩
  obtain ⟨y, hy, hm⟩ := aux
  exact ⟨y, hm, fun i hi h s ↦ mem_iInter.mp hy (⟨⟨i, hi⟩, h⟩, s)⟩

/-- The recursion can meet a further countable family of demands at each stage, even
when that family depends on the earlier rows. -/
theorem exists_matrix (q : OmegaOne → Code)
    (A : ∀ a : OmegaOne, (Iio a → Cube) → Set Code) (hc : ∀ a z, (A a z).Countable) :
    ∃ r, Fits q r ∧ ∀ a, ∀ t ∈ A a (fun j ↦ r j),
      Dense (cylinders t) → support t ⊆ Iic a →
      ∀ s : Finset OmegaOne, (∀ j ∈ s, j < a) → r a + total r s ∈ cylinders t := by
  let B (a) (z) := q '' Iic a ∪ A a z
  choose y hy hz using fun a z ↦ choose_row (q a 0) a z (B a z)
    (((OmegaOne.countable_Iic a).image q).union (hc a z))
  let step (a : OmegaOne) (f : ∀ j, j < a → Cube) (i : OmegaOne) :=
    if a < i then test (q i) a else y a (fun j ↦ f j j.property) i
  let r := wellFounded_lt.fix (C := fun _ : OmegaOne ↦ Cube) step
  let x (a : OmegaOne) := y a (fun j ↦ r j)
  have he (a : OmegaOne) :
      r a = fun i ↦ if a < i then test (q i) a else x a i :=
    WellFounded.fix_eq wellFounded_lt (C := fun _ : OmegaOne ↦ Cube) step a
  have heq (a) : EqOn (x a) (r a) (Iic a) := by
    intro i hi
    rw [he a]
    exact (ite_eq_right (not_lt.mpr (mem_Iic.mp hi))).symm
  have meet (a) (t) (ht : t ∈ B a (fun j ↦ r j)) (hd : Dense (cylinders t))
      (hs : support t ⊆ Iic a) (s : Finset OmegaOne) (h : ∀ j ∈ s, j < a) :
      r a + total r s ∈ cylinders t := by
    have hmem : x a + total r s ∈ cylinders t := by
      have hu := hz a (fun j ↦ r j) t ht hd (s.subtype (· < a))
      rw [total, ← Finset.sum_subtype_of_mem r h]
      exact hu
    refine mem_cylinders_of_eqOn ?_ hmem
    intro j hj
    exact congrArg (· + total r s j) (heq a (hs hj))
  refine ⟨r, ⟨?_, ?_, fun a i hi ↦ meet a _ (Or.inl (mem_image_of_mem _ hi))⟩,
    fun a t ht ↦ meet a t (Or.inr ht)⟩
  · intro a i hi
    rw [he a]
    exact ite_eq_left hi
  · intro a hn hs
    exact mem_cylinder_of_eqOn ((heq a).mono hs) (hy a _ hn)

end TopologyByExample.LuzinBoolean
