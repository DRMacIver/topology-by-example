/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Resolution

/-!
# Graded bases in mod two cohomology

Use finite subsets for linear combinations over the field with two
elements. An indexed family can be a basis in a specified degree without
conditions on the size of its other degree components.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset
open scoped symmDiff

variable {X Y : SSet.{0}} {I J : Type*} {p q : ℕ}

theorem H.pure_add {x y : H X} (hx : Pure p x.val) (hy : Pure p y.val) :
    Pure p (x + y).val := hx.add hy

theorem H.pure_mul {x y : H X} (hx : Pure p x.val) (hy : Pure q y.val) :
    Pure (p + q) (x * y).val := (hx.on_cup hy).on_cl

theorem H.pure_one (X : SSet.{0}) : Pure 0 (1 : H X).val :=
  (Normal.one X).pure.on_cl

theorem H.pure_sum {s : Finset I} {v : I → H X} (h : ∀ i ∈ s, Pure p (v i).val) :
    Pure p (∑ i ∈ s, v i).val := by
  rw [Submodule.coe_sum]
  exact Pure.sum h

theorem H.pure_prod {s : Finset I} {v : I → H X} {g : I → ℕ}
    (h : ∀ i ∈ s, Pure (g i) (v i).val) : Pure (∑ i ∈ s, g i) (∏ i ∈ s, v i).val := by
  classical
  induction s using Finset.induction_on with
  | empty => rw [sum_empty, prod_empty]; exact H.pure_one _
  | @insert i s hi ih =>
    rw [sum_insert hi, prod_insert hi]
    exact H.pure_mul (h _ (mem_insert_self _ _)) (ih fun _ h' ↦ h _ (mem_insert_of_mem h'))

/-- Homogeneous cohomology classes with specified degrees. -/
structure Family (X : SSet.{0}) (I : Type*) where
  /-- The degrees. -/
  deg : I → ℕ
  /-- The classes. -/
  val : I → H X
  pure : ∀ i, Pure (deg i) (val i).val

namespace Family

variable (U : Family X I) {n : ℕ} {s t : Finset I}

/-- Finite combination of homogeneous classes. -/
def total (s : Finset I) : H X := ∑ i ∈ s, U.val i

/-- All indices in the given finite subset have degree n. -/
def At (n : ℕ) (s : Finset I) : Prop := ∀ i ∈ s, U.deg i = n

/-- Spanning in a fixed degree. -/
def Spans (n : ℕ) : Prop :=
  ∀ x : H X, Pure n x.val → ∃ s, U.At n s ∧ U.total s = x

/-- Linear independence in a fixed degree. -/
def Independent (n : ℕ) : Prop :=
  ∀ ⦃s⦄, U.At n s → U.total s = 0 → s = ∅

/-- A basis degree by degree. -/
structure Basis : Prop where
  spans : ∀ n, U.Spans n
  independent : ∀ n, U.Independent n

theorem total_empty : U.total ∅ = 0 := sum_empty

theorem total_singleton (i : I) : U.total {i} = U.val i := sum_singleton _ _

theorem total_pure (h : U.At n s) : Pure n (U.total s).val :=
  H.pure_sum fun i hi ↦ h i hi ▸ U.pure i

theorem total_add [DecidableEq I] (s t : Finset I) :
    U.total (s ∆ t) = U.total s + U.total t := sum_symmDiff _ _ _

theorem at_add [DecidableEq I] (hs : U.At n s) (ht : U.At n t) : U.At n (s ∆ t) := by
  intro i hi
  rcases mem_symmDiff.mp hi with h | h
  · exact hs i h.1
  · exact ht i h.1

theorem injective (h : U.Independent n) (hs : U.At n s) (ht : U.At n t)
    (e : U.total s = U.total t) : s = t := by
  classical
  exact symmDiff_eq_empty.mp (h (U.at_add hs ht) (by rw [total_add, e, twice_zero]))

theorem nonzero (h : U.Independent n) {i : I} (hi : U.deg i = n) : U.val i ≠ 0 := by
  intro he
  have hs := h (s := {i}) (by simpa [At] using hi) (by rw [total_singleton, he])
  exact (singleton_nonempty i).ne_empty hs

/-- Change of indices. -/
def reindex (j : J → I) : Family X J := ⟨U.deg ∘ j, U.val ∘ j, fun k ↦ U.pure (j k)⟩

/-- Pull back the family along a simplicial map. -/
def pull (f : Y ⟶ X) : Family Y I :=
  ⟨U.deg, fun i ↦ act f (U.val i), fun i ↦ pure_act f (U.pure i)⟩

theorem total_pull (f : Y ⟶ X) (s : Finset I) :
    (U.pull f).total s = act f (U.total s) := (map_sum _ _ _).symm

end Family

end TopologyByExample.CellLike
