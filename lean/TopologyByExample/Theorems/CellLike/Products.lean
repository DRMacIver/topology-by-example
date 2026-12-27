/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Columns

/-!
# Products of base classes and fibre representatives

The classes in a fixed column of the array on the second page have a
fixed fibre representative as right factor. Splitting into columns
therefore reduces any relation to independent relations in the base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {B E X : SSet.{0}} {f : E ⟶ B} {C : Charts f X}
  {I J : Type*} {p q : ℕ}

namespace Lifts

variable {V : Family X I} (L : Lifts C V) (U : Family B J)
  {s : Finset (J × I)}

/-- The standard cochain for an entry of the second page. -/
def product (z : J × I) : Co E := cup (pull f (U.val z.1).val) (L.b z.2)

theorem product_normal (z : J × I) :
    Normal (U.deg z.1 + V.deg z.2) (L.product U z) :=
  ((Normal.from_class (U.pure z.1)).pull f).cup (L.normal _)

theorem product_weight (z : J × I) : W f (U.deg z.1) (L.product U z) :=
  (weight_pull f (U.pure _) (U.val _).normal).rel.cup_right _

theorem d_product (z : J × I) :
    d (L.product U z) = cup (pull f (U.val z.1).val) (d (L.b z.2)) := by
  rw [product, d_cup, d_pull, H.d_val, map_zero, map_zero, LinearMap.zero_apply, zero_add]

theorem d_product_weight (z : J × I) : W f (U.deg z.1 + 2) (d (L.product U z)) := by
  rw [d_product]
  exact (weight_pull f (U.pure _) (U.val _).normal).on_cup (L.weight _)

/-- A finite set of indices of one bidegree. -/
def At (V : Family X I) (p q : ℕ) (s : Finset (J × I)) : Prop :=
  ∀ z ∈ s, U.deg z.1 = p ∧ V.deg z.2 = q

theorem at_column (hs : At U V p q s) (i : I) : U.At p (column s i) :=
  fun _ hj ↦ (hs _ (mem_column.mp hj)).1

theorem sum_product (hV : V.Basis) [Fintype (V.Index q)] (hs : At U V p q s) :
    ∑ z ∈ s, L.product U z =
      (L.fibre hV q).combine (fun i ↦ (U.total (column s i.val)).val) := by
  rw [← sum_columns (P := fun i ↦ V.deg i = q) (fun z hz ↦ (hs z hz).2),
    FibreBasis.combine]
  refine sum_congr rfl fun i _ ↦ ?_
  rw [Family.total, Submodule.coe_sum, map_sum, map_sum, LinearMap.sum_apply]
  rfl

theorem product_complete (hV : V.Basis) (hF : V.LocallyFinite)
    (hU : U.Spans p) {a : Co E} (ha : Pure (p + q) a) (hw : W f p a)
    (hd : W f (p + 2) (d a)) :
    ∃ s, At U V p q s ∧ EqF f p (p - 1) a (∑ z ∈ s, L.product U z) := by
  let _ := hF q
  let _ := Fintype.ofFinite (V.Index q)
  obtain ⟨t, ⟨ht, he⟩, _⟩ := (L.fibre hV q).second_classes ha hw hd
  choose u hu hu' using fun i ↦ hU _ (ht i)
  obtain ⟨s, hs, hs'⟩ := assemble_columns (P := fun i ↦ V.deg i = q) u
  have hh : At U V p q s := by
    intro z hz
    let i : V.Index q := ⟨z.2, hs z hz⟩
    refine ⟨hu i z.1 ?_, hs z hz⟩
    rw [← hs', mem_column]
    exact hz
  refine ⟨s, hh, ?_⟩
  rw [L.sum_product U hV hh]
  simpa only [hs', hu'] using he

theorem product_independent (hV : V.Basis) (hF : V.LocallyFinite)
    (hU : U.Independent p) (hs : At U V p q s)
    (he : EqF f p (p - 1) (∑ z ∈ s, L.product U z) 0) : s = ∅ := by
  let _ := hF q
  let _ := Fintype.ofFinite (V.Index q)
  rw [L.sum_product U hV hs] at he
  have ht := (L.fibre hV q).second_zero (fun i ↦ Normal.from_class
    (U.total_pure (at_column U hs i.val))) he
  refine eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_
  have e := ht ⟨z.2, (hs z hz).2⟩
  rw [H.cl_val_eq] at e
  have h : z.1 ∈ column s z.2 := mem_column.mpr hz
  rw [hU (at_column U hs z.2) e] at h
  exact notMem_empty _ h

end Lifts

end TopologyByExample.CellLike
