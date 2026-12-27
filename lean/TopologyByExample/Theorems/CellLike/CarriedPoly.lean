/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CarriedMap
public import TopologyByExample.Theorems.CellLike.Mesh

/-!
# Carried maps in the geometric order realization

Transfer the map on ambient barycentric vectors to geometric
realizations. Its value lies in a common face with the image
of any point whose support contains the original support.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization)
open Weights Poly

namespace TriangleStep.Carried

variable {P Q : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  {D : TriangleStep P Q} {f : Weights Q → Weights P} {n : ℕ}

open Classical in
/-- The geometric map on the skeleton, extended arbitrarily
off it by the simplicial map. -/
def geom (h : D.Carried n f) (x : Poly Q) : Poly P :=
  if hx : x ∈ skel Q n then ofCells _ (h.mem (mem_skel.mp hx)) else Realization.map D.map x

theorem geom_weight (h : D.Carried n f) {x : Poly Q} (hx : x ∈ skel Q n) :
    (h.geom x).weight = f x.weight := by
  rw [geom, dite_eq_left hx, ofCells_weight]

theorem geom_mem (h : D.Carried n f) {x : Poly Q} (hx : x ∈ skel Q n) :
    h.geom x ∈ skel P 3 := by
  rw [mem_skel, h.geom_weight hx]
  exact h.mem (mem_skel.mp hx)

theorem continuous_geom (h : D.Carried n f) : ContinuousOn h.geom (skel Q n) := by
  have hb : ContinuousOn (fun x : Poly Q ↦ f x.weight) (skel Q n) :=
    h.cont.comp continuous_coords.continuousOn fun _ hx ↦ mem_skel.mp hx
  rw [continuousOn_iff_continuous_domRestrict] at hb ⊢
  apply Poly.continuous
  intro i
  exact ((continuous_apply i).comp hb).congr fun z ↦ congrFun (h.geom_weight z.property).symm _

theorem together (h : D.Carried n f) {x y : Poly Q} (hx : x ∈ skel Q n)
    (e : Poly.support x ⊆ Poly.support y) : Common (Realization.map D.map y) (h.geom x) := by
  have hm := h.maps x.weight (mem_skel.mp hx) y.greatestVertex
    (fun _ hi ↦ y.le_greatestVertex (mem_support.mp (e hi)))
  intro i hi j hj
  obtain ⟨a, ha, rfl⟩ := mem_order.mp (mem_support.mpr hi)
  rw [h.geom_weight hx] at hj
  exact D.face y.greatestVertex _ (D.mem_of_le (y.le_greatestVertex (mem_support.mp ha)))
    _ ((Skel.on hm).vertices j hj.ne')

end TriangleStep.Carried

end TopologyByExample.CellLike
