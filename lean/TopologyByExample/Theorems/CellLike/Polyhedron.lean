/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Cells

/-!
# Coordinates and support on the geometric order complex

Link the ambient skeleta with the realization by barycentric
coordinates. The positive vertices form a nonempty face.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization)

/-- The geometric realization of a finite poset. -/
abbrev Poly (P : Type) [PartialOrder P] [Fintype P] := Realization P

namespace Poly

variable {P : Type} [PartialOrder P] [Fintype P] {k : ℕ}

theorem ext {x y : Poly P} (h : ∀ i, x.weight i = y.weight i) : x = y :=
  Subtype.ext (funext h)

theorem continuous_coords : Continuous (fun x : Poly P ↦ x.weight) :=
  continuous_pi Realization.continuous_weight

theorem continuous {Y : Type*} [TopologicalSpace Y] {f : Y → Poly P}
    (h : ∀ i, Continuous (fun y ↦ (f y).weight i)) : Continuous f :=
  continuous_induced_rng.mpr (continuous_pi h)

/-- Finite set of positive coordinates. -/
def support (x : Poly P) : Finset P := Weights.body x.weight

theorem on_support (x : Poly P) : Weights.On (support x) x.weight :=
  ⟨x.weight_nonneg, x.sum_weight, fun _ hi ↦ Weights.mem_body.mpr hi⟩

theorem mem_support {x : Poly P} {i : P} : i ∈ support x ↔ 0 < x.weight i :=
  (on_support x).body_positive

theorem support_nonempty (x : Poly P) : (support x).Nonempty :=
  (on_support x).body_nonempty

theorem support_face (x : Poly P) : Flags.Face (support x) :=
  fun _ hi _ hj ↦ x.weight_comparable (mem_support.mp hi) (mem_support.mp hj)

theorem weight_le_one (x : Poly P) (i : P) : x.weight i ≤ 1 := (on_support x).le_one i

/-- A carried weight vector defines a geometric point. -/
def ofCells (x : Weights P) (hx : x ∈ Cells P k) : Poly P :=
  ⟨x, (Cells.body_on hx).nonneg, (Cells.body_on hx).mass,
    fun _ _ ha hb ↦ Cells.face hx _ (Weights.mem_body.mpr ha.ne')
      _ (Weights.mem_body.mpr hb.ne')⟩

theorem ofCells_weight (x : Weights P) (hx : x ∈ Cells P k) : (ofCells x hx).weight = x := rfl

/-- The k-vertex skeleton inside the geometric realization. -/
def skel (P : Type) [PartialOrder P] [Fintype P] (k : ℕ) : Set (Poly P) :=
  {x | (support x).card ≤ k}

theorem mem_skel {x : Poly P} : x ∈ skel P k ↔ x.weight ∈ Cells P k :=
  ⟨fun h ↦ Cells.recognize.mpr ⟨support_face x, h, on_support x⟩, Cells.card⟩

theorem ofCells_mem (x : Weights P) (hx : x ∈ Cells P k) : ofCells x hx ∈ skel P k :=
  mem_skel.mpr hx

theorem skel_closed (P : Type) [PartialOrder P] [Fintype P] (k : ℕ) :
    IsClosed (skel P k) := by
  rw [show skel P k = (fun x : Poly P ↦ x.weight) ⁻¹' Cells P k from
    Set.ext fun _ ↦ mem_skel]
  exact (Cells.compact P k).isClosed.preimage continuous_coords

theorem skel_mono {l : ℕ} (h : k ≤ l) : skel P k ⊆ skel P l :=
  fun _ hx ↦ mem_skel.mpr (Cells.mono h (mem_skel.mp hx))

end Poly

end TopologyByExample.CellLike
