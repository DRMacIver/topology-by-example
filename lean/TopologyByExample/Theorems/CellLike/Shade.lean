/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Flags

/-!
# Simplices with strictly increasing colours

Colour all vertices of an arbitrary simplex, even a degenerate
one, by distinct natural numbers in increasing order. Face
inclusion preserving the colours is now a partial order with a
unique ordinal map witnessing each comparison.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

/-- A decorated simplex. -/
structure Shade (X : SSet.{0}) where
  /-- The dimension before removing degeneracies. -/
  dim : ℕ
  /-- Strictly increasing colours. -/
  color : Fin (dim + 1) → ℕ
  strict : StrictMono color
  /-- The underlying simplex. -/
  value : X _⦋dim⦌

namespace Shade

variable {X : SSet.{0}} {x y z : Shade X}

instance : LE (Shade X) where
  le x y := ∃ g : ⦋x.dim⦌ ⟶ ⦋y.dim⦌,
    (∀ i, y.color (g.toOrderHom i) = x.color i) ∧ X.map g.op y.value = x.value

/-- The ordinal injection of a face. -/
def index (h : x ≤ y) : ⦋x.dim⦌ ⟶ ⦋y.dim⦌ := h.choose

theorem index_color (h : x ≤ y) (i : Fin (x.dim + 1)) :
    y.color ((index h).toOrderHom i) = x.color i := h.choose_spec.1 i

theorem index_value (h : x ≤ y) : X.map (index h).op y.value = x.value := h.choose_spec.2

instance (h : x ≤ y) : Mono (index h) := by
  rw [SimplexCategory.mono_iff_injective]
  intro i j e
  apply x.strict.injective
  rw [← index_color h i, ← index_color h j, e]

theorem dim_le (h : x ≤ y) : x.dim ≤ y.dim := SimplexCategory.len_le_of_mono (index h)

theorem eq_of_dim (h : x ≤ y) (hd : x.dim = y.dim) : x = y := by
  obtain ⟨n, c, hc, a⟩ := x
  obtain ⟨m, d, hd', b⟩ := y
  change n = m at hd
  subst m
  have hi := SimplexCategory.eq_id_of_mono (x := ⦋n⦌) (index h)
  have hv := index_value h
  have hf := index_color h
  change (⟨n, c, hc, a⟩ : Shade X) = ⟨n, d, hd', b⟩
  rw [hi, op_id, X.map_id] at hv
  rw [hi] at hf
  have he : d = c := funext hf
  have hb : b = a := hv
  subst d b
  rfl

instance : PartialOrder (Shade X) where
  le_refl x := ⟨𝟙 _, fun _ ↦ rfl, by rw [op_id, X.map_id]; rfl⟩
  le_trans x y z h k := by
    refine ⟨index h ≫ index k, fun i ↦ (index_color k _).trans (index_color h i), ?_⟩
    rw [op_comp, X.map_comp]
    change X.map _ (X.map _ z.value) = x.value
    rw [index_value k, index_value h]
  le_antisymm _ _ h k := eq_of_dim h (le_antisymm (dim_le h) (dim_le k))

theorem index_unique (h : x ≤ y) (g : ⦋x.dim⦌ ⟶ ⦋y.dim⦌)
    (hg : ∀ i, y.color (g.toOrderHom i) = x.color i) : index h = g := by
  ext i : 3
  exact y.strict.injective ((index_color h i).trans (hg i).symm)

theorem index_comp (h : x ≤ y) (k : y ≤ z) :
    index h ≫ index k = index (h.trans k) :=
  (index_unique (h.trans k) (index h ≫ index k)
    (fun i ↦ (index_color k ((index h).toOrderHom i)).trans (index_color h i))).symm

theorem index_self (x : Shade X) : index (le_refl x) = 𝟙 _ :=
  index_unique _ _ (fun _ ↦ rfl)

/-- Colour of the final vertex. -/
def last (x : Shade X) : ℕ := x.color (Fin.last _)

theorem last_mono : Monotone (last : Shade X → ℕ) := by
  intro x y h
  exact (index_color h (Fin.last _)).symm.le.trans (y.strict.monotone (Fin.le_last _))

end Shade

end TopologyByExample.CellLike
