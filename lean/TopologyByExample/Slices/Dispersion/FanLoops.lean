/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Fan
import all TopologyByExample.Slices.Dispersion.SineLoops
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Path components of the shrinking bouquet

The vertical segments form a contractible retract. Any other point lies on
one of the graphs, and projection to its coordinate prevents a path from
leaving that graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.PilotFan

open ClosedTopologistsSineCurve LocalHomotopy

/-- The shrinking star of vertical segments. -/
abbrev Vertical := {x : Space // ∀ i, Joined origin (project i x)}

/-- The vertex as a point of the vertical star. -/
@[expose] def center : Vertical := ⟨vertex, fun _ ↦ Joined.refl _⟩

/-- Inclusion of the vertical star. -/
@[expose] def sectionMap : C(Vertical, Space) := ⟨Subtype.val, continuous_subtypeVal⟩

private def scale (t : I) (x : S) : S :=
  PilotSine.segment (Icc.convexComb (PilotSine.vertical origin) (PilotSine.vertical x) t)

private theorem scale_origin (t : I) : scale t origin = origin := by
  rw [scale, Icc.convexComb_eq]
  exact PilotSine.on_segment _ (Joined.refl _)

private theorem continuous_scale : Continuous (fun p : I × S ↦ scale p.1 p.2) :=
  PilotSine.segment.continuous.comp (Icc.continuous_convexComb_prod.comp
    (continuous_const.prodMk ((PilotSine.vertical.continuous.comp continuous_snd).prodMk
      continuous_fst)))

private def verticalScale : C(I × Space, Vertical) where
  toFun p := ⟨⟨fun i ↦ scale p.1 (project i p.2), by
    intro i j hi hj
    exact p.2.property i j (fun h ↦ hi ((congrArg (scale p.1) h).trans (scale_origin _)))
      (fun h ↦ hj ((congrArg (scale p.1) h).trans (scale_origin _)))⟩,
    fun i ↦ (joined_iff _ _).mpr (iff_of_true rfl rfl)⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply Continuous.subtype_mk
    exact continuous_pi fun i ↦ continuous_scale.comp
      (continuous_fst.prodMk ((project i).continuous.comp continuous_snd))

/-- Project onto the union of vertical segments in all coordinates. -/
def retract : C(Space, Vertical) :=
  ⟨fun x ↦ verticalScale (1, x), verticalScale.continuous.comp (continuous_const.prodMk
    continuous_id)⟩

/-- Vertical projection fixes this subspace. -/
theorem retract_section (x : Vertical) : retract (sectionMap x) = x := by
  apply Subtype.ext
  apply Subtype.ext
  funext i
  change scale 1 (project i x.val) = project i x.val
  rw [scale, Icc.convexComb_one]
  exact PilotSine.on_segment _ (x.property i)

/-- Vertical projection sends the vertex to the center. -/
theorem retract_vertex : retract vertex = center := retract_section center

/-- The shrinking vertical star contracts by simultaneous scaling. -/
instance : ContractibleSpace Vertical :=
  ⟨⟨{ toFun := ContinuousMap.const Vertical ()
      invFun := ContinuousMap.const Unit center
      left_inv := ⟨{
        toFun := fun z ↦ verticalScale (z.1, z.2.val)
        continuous_toFun := verticalScale.continuous.comp
          (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))
        map_zero_left := by
          intro x
          apply Subtype.ext
          apply Subtype.ext
          funext i
          change scale 0 (project i x.val) = origin
          rw [scale, Icc.convexComb_zero]
          exact PilotSine.on_segment _ (Joined.refl _)
        map_one_left := retract_section
      }⟩
      right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩

/-- The points joined to the vertex are exactly those with all coordinates on
vertical segments. -/
theorem joined_vertex_iff (x : Space) :
    Joined vertex x ↔ ∀ i, Joined origin (project i x) :=
  ⟨fun h i ↦ h.map (project i).continuous,
    fun h ↦ (PathConnectedSpace.joined center (⟨x, h⟩ : Vertical)).map sectionMap.continuous⟩

/-- The composite of inclusion and projection fixes the entire vertex component. -/
theorem on_vertical (x : Space) (hx : Joined vertex x) : sectionMap (retract x) = x :=
  congrArg sectionMap (retract_section ⟨x, (joined_vertex_iff x).mp hx⟩)

/-- At any point off the central component, one projection lies on the graph. -/
theorem exists_graph {x : Space} (hx : ¬ Joined vertex x) :
    ∃ i, ¬ Joined origin (project i x) :=
  not_forall.mp (mt (joined_vertex_iff x).mpr hx)

/-- Projection to the graph coordinate stays on the graph throughout a path. -/
theorem remains_graph {x y : Space} {i : ℕ} (hi : ¬ Joined origin (project i x))
    (h : Joined x y) : ¬ Joined origin (project i y) :=
  fun hy ↦ hi (hy.trans (h.map (project i).continuous).symm)

/-- On a graph the projection to the relevant coordinate is lossless. -/
theorem axis_graph {x : Space} {i : ℕ} (hi : ¬ Joined origin (project i x)) :
    axis i (project i x) = x :=
  axis_project fun e ↦ hi (by rw [e])

/-- Loops outside the central component contract in one graph. -/
theorem away (x : Space) (hx : ¬ Joined vertex x) (p : Path x x) :
    p.Homotopic (Path.refl x) := by
  obtain ⟨i, hi⟩ := exists_graph hx
  refine loop_map (p.map (project i).continuous) p (axis i) (axis_graph hi).symm
    (PilotSine.away _ hi _) ?_
  intro t
  have hj : Joined x (p t) := by simpa using (show Joined (p 0) (p t) from ⟨p.subpath 0 t⟩)
  exact (axis_graph (remains_graph hi hj)).symm

/-- All based loops contract, including on the vertical star. -/
theorem contract_loop (x : Space) (p : Path x x) : p.Homotopic (Path.refl x) := by
  by_cases hx : Joined vertex x
  · refine loop_map (p.map retract.continuous) p sectionMap (on_vertical _ hx).symm
      (SimplyConnectedSpace.paths_homotopic _ _) ?_
    intro t
    have hj : Joined x (p t) := by simpa using (show Joined (p 0) (p t) from ⟨p.subpath 0 t⟩)
    exact (on_vertical _ (hx.trans hj)).symm
  exact away x hx p

/-- All fundamental groups are torsion-free. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace Space := by
  refine ⟨fun x g _ _ _ ↦ ?_⟩
  suffices h : g.toPath = ⟦Path.refl x⟧ from congrArg FundamentalGroup.fromPath h
  exact Quotient.inductionOn g.toPath fun p ↦ Quotient.sound (contract_loop x p)

end TopologyByExample.PilotFan
