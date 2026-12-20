/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.BridgeLoops
public import TopologyByExample.Theorems.PolishSpacesClassic2
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# The sine curve as the last factor in a bridge

At the origin the component is a segment with a retraction given by vertical
projection. Inside the other component loops lift to a half-open interval
using the horizontal coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotSine

open ClosedTopologistsSineCurve LocalHomotopy PilotBridge

private abbrev S := ClosedTopologistsSineCurve
private abbrev V := Icc (-1 : ℝ) 1
private abbrev H := Ioc (0 : ℝ) 1

private def vertical : C(S, V) := by
  have hy (x : S) : x.val.2 ∈ V := by
    rcases x.property with h | h
    · rw [(SineCurves.of_mem_graph h).2]
      exact ⟨Real.neg_one_le_sin _, Real.sin_le_one _⟩
    exact h.2
  exact ⟨fun x ↦ ⟨x.val.2, hy x⟩, (continuous_snd.comp continuous_subtypeVal).subtype_mk _⟩

private def segment : C(V, S) :=
  ⟨fun t ↦ ⟨(0, t.val), Or.inr ⟨rfl, t.property⟩⟩,
    (continuous_const.prodMk continuous_subtypeVal).subtype_mk _⟩

private theorem on_segment (x : S) (h : Joined origin x) : segment (vertical x) = x :=
  Subtype.ext (Prod.ext (((joined_iff origin x).mp h).mp rfl).symm rfl)

private def graph : C(H, S) :=
  ⟨fun t ↦ ⟨(t.val, Real.sin t.val⁻¹), Or.inl (SineCurves.mk_mem_graph t.property)⟩,
    ((SineCurves.continuousOn_graphMap.mono Ioc_subset_Ioi_self).comp_continuous
      continuous_subtypeVal fun t ↦ t.property).subtype_mk _⟩

private theorem away (u : S) (hu : ¬Joined origin u) (p : Path u u) :
    p.Homotopic (Path.refl u) := by
  have inGraph (v : S) (hv : Joined u v) : v.val ∈ SineCurves.graph := by
    have hn : v.val.1 ≠ 0 := fun h ↦ hu (((joined_iff origin v).mpr
      (iff_of_true rfl h)).trans hv.symm)
    exact mem_graph_of_pos v.property ((fst_nonneg v.property).lt_of_ne' hn)
  have ht (t : I) : Joined u (p t) := by
    simpa using (show Joined (p 0) (p t) from ⟨p.subpath 0 t⟩)
  let a : H := ⟨u.val.1, (SineCurves.of_mem_graph (inGraph u (Joined.refl _))).1⟩
  let q : Path a a := {
    toFun := fun t ↦ ⟨(p t).val.1, (SineCurves.of_mem_graph (inGraph _ (ht t))).1⟩
    continuous_toFun := (continuous_fst.comp
      (continuous_subtypeVal.comp p.continuous)).subtype_mk _
    source' := Subtype.ext (congrArg (fun x : S ↦ x.val.1) p.source)
    target' := Subtype.ext (congrArg (fun x : S ↦ x.val.1) p.target) }
  have : ContractibleSpace H := (convex_Ioc (0 : ℝ) 1).contractibleSpace ⟨1, by norm_num⟩
  have := SimplyConnectedSpace.ofContractible H
  exact loop_map q p graph
    (Subtype.ext (Prod.ext rfl (SineCurves.of_mem_graph (inGraph _ (Joined.refl u))).2))
    (SimplyConnectedSpace.paths_homotopic _ _)
    fun t ↦ Subtype.ext (Prod.ext rfl (SineCurves.of_mem_graph (inGraph _ (ht t))).2)

/-- Attaching the sine curve at its origin introduces no fundamental group torsion. -/
theorem torsionFree {X : Type} [TopologicalSpace X] [SimplyConnectedSpace X] (x : X) :
    TorsionFreeFundamentalGroupSpace (Space x origin) := by
  have : ContractibleSpace V := (convex_Icc (-1 : ℝ) 1).contractibleSpace ⟨0, by norm_num⟩
  have := SimplyConnectedSpace.ofContractible V
  exact torsionFree_of_components x origin (vertical origin) vertical segment rfl
    (on_segment origin (Joined.refl _)) on_segment away

end TopologyByExample.PilotSine
