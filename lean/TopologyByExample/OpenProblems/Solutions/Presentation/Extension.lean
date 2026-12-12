/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Presentation.Relations
public import TopologyByExample.OpenProblems.Solutions.Presentation.Number

/-!
# Extending the five-sheeted covering across the relations

A third coordinate separates the five lifted faces over each point away
from the graph. We may prescribe an additional continuous coordinate on
each lifted square as long as all its boundary values are the same fixed
point. This will allow us to detect one lifted face in isolation.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.Presentation



open Function Bouquet MapCone

namespace Five

variable {Y : Type} [TopologicalSpace Y]

/-- A continuous coordinate on each lifted face with a common boundary value. -/
structure Marking (Y : Type) [TopologicalSpace Y] where
  /-- Boundary value. -/
  base : Y
  /-- Coordinate on the indicated square. -/
  cell : Bool → Fin 5 → C(I × I, Y)
  /-- The bottom edge is in the graph. -/
  bottom : ∀ j i t, cell j i (t, 0) = base
  /-- The top edge is the apex. -/
  top : ∀ j i t, cell j i (t, 1) = base
  /-- The two vertical edges follow the common radial segment. -/
  side : ∀ j i u, cell j i (0, u) = base ∧ cell j i (1, u) = base

namespace Marking

variable (m : Marking Y)

/-- The coordinate space containing the five points over each basepoint. -/
abbrev Coord (Y : Type) := (ℝ × ℝ) × ℝ × Y

/-- The graph sits at height zero and has constant marking. -/
def start (z : ℝ × ℝ) : Coord Y := (z, 0, m.base)

theorem continuous_start : Continuous m.start :=
  continuous_id.prodMk (continuous_const.prodMk continuous_const)

/-- Extend a numbering radially. The extra real coordinate records the label
as soon as the height is positive. -/
def face (j : Bool) (t u : I) (i : Fin 5) : Coord Y :=
  ((1 - u.val) • ((lifted j).path i t).val.2, u.val * i.val, m.cell j i (t, u))

theorem face_continuous (j : Bool) (i : Fin 5) :
    Continuous fun x : I × I ↦ m.face j x.1 x.2 i := by
  unfold face
  fun_prop

private theorem face_bottom (j : Bool) (t : I) (i : Fin 5) :
    m.face j t 0 i = m.start ((lifted j).path i t).val.2 := by
  simp [face, start, m.bottom]

private theorem face_top (j : Bool) (t : I) (i : Fin 5) :
    m.face j t 1 i = m.face false 0 1 i := by
  simp [face, m.top]

private theorem face_side (j : Bool) (u : I) (i : Fin 5) :
    m.face j 0 u i = m.face false 0 u i ∧ m.face j 1 u i = m.face false 0 u i := by
  simp only [face, Path.source, Path.target, closes, (m.side _ _ _).1, (m.side _ _ _).2]
  exact ⟨trivial, trivial⟩

private theorem face_injective (j : Bool) (t u : I) : Injective (m.face j t u) := by
  intro i k h
  by_cases hu : u = 0
  · subst u
    rw [m.face_bottom, m.face_bottom] at h
    exact (lifts j).inj t (congrArg Prod.fst h)
  have hu' : u.val ≠ 0 := fun e ↦ hu (Subtype.ext e)
  exact Fin.ext (Nat.cast_injective (R := ℝ) (mul_left_cancel₀ hu'
    (congrArg (fun v : Coord Y ↦ v.2.1) h)))

/-- A covering equipped with a lift of the graph, and the indicated markings. -/
structure Extension where
  /-- The unordered configuration over the cone. -/
  labels : Space → Set (Coord Y)
  /-- Projection is a covering map. -/
  covering : IsCoveringMap (forget (s := labels))
  /-- Values on the base graph. -/
  graph : ∀ x, labels (incl attaching x) = m.start '' points x
  /-- All five parametrizations of each square land over that square. -/
  mem : ∀ j t u i, m.face j t u i ∈ labels (cyl attaching (petal j t, u))

/-- Existence of the marked five-sheeted covering. -/
theorem exists_extension [T2Space Y] : Nonempty m.Extension := by
  obtain ⟨S, hp, hg, he⟩ := cover_cone word (fun b ↦ m.start '' points b)
    (fun j t ↦ m.start ∘ edge j t) m.face
    (fun j i ↦ m.continuous_start.comp (edge_continuous j i))
    (fun j t i k h ↦ edge_injective j t (congrArg Prod.fst h))
    (fun j t ↦ by rw [range_comp, edge_range]) m.face_continuous m.face_injective
    (fun j t ↦ by
      rw [show m.face j t 0 = m.start ∘ (fun i ↦ ((lifted j).path i t).val.2) from
        funext (m.face_bottom j t), range_comp, (lifts j).full])
    m.face_side m.face_top
  exact ⟨⟨S, hp, hg, he⟩⟩

namespace Extension

variable {m} (E : m.Extension)

/-- Project to the marking coordinate. -/
def mark : C(Sheets E.labels, Y) :=
  ⟨fun z ↦ z.val.2.2.2, continuous_subtypeVal.snd.snd.snd⟩

/-- Include the lifted graph in the fibre of the boundary value. -/
def graphMap : C(Sheets points, {z // E.mark z = m.base}) := by
  have hm : ∀ z : Sheets points, m.start z.val.2 ∈ E.labels (incl attaching z.val.1) := by
    intro z
    rw [E.graph]
    exact mem_image_of_mem _ z.property
  refine ⟨fun z ↦ ⟨⟨(incl attaching z.val.1, m.start z.val.2), hm z⟩, rfl⟩, ?_⟩
  exact (((continuous_incl _).comp continuous_subtypeVal.fst).prodMk
    (m.continuous_start.comp continuous_subtypeVal.snd)).subtype_mk _ |>.subtype_mk _

/-- Parametrization of one lifted face. -/
def disk (j : Bool) (i : Fin 5) : C(I × I, Sheets E.labels) where
  toFun x := ⟨(cyl attaching (petal j x.1, x.2), m.face j x.1 x.2 i), E.mem j x.1 x.2 i⟩
  continuous_toFun := (((continuous_cyl _).comp (((continuous_petal j).comp continuous_fst).prodMk
    continuous_snd)).prodMk (m.face_continuous j i)).subtype_mk _

theorem disk_side (j : Bool) (i : Fin 5) (u : I) :
    E.disk j i (0, u) = E.disk j i (1, u) := by
  refine Subtype.ext (Prod.ext ?_ ((m.face_side j u i).1.trans (m.face_side j u i).2.symm))
  change cyl attaching (petal j 0, u) = cyl attaching (petal j 1, u)
  rw [petal_zero, petal_one]

theorem disk_top (j : Bool) (i : Fin 5) (t : I) :
    E.disk j i (t, 1) = E.disk j i (0, 1) := by
  refine Subtype.ext (Prod.ext ?_ ((m.face_top j t i).trans (m.face_top j 0 i).symm))
  change cyl attaching (petal j t, 1) = cyl attaching (petal j 0, 1)
  simp

theorem disk_bottom (j : Bool) (i : Fin 5) (t : I) :
    (E.graphMap ((lifted j).path i t)).val = E.disk j i (t, 0) := by
  refine Subtype.ext (Prod.ext ?_ (m.face_bottom j t i).symm)
  change incl attaching ((lifted j).path i t).val.1 = cyl attaching (petal j t, 0)
  rw [cyl_zero, (lifts j).over, attaching, relatorMap_petal]

end Extension
end Marking
end Five

end TopologyByExample.Presentation
